"""Renders the VZP Macro logo to assets/vzp_macro.ico and .png (run before building the exe)."""
import sys
from pathlib import Path

from PySide6.QtGui import QGuiApplication

app = QGuiApplication(sys.argv)
from vzp_macro.ui.theme import make_icon_pixmap  # noqa: E402

out = Path(__file__).parent / "assets"
out.mkdir(exist_ok=True)
make_icon_pixmap(256).save(str(out / "vzp_macro.png"))
ok = make_icon_pixmap(256).save(str(out / "vzp_macro.ico"))
print("Icon written:" if ok else "ICO export failed (PNG still written):", out)
