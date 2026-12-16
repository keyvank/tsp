from pathlib import Path
from music import encode
from listen import signal

Path("music.raw").write_bytes(b"".join(encode(s) for s in signal))
