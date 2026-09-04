# 📐 Slide-Kalkulus

Slide presentasi mata kuliah Kalkulus menggunakan **Manim** + **Manim-Slides**.  
Setiap Bab memiliki slide animasi yang bisa di-export ke HTML.

## 📁 Struktur Project

```
Slide-Kalkulus/
├── config.py            # Konfigurasi warna, font, path (sentral)
├── intro.py             # Fungsi titlePage() — halaman judul reusable
├── requirements.txt     # Dependencies Python
├── setup.ps1            # Script setup environment
├── build.ps1            # Script render & convert ke HTML
├── assets/
│   └── ITS.svg          # Logo ITS
├── Kalkulus 1/
│   ├── Bab 1/           # Bilangan Real
│   │   ├── main.py      # Source slide (Manim)
│   │   └── index.html   # Output HTML (hasil convert)
│   ├── Bab 2/
│   └── Bab 3/
└── Kalkulus 2/
```

## 🚀 Setup (Pertama Kali)

### 1. Prasyarat

- **Python 3.8+** — [Download](https://www.python.org/downloads/)
- **FFmpeg** — diperlukan oleh Manim — [Download](https://ffmpeg.org/download.html)
- **LaTeX** (opsional, untuk rumus) — [MiKTeX](https://miktex.org/) atau [TeX Live](https://tug.org/texlive/)

### 2. Install Dependencies

```powershell
# Jalankan setup script (buat venv + install)
.\setup.ps1
```

Atau manual:

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

## 🎬 Cara Pakai

### Aktifkan Virtual Environment

```powershell
.\.venv\Scripts\Activate.ps1
```

### Render Slide

```powershell
# Render Bab 1
cd "Kalkulus 1\Bab 1"
manim-slides render main.py Bab1

# Presentasi langsung
manim-slides present Bab1

# Convert ke HTML
manim-slides convert Bab1 index.html
```

### Build Semua Sekaligus

```powershell
# Dari root project
.\build.ps1

# Atau bab tertentu saja
.\build.ps1 -Bab "Bab 1"
```

## ✏️ Menambah Bab Baru

1. Buat folder baru, misal `Kalkulus 1/Bab 2/`
2. Buat `main.py` di dalamnya, ikuti template dari Bab 1:

```python
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))

from manim import *
from manim_slides import Slide
from config import apply_manim_config, TEXT_COLOR
from intro import titlePage

apply_manim_config()

class Bab2(Slide):
    def construct(self):
        titlePage(self, "Bab 2\nJudul Bab", "Tetew Heroez")
        # ... tambahkan slide konten
```

3. Tambahkan entry di `build.ps1`:

```powershell
@{ Kalkulus = "Kalkulus 1"; BabName = "Bab 2"; ClassName = "Bab2" }
```

## 🎨 Kustomisasi

Ubah warna, font, dan layout di [`config.py`](config.py):

| Setting | Default | Keterangan |
|---|---|---|
| `BG_COLOR` | `WHITE` | Background slide |
| `TEXT_COLOR` | `BLACK` | Warna teks utama |
| `ACCENT_COLOR` | `GRAY_E` | Garis dekorasi |
| `FONT_SIZE_TITLE` | `48` | Ukuran judul |
| `FONT_SIZE_BODY` | `36` | Ukuran body |

## 📦 Dependencies

| Package | Fungsi |
|---|---|
| [manim](https://www.manim.community/) | Engine animasi matematika |
| [manim-slides](https://github.com/jeertmans/manim-slides) | Slide presentation + HTML export |
