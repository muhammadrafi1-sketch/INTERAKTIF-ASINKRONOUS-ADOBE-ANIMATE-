# Tugas Modul 3 — Media Interaktif Asinkronous
## "Persib Bandung: Champions Edition"

| Keterangan | Detail |
|---|---|
| Mata kuliah | Teknik Multimedia (Praktikum) |
| Modul | 3 — Media Interaktif Asinkronous |
| Aplikasi | Adobe Animate 2024 |
| Bahasa skrip | ActionScript 3.0 (AS3) |
| Ukuran stage | 1280 × 720 px |
| Frame rate | 30 fps |
| Jumlah frame | 1 (semua kontrol lewat ActionScript) |

---

## 1. Ringkasan Proyek

Aplikasi multimedia interaktif satu frame yang mengendalikan seluruh media secara
**asinkronous** (tidak bergantung pada playhead timeline). Semua tombol memanggil
ActionScript 3.0 untuk menyalakan/mematikan musik, video, teks, dan gambar.

Media yang digunakan:

- 2 file musik (MP3) — di-embed ke SWF lewat linkage class `musik1` dan `musik2`
- 2 file video (MP4) — diputar dengan komponen `FLVPlayback`
- 1 file gambar (`persib.jpg`) — poster klub
- 1 file teks eksternal (`deskripsi.txt`) — dimuat dengan `URLLoader`

---

## 2. Peta Tombol (Timeline Tree C1–C10)

| Kode | Tombol | Aksi | Implementasi AS3 |
|---|---|---|---|
| C1 | Musik 1 | Menyalakan musik 1 | `snd1.play(0)` |
| C2 | Musik 2 | Menyalakan musik 2 | `snd2.play(0)` |
| C3 | Stop Musik | Mematikan semua musik | `hentikanMusik()` |
| C4 | Video 1 | Memutar video 1 (portrait, selebrasi) | `video1.visible = true; video1.play()` |
| C5 | Video 2 | Memutar video 2 (landscape, pertandingan) | `video2.visible = true; video2.play()` |
| C6 | Stop Video | Menghentikan & menyembunyikan semua video | `stop(); seek(0); visible = false` |
| C7 | Tampil Teks | Menampilkan teks deskripsi | `description.alpha = 1` |
| C8 | Sembunyi Teks | Menyembunyikan teks deskripsi | `description.alpha = 0` |
| C9 | Tampil Gambar | Menampilkan poster Persib | `poster.alpha = 1` |
| C10 | Sembunyi Gambar | Menyembunyikan poster Persib | `poster.alpha = 0` |

Saat aplikasi pertama dibuka, semua media (video, teks, poster) dalam keadaan
tersembunyi. Pengguna memilih sendiri media yang ingin ditampilkan lewat tombol.

---

## 3. Struktur File

```
Tugas_Modul3_Persib/
├── Tugas_Modul3_Persib.fla      ← file proyek utama (buka di Adobe Animate 2024)
├── Tugas_Modul3_Persib.swf      ← hasil publish (butuh Flash Player projector)
├── Tugas_Modul3_Persib.html     ← wrapper HTML bawaan Animate
├── PANDUAN.md                   ← dokumen ini
├── deskripsi.txt                ← teks yang dimuat oleh tombol C7
├── video1.mp4                   ← video portrait 576×1024 (selebrasi)
├── video2.mp4                   ← video landscape 1024×576 (pertandingan)
├── musik1.mp3                   ← musik 1 (di-embed ke SWF)
├── musik2.mp3                   ← musik 2 (di-embed ke SWF)
├── persib.jpg                   ← gambar poster
├── actionscript_frame1.as       ← salinan kode AS3 (referensi/lampiran)
├── preview_runtime.png          ← tampilan awal aplikasi
├── preview_gambar.png           ← setelah C9 (poster tampil)
├── preview_teks.png             ← setelah C7 (teks tampil)
├── preview_video1.png           ← setelah C4 (video 1)
├── preview_video2.png           ← setelah C5 (video 2)
└── preview_stage.png            ← preview stage dari Adobe Animate
```

> **Penting:** `Tugas_Modul3_Persib.swf` membutuhkan `video1.mp4`, `video2.mp4`,
> dan `deskripsi.txt` di folder yang sama. File MP3 sudah tertanam di dalam SWF,
> jadi tidak wajib ikut saat menjalankan SWF.

---

## 4. Cara Menjalankan

### A. Lewat Adobe Animate 2024 (utama)

1. Buka `Tugas_Modul3_Persib.fla` di **Adobe Animate 2024**.
2. Pastikan panel **Compiler Errors** menunjukkan **0 Error(s), 0 Warning(s)**.
3. Tekan **Ctrl + Enter** (atau menu **Control → Test Movie → Test**).
4. Jendela uji akan menampilkan aplikasi. Klik tombol **C1–C10** untuk menguji
   musik, video, teks, dan gambar.

### B. Lewat SWF (Flash Player projector)

1. Jalankan `FlashPlayer.exe` bawaan Animate:
   `C:\Program Files\Adobe\Adobe Animate 2024\Players\FlashPlayer.exe`
2. Buka `Tugas_Modul3_Persib.swf` (File → Open, atau drag & drop ke jendela player).
3. Pastikan `video1.mp4`, `video2.mp4`, dan `deskripsi.txt` berada satu folder
   dengan SWF.

### C. Lewat HTML

`Tugas_Modul3_Persib.html` disertakan sebagai keluaran publish standar Animate.
Namun browser modern (Chrome/Edge/Firefox) sudah **tidak mendukung Flash Player**,
sehingga file HTML ini tidak dapat dijalankan di browser. Gunakan cara A atau B.

---

## 5. Catatan Teknis

- **Satu frame + `stop()`** — timeline berhenti di frame 1; semua interaksi
  dijalankan oleh event listener `MouseEvent.CLICK`.
- **Dua instance `FLVPlayback`**:
  - `video1`: 253 × 450 px (portrait), posisi x = 313.5, y = 100
  - `video2`: 800 × 450 px (landscape), posisi x = 40, y = 100
- **Penyembunyian video** memakai `visible = false` **dan** `alpha = 0`. Ini
  diperlukan karena Flash Player dapat memakai *stage video* yang tidak selalu
  menghormati properti `alpha` saja.
- **Musik** di-embed ke SWF melalui linkage class `musik1` dan `musik2`
  (Library → Properties → ActionScript Linkage). Musik tetap berbunyi meskipun
  file MP3 asli dipindahkan.
- **Volume video = 0** sesuai petunjuk modul, sehingga yang terdengar hanya
  musik. Musik akan berhenti otomatis saat berganti ke musik lain (C1/C2).
- **Teks deskripsi** dimuat asinkronous dari `deskripsi.txt` menggunakan
  `URLLoader`; bila file tidak ditemukan, ditampilkan pesan kesalahan.
- **Poster** dibuat dari `persib.jpg` di dalam movie clip `poster_mc`.
- Tombol C1–C10 adalah objek `Button` dengan instance name `btnC1` … `btnC10`.

---

## 6. Hasil Pengujian

- Publish SWF: berhasil, mengandung blok **DoABC** (ActionScript 3.0 terkompilasi)
  dan **SymbolClass** untuk `musik1`/`musik2`.
- Uji di **Adobe Flash Player 35 projector**: C1–C10 berfungsi.
- Uji di **Adobe Animate 2024 (Ctrl + Enter)**: berhasil, Compiler Errors
  **0 Error(s), 0 Warning(s)**.
- Semua kondisi awal bersih: tidak ada video/poster/teks yang bocor tampil
  sebelum tombol ditekan.

---

## 7. Troubleshooting

| Masalah | Penyebab & Solusi |
|---|---|
| Ctrl + Enter tidak memutar apa pun | Pastikan file dibuka dari dalam folder proyek dan panel Compiler Errors tidak berisi error. |
| Teks tidak muncul setelah C7 | Pastikan `deskripsi.txt` ada di folder yang sama dengan SWF/FLA. |
| Video tidak muncul setelah C4/C5 | Pastikan `video1.mp4` dan `video2.mp4` ada di folder yang sama dengan SWF. |
| Musik tidak terdengar | Periksa volume sistem; musik di-embed sehingga tidak butuh file MP3 eksternal. |
| SWF tampil kosong di browser | Flash Player sudah tidak didukung browser modern — gunakan Animate 2024 atau Flash Player projector. |
