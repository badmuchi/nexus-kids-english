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


def extract_english_strings_from_json(obj, out: list[str]) -> None:
    if isinstance(obj, dict):
        for k, v in obj.items():
            kl = k.lower()
            if isinstance(v, str) and len(v.strip()) >= 2:
                # Skip Russian strings and technical IDs
                if re.search(r"[А-Яа-яЁё]", v):
                    continue
                if kl in {
                    "transcript", "text", "passage", "prompt", "question",
                    "frontenglish", "front_english", "examplesentence",
                    "example_sentence", "story", "content", "sentence",
                    "worda", "wordb", "infinitive", "pastsimple", "pastparticiple",
                }:
                    out.append(v.strip())
            else:
                extract_english_strings_from_json(v, out)
    elif isinstance(obj, list):
        for item in obj:
            extract_english_strings_from_json(item, out)


def collect_items() -> list[tuple[str, str, str, str]]:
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
            items.append((m_opt.group(1).replace("\\'", "'"), current_accent, "M" if current_accent == "en-US" else "F"))

    eb_seed = Path("lib/features/global_exam_bridge/data/exam_bridge_seed.dart").read_text(encoding="utf-8")
    for block in eb_seed.split("BridgeListeningTask(")[1:]:
        m_acc = re.search(r"accentCode:\s*'([^']+)'", block)
        m_tr = re.search(r"transcript:\s*'((?:\\'|[^'])+)'", block)
        if m_acc and m_tr:
            items.append((m_tr.group(1).replace("\\'", "'"), m_acc.group(1), "F"))

    # Parse ALL JSON seeds (OGE, IB MYP, Reading Lab, SRS, Minimal Pairs, Verbs, etc.)
    for json_file in sorted(Path("assets/seed").glob("*.json")):
        try:
            data = json.loads(json_file.read_text(encoding="utf-8"))
            extracted: list[str] = []
            extract_english_strings_from_json(data, extracted)
            # OGE listening often uses UK accent; generate both US & UK keys so accent switch works everywhere
            for txt in extracted:
                if len(txt) <= 1800:
                    items.append((txt, "en-US", "F"))
                    items.append((txt, "en-GB", "M" if "oge" in json_file.name else "F"))
        except Exception as e:
            print(f"⚠️ Пропуск {json_file.name}: {e}")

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
        for idx, (txt, lang, gender, key) in enumerate(entries, 1):
            out_mp3 = OUT_DIR / f"{key}.mp3"
            if out_mp3.exists() and out_mp3.stat().st_size > 500:
                continue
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
            if idx % 50 == 0:
                print(f"   ...озвучено {idx}/{len(entries)}")


def main():
    entries = collect_items()
    print(f"🎙️ Всего уникальных аудиодорожек по всем разделам (ОГЭ, IB, Reading, SRS, Coach): {len(entries)}")
    synth_all(entries)
    print(f"✅ Готово! В папке {OUT_DIR} теперь {len(list(OUT_DIR.glob('*.mp3')))} студийных MP3-файлов")


if __name__ == "__main__":
    main()
