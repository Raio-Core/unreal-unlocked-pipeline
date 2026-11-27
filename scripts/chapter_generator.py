import sys
from pathlib import Path

def format_ts(seconds: int) -> str:
    m, s = divmod(max(0, seconds), 60)
    h, m = divmod(m, 60)
    return f"{h:02d}:{m:02d}:{s:02d}" if h else f"{m:02d}:{s:02d}"

if __name__ == "__main__":
    sample = [(0, "Intro & Architecture Goal"), (95, "C++ AttributeSet Setup"), (310, "Replication & CodeQL Check")]
    for sec, label in sample:
        print(f"{format_ts(sec)} - {label}")
