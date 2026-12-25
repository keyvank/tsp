from pathlib import Path
song = Path("twinkle.raw").read_bytes()
Path("late.raw").write_bytes(bytes(2 * 11025) + song)
