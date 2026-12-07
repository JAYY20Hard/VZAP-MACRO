"""VZP Macro — entry point."""
import sys


def main() -> int:
    if sys.platform == "win32":
        import ctypes
        try:  # crisp UI + correct mouse coordinates on scaled displays
            ctypes.windll.shcore.SetProcessDpiAwareness(2)
        except Exception:
            pass
        try:  # own taskbar icon instead of python.exe's
            ctypes.windll.shell32.SetCurrentProcessExplicitAppUserModelID("VZP.Macro.1")
        except Exception:
            pass

    from PySide6.QtWidgets import QApplication
    from vzp_macro.ui import theme
    from vzp_macro.ui.main_window import MainWindow

    app = QApplication(sys.argv)
    app.setApplicationName("VZP Macro")
    app.setOrganizationName("VZP")
    app.setWindowIcon(theme.app_icon())
    w = MainWindow()
    w.show()
    return app.exec()


if __name__ == "__main__":
    sys.exit(main())
