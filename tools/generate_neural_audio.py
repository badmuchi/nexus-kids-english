import json
import re
import subprocess
import tempfile
from pathlib import Path

OUT_DIR = Path("assets/audio/neural")
OUT_DIR.mkdir(parents=True, exist_ok=True)


def compute_neural_key(text: str, language: str) -> str:
    normalized = re.sub(r"\s+", " ", text.strip())
    raw = f"{language.lower()}|{normalized}".encode("utf-8")
    h = 0x811C9DC5
    for b in raw:
        h ^= b
        h = (h * 0x01000193) & 0xFFFFFFFF
    lang_tag = "uk" if ("gb" in language.lower() or "uk" in language.lower()) else "us"
    return f"{lang_tag}_{h:08x}"


def collect_items() -> list[tuple[str, str, str, str]]:
    """Returns list of (text, lang, gender_hint, hash_key)."""
    items: list[tuple[str, str, str]] = []

    sc_seed = Path("lib/features/speaking_coach/data/speaking_coach_seed.dart").read_text(encoding="utf-8")
    current_accent = "en-US"
    current_gender = "F"
    for line in sc_seed.splitlines():
        m_acc = re.search(r"accentCode:\s*'([^']+)'", line)
        if m_acc:
            current_accent = m_acc.group(1)
        m_spk = re.search(r"speakerName:\s*'([^']+)'", line)
        if m_spk:
            spk = m_spk.group(1).lower()
            current_gender = "M" if any(n in spk for n in ("alex", "marcus", "alistair", "professor")) else "F"
        m_prompt = re.search(r"promptEn:\s*'((?:\\'|[^'])+)'", line)
        if m_prompt:
            items.append((m_prompt.group(1).replace("\\'", "'"), current_accent, current_gender))
        m_opt = re.search(r"textEn:\s*'((?:\\'|[^'])+)'", line)
        if m_opt:
            # Student replies voiced by clear US/UK youth-friendly voice
            items.append((m_opt.group(1).replace("\\'", "'"), current_accent, "M" if current_accent == "en-US" else "F"))

    eb_seed = Path("lib/features/global_exam_bridge/data/exam_bridge_seed.dart").read_text(encoding="utf-8")
    for block in eb_seed.split("BridgeListeningTask(")[1:]:
        m_acc = re.search(r"accentCode:\s*'([^']+)'", block)
        m_tr = re.search(r"transcript:\s*'((?:\\'|[^'])+)'", block)
        if m_acc and m_tr:
            acc = m_acc.group(1)
            items.append((m_tr.group(1).replace("\\'", "'"), acc, "F"))

    srs_path = Path("assets/seed/srs_seed.json")
    if srs_path.exists():
        data = json.loads(srs_path.read_text(encoding="utf-8"))
        for row in data:
            en = row.get("frontEnglish") or row.get("front_english") or ""
            ex = row.get("exampleSentence") or row.get("example_sentence") or ""
            if en:
                items.append((en, "en-US", "F"))
            if ex:
                items.append((ex, "en-US", "F"))

    seen = set()
    unique = []
    for txt, lang, gender in items:
        key = compute_neural_key(txt, lang)
        if key not in seen:
            seen.add(key)
            unique.append((txt, lang, gender, key))
    return unique


def pick_macos_voices() -> dict[tuple[str, str], str]:
    out = subprocess.check_output(["say", "-v", "?"], text=True)

    def first_available(candidates: list[str], fallback: str) -> str:
        return next((v for v in candidates if v in out), fallback)

    return {
        ("us", "F"): first_available(["Ava (Premium)", "Ava (Enhanced)", "Samantha (Enhanced)", "Samantha"], "Samantha"),
        ("us", "M"): first_available(["Nathan (Enhanced)", "Nathan (Premium)", "Tom (Enhanced)", "Alex"], "Alex"),
        ("uk", "F"): first_available(["Serena (Premium)", "Serena (Enhanced)", "Stephanie (Enhanced)", "Kate (Enhanced)", "Serena"], "Serena"),
        ("uk", "M"): first_available(["Daniel (Enhanced)", "Daniel (Premium)", "Oliver (Enhanced)", "Daniel"], "Daniel"),
    }


def synth_all(entries: list[tuple[str, str, str, str]]) -> None:
    voices = pick_macos_voices()
    print(f"🎙️ Квартет дикторов macOS: {voices}")
    has_ffmpeg = subprocess.run(["which", "ffmpeg"], capture_output=True).returncode == 0

    with tempfile.TemporaryDirectory() as tmpdir:
        tmp = Path(tmpdir)
        for txt, lang, gender, key in entries:
            out_mp3 = OUT_DIR / f"{key}.mp3"
            region = "uk" if ("gb" in lang.lower() or "uk" in lang.lower()) else "us"
            voice = voices[(region, gender)]
            aiff = tmp / f"{key}.aiff"
            subprocess.run(["say", "-v", voice, "-r", "172", "-o", str(aiff), txt], check=True)
            if has_ffmpeg:
                subprocess.run(
                    ["ffmpeg", "-y", "-i", str(aiff), "-codec:a", "libmp3lame", "-qscale:a", "4", str(out_mp3)],
                    capture_output=True,
                    check=True,
                )
            else:
                subprocess.run(
                    ["afconvert", "-f", "mp4f", "-d", "aac", "-b", "64000", str(aiff), str(out_mp3)],
                    check=True,
                )


def main():
    entries = collect_items()
    print(f"🎙️ Переозвучиваем все {len(entries)} реплик и текстов премиум-голосами...")
    synth_all(entries)
    print(f"✅ Готово! Обновлено {len(list(OUT_DIR.glob('*.mp3')))} аудиофайлов в {OUT_DIR}")


if __name__ == "__main__":
    main()
