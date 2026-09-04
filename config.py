"""
config.py - Konfigurasi sentral untuk semua slide Kalkulus.

Semua warna, ukuran font, dan path asset didefinisikan di sini
agar konsisten di seluruh project.
"""

from manim import *
import os

# ============================================
# PATH
# ============================================

# Root directory project (dimana config.py berada)
PROJECT_ROOT = os.path.dirname(os.path.abspath(__file__))

# Folder assets (logo, gambar, dll)
ASSETS_DIR = os.path.join(PROJECT_ROOT, "assets")

# Path logo
LOGO_ITS_PATH = os.path.join(ASSETS_DIR, "ITS.svg")

# ============================================
# WARNA (Tema: Formal Akademik - Putih)
# ============================================

BG_COLOR = WHITE              # Background slide
TEXT_COLOR = BLACK             # Warna teks utama
ACCENT_COLOR = GRAY_E         # Warna garis aksen / dekorasi
SUBTITLE_COLOR = GRAY_D       # Warna subtitle / teks sekunder
HIGHLIGHT_COLOR = BLUE_D      # Warna highlight / emphasis

# ============================================
# TIPOGRAFI
# ============================================

FONT_SIZE_TITLE = 48           # Judul slide
FONT_SIZE_SUBTITLE = 32        # Subtitle
FONT_SIZE_BODY = 36            # Body text
FONT_SIZE_SMALL = 24           # Catatan kecil / footer

# ============================================
# LAYOUT
# ============================================

LOGO_HEIGHT = 1                # Tinggi logo di slide
LOGO_BUFF = 0.3               # Jarak logo dari corner

# ============================================
# FUNGSI HELPER
# ============================================

def apply_manim_config():
    """
    Terapkan konfigurasi Manim global.
    Panggil di awal setiap file main.py.
    """
    config.background_color = BG_COLOR
