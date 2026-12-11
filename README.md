<p align="center">
  <img src="assets/app_icon.png" alt="SysFile Studio Logo" width="96" height="96" />
</p>

<h1 align="center">SysFile Studio v2.0</h1>

<p align="center">
  <strong>Virtual File System (VFS) &amp; Lossless Compression Suite untuk Windows</strong><br/>
  Aplikasi desktop mandiri (<em>standalone</em>) siap install di laptop Windows lain — <strong>tanpa perlu install Python!</strong>
</p>

<p align="center">
  <img alt="Platform" src="https://img.shields.io/badge/Platform-Windows%2010%20%2F%2011-0078D6?style=flat-square&logo=windows" />
  <img alt="Version" src="https://img.shields.io/badge/Version-2.0.0-10b981?style=flat-square" />
  <img alt="Dependencies" src="https://img.shields.io/badge/Dependencies-None%20(Standalone%20EXE)-3b82f6?style=flat-square" />
  <img alt="License" src="https://img.shields.io/badge/License-MIT-8b5cf6?style=flat-square" />
</p>

---

## Fitur Utama

- **Dashboard Monitoring** — Kartu ringkasan KPI, grafik Donut kapasitas ruang & Inode VFS secara *real-time*, tombol aksi cepat, dan tabel riwayat aktivitas.
- **VFS Studio (Virtual File System `MYVFS100`)**:
  - **File Explorer Visual**: pohon direktori, buat/baca/edit file teks & preview hex biner, salin, pindah/ganti nama, hapus rekursif, klik kanan, serta impor/ekspor dari Windows.
  - **Inspektor Disk & Peta Blok Bitmap**: melihat metadata Superblock (Block 0) dan peta visual alokasi blok sistem, blok terpakai, serta blok kosong.
  - **Terminal CLI VFS Terintegrasi**: mendukung perintah shell (`format`, `open`, `info`, `ls`, `cd`, `mkdir`, `create`, `read`, `copy`, `move`, `delete`, `tree`, `import`, `export`).
- **Compression Studio (Lossless 100%)**:
  - Mendukung kompresi **File Tunggal** maupun **Folder (Multi-File & Subfolder)**.
  - 3 algoritma buatan sendiri: **Huffman (`.huff`)**, **LZ77 (`.kres`)**, dan **RLE (`.rle`)**.
  - **Benchmark 3 Algoritma Sekaligus** lengkap dengan tabel metrik serta grafik perbandingan rasio kompresi (%) dan waktu eksekusi (ms).
- **Dekompresi & Inspeksi Arsip** — Membaca header biner `KRES` secara otomatis dan memulihkan file/folder 100% utuh (*bit-for-bit*).
- **Pengujian Sistem (Unit Test Runner)** — Menjalankan seluruh 13 skenario uji otomatis (8 VFS + 5 Kompresi) langsung dari antarmuka aplikasi.
- **Dark & Light Mode Live** — Ganti tema gelap/terang langsung dari sidebar atau tombol `Ctrl+T`.

---

## Struktur Folder Rilis

```text
SysFile-Studio-Release/
├── app/
│   └── SysFileStudio.exe       # File software Windows mandiri (standalone)
├── assets/
│   ├── app_icon.ico            # Ikon Windows untuk Desktop & Start Menu
│   └── app_icon.png            # Logo aplikasi
├── installer/
│   └── installer.iss           # Skrip Inno Setup (opsional untuk Setup Wizard .exe)
├── Install.bat                 # Installer otomatis ke Windows (Desktop + Start Menu)
├── Uninstall.bat               # Penghapus instalasi bersih
├── Jalankan_Portabel.bat       # Jalankan langsung tanpa perlu install
├── LICENSE                     # Lisensi MIT
└── README.md                   # Dokumentasi ini
```

---

## Cara Install di Laptop Lain (Windows 10 / 11)

> **Catatan:** Laptop tujuan **tidak perlu** menginstall Python atau library tambahan apa pun.

### 1. Download Repository
- Klik tombol hijau **`Code`** → **`Download ZIP`** di halaman GitHub ini, lalu **ekstrak** seluruh isi file ZIP ke sebuah folder.
- Atau clone via Git:
  ```bash
  git clone https://github.com/<username-kamu>/<nama-repo>.git
  ```

### 2. Pilih Mode Pemakaian

#### Opsi A — Install Permanen ke Windows *(Rekomendasi)*
1. Buka folder hasil ekstrak.
2. Klik ganda **`Install.bat`**.
3. Aplikasi akan terpasang ke `%LOCALAPPDATA%\SysFileStudio`, otomatis membuat shortcut di **Desktop** & **Start Menu**, dan terdaftar di **Windows Installed Apps**.
4. Untuk menghapus instalasi kapan saja, klik ganda **`Uninstall.bat`** atau melalui **Start Menu → SysFile Studio → Uninstall SysFile Studio**.

#### Opsi B — Mode Portabel *(Tanpa Install)*
- Cukup klik ganda **`Jalankan_Portabel.bat`** (atau langsung klik ganda `app\SysFileStudio.exe`).

#### Opsi C — Membuat Setup Wizard `.exe` *(Opsional)*
- Buka `installer\installer.iss` menggunakan [Inno Setup](https://jrsoftware.org/isinfo.php), lalu klik **Build → Compile** untuk menghasilkan `Setup_SysFileStudio_v2.0.exe`.

---

## Pintasan Keyboard (Shortcuts)

| Shortcut | Fungsi |
| :--- | :--- |
| `Ctrl + 1` – `Ctrl + 6` | Berpindah halaman menu (Dashboard, VFS, Kompresi, Dekompresi, Uji Sistem, Panduan) |
| `Ctrl + N` | Format / Buat Virtual Disk VFS Baru (`.vfs`) |
| `Ctrl + O` | Buka file Virtual Disk VFS (`.vfs`) |
| `Ctrl + T` | Ganti tema **Dark Mode / Light Mode** |
| `F5` | Refresh data & statistik |
| `Ctrl + Q` | Keluar dari aplikasi |

---

## Catatan Keamanan Windows SmartScreen

Karena `SysFileStudio.exe` adalah aplikasi tugas kuliah yang belum ditandatangani dengan sertifikat berbayar (*code-signing certificate*), Windows SmartScreen mungkin menampilkan peringatan *"Windows protected your PC"* saat pertama kali dijalankan di laptop baru.  
Klik **`More info`** → **`Run anyway`** untuk menjalankan aplikasi.
