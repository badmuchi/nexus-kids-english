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


def collect_items() -> list[tuple[str, str, str]]:
    items: list[tuple[str, str]] = []

    sc_seed = Path("lib/features/speaking_coach/data/speaking_coach_seed.dart").read_text(encoding="utf-8")
    current_accent = "en-US"
    for line in sc_seed.splitlines():
        m_acc = re.search(r"accentCode:\s*'([^']+)'", line)
        if m_acc:
            current_accent = m_acc.group(1)
        for field in ("promptEn", "textEn"):
            m_txt = re.search(rf"{field}:\s*'((?:\\'|[^'])+)'", line)
            if m_txt:
                txt = m_txt.group(1).replace("\\'", "'")
                items.append((txt, current_accent))

    eb_seed = Path("lib/features/global_exam_bridge/data/exam_bridge_seed.dart").read_text(encoding="utf-8")
    for block in eb_seed.split("BridgeListeningTask(")[1:]:
        m_acc = re.search(r"accentCode:\s*'([^']+)'", block)
        m_tr = re.search(r"transcript:\s*'((?:\\'|[^'])+)'", block)
        if m_acc and m_tr:
            items.append((m_tr.group(1).replace("\\'", "'"), m_acc.group(1)))

    srs_path = Path("assets/seed/srs_seed.json")
    if srs_path.exists():
        data = json.loads(srs_path.read_text(encoding="utf-8"))
        for row in data:
            en = row.get("frontEnglish") or row.get("front_english") or ""
            ex = row.get("exampleSentence") or row.get("example_sentence") or ""
            if en:
                items.append((en, "en-US"))
            if ex:
                items.append((ex, "en-US"))

    seen = set()
    unique = []
    for txt, lang in items:
        key = compute_neural_key(txt, lang)
        if key not in seen:
            seen.add(key)
            unique.append((txt, lang, key))
    return unique


def pick_macos_voices() -> tuple[str, str]:
    out = subprocess.check_output(["say", "-v", "?"], text=True)
    us_candidates = ["Ava (Enhanced)", "Samantha (Enhanced)", "Allison (Enhanced)", "Samantha", "Alex"]
    uk_candidates = ["Daniel (Enhanced)", "Serena (Enhanced)", "Oliver (Enhanced)", "Daniel", "Serena"]
    us_voice = next((v for v in us_candidates if v in out), "Samantha")
    uk_voice = next((v for v in uk_candidates if v in out), "Daniel")
    return us_voice, uk_voice


def synth_with_macos(entries: list[tuple[str, str, str]]) -> None:
    us_voice, uk_voice = pick_macos_voices()
    print(f"🎙️ Используем голоса macOS: US='{us_voice}', UK='{uk_voice}'")
    with tempfile.TemporaryDirectory() as tmpdir:
        tmp = Path(tmpdir)
        for txt, lang, key in entries:
            out_mp3 = OUT_DIR / f"{key}.mp3"
            if out_mp3.exists() and out_mp3.stat().st_size > 500:
                continue
            voice = uk_voice if ("gb" in lang.lower() or "uk" in lang.lower()) else us_voice
            aiff = tmp / f"{key}.aiff"
            subprocess.run(["say", "-v", voice, "-r", "175", "-o", str(aiff), txt], check=True)
            # Конвертируем в компактный MP3 (если есть ffmpeg/lame) или AAC в .mp3 контейнере через afconvert
            has_ffmpeg = subprocess.run(["which", "ffmpeg"], capture_output=True).returncode == 0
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
    print(f"🎙️ Найдено уникальных реплик/фраз: {len(entries)}")
    synth_with_macos(entries)
    print(f"✅ Готово! Сгенерировано {len(list(OUT_DIR.glob('*.mp3')))} аудиофайлов в {OUT_DIR}")


if __name__ == "__main__":
    main()
