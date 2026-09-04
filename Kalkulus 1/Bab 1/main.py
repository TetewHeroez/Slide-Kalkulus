"""
Kalkulus 1 - Bab 1: Bilangan Real
Slide presentasi menggunakan Manim + Manim-Slides.

Render:
    manim-slides render main.py Bab1

Convert ke HTML:
    manim-slides convert Bab1 index.html
"""

import sys
import os

# Tambahkan root project ke path agar bisa import config & intro
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))

from manim import *
from manim_slides import Slide
from config import apply_manim_config, TEXT_COLOR
from intro import titlePage

# Terapkan konfigurasi global
apply_manim_config()


class Bab1(Slide):
    """Slide presentasi Bab 1: Bilangan Real."""

    def construct(self):
        # ==========================================
        # Slide 1: Halaman Judul
        # ==========================================
        titlePage(self, "Bab 1: Bilangan Real", "Tetew Heroez")

        # ==========================================
        # Slide 2: (Template untuk konten berikutnya)
        # ==========================================
        # Tambahkan slide konten di sini.
        # Contoh pattern:
        #
        # judul = Text("Sub-Topik", font_size=40, color=TEXT_COLOR)
        # judul.to_edge(UP)
        # self.play(Write(judul))
        # self.next_slide()
        #
        # self.play(FadeOut(judul))
