"""Pick the first installed font from a short list, so figures look the same with or without Times New Roman."""

from matplotlib import font_manager

have = {f.name for f in font_manager.fontManager.ttflist}
SERIF = next(f for f in ("Times New Roman", "Liberation Serif", "STIXGeneral") if f in have)
