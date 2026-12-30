import json
import sys
import threading
from pathlib import Path

UI_LANGUAGES = [
    ("en", "English"),
    ("vi", "Tiếng Việt"),
    ("ja", "日本語"),
    ("ko", "한국어"),
]
SUPPORTED_LANGS = tuple(code for code, _ in UI_LANGUAGES)
UI_FONTS = {
    "vi": "Segoe UI",
    "en": "Segoe UI",
    "ja": "Yu Gothic UI",
    "ko": "Malgun Gothic",
}

_lock = threading.Lock()
_catalogs = {}
_current_lang = "en"


def _resolve_locales_dir():
    meipass = getattr(sys, "_MEIPASS", None)
    if meipass:
        candidate = Path(meipass) / "locales"
        if candidate.is_dir():
            return candidate
    return Path(__file__).resolve().parent / "locales"


def _load_catalog(code):
    if code in _catalogs:
        return _catalogs[code]
    path = _resolve_locales_dir() / f"{code}.json"
    data = {}
    if path.is_file():
        try:
            loaded = json.loads(path.read_text(encoding="utf-8"))
            if isinstance(loaded, dict):
                data = loaded
        except Exception:
            data = {}
    _catalogs[code] = data
    return data


def _normalize_lang(code):
    val = str(code or "").strip().lower()
    return val if val in SUPPORTED_LANGS else "en"


def set_language(code):
    global _current_lang
    norm = _normalize_lang(code)
    with _lock:
        _current_lang = norm
        _load_catalog(norm)
    return norm


def get_language():
    with _lock:
        return _current_lang


def get_ui_font(lang=None):
    code = _normalize_lang(lang) if lang is not None else get_language()
    return UI_FONTS.get(code, "Segoe UI")


def tr(key, lang=None, **kwargs):
    target = _normalize_lang(lang) if lang is not None else get_language()
    order = []
    for code in (target, "en", "vi"):
        if code not in order:
            order.append(code)
    text = None
    with _lock:
        for code in order:
            cat = _load_catalog(code)
            val = cat.get(key)
            if isinstance(val, str) and val != "":
                text = val
                break
    if text is None:
        text = str(key)
    if kwargs:
        try:
            return text.format(**kwargs)
        except Exception:
            return text
    return text
