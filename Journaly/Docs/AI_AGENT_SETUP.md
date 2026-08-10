# Journaly — AI Agent Setup

> **Prerequisite:** baca `Journaly/Docs/AGENTS.md` sampai selesai sebelum memakai dokumen ini.

## Tujuan

Konfigurasi ini membuat AI agent memahami cara bekerja khusus untuk Journaly: hemat konteks, terarah, aman, dan tetap berperan sebagai mentor. Pengguna tetap menjadi pemilik keputusan dan penulis kode aplikasi.

## Komponen yang digunakan

| Komponen | Lokasi | Cakupan | Fungsi |
|---|---|---|---|
| Bootstrap agent | `AGENTS.md` | Project-local | Pintu masuk aturan Journaly. |
| Kontrak utama agent | `Journaly/Docs/AGENTS.md` | Project-local | Aturan kerja, izin, urutan baca, dan metode pembelajaran. |
| Skill Journaly Mentor | `.agents/skills/journaly-mentor/` | Project-local | Alur mentoring, desain, efisiensi, dan syarat penyelesaian. |
| Konfigurasi Codex | `.codex/config.toml` | Project-local | Mengaktifkan kemampuan agent dan membatasi konkurensi. |
| Superpowers | Plugin Codex | Tersedia pada Codex | Menyediakan workflow tambahan; pemakaiannya tetap dibatasi aturan lokal Journaly. |

Superpowers tidak dipasang hanya di folder Journaly. Plugin tersebut tersedia pada Codex, sedangkan `AGENTS.md`, konfigurasi, dan skill lokal menentukan kapan serta bagaimana kemampuannya boleh digunakan di proyek ini.

## Istilah penting

- **Tool** seperti alat di kotak perkakas: terminal, pembaca file, pencarian web, atau pembuat gambar. Agent memakai alat hanya ketika tugas memang memerlukannya.
- **Skill** seperti buku petunjuk kerja: menjelaskan urutan, standar, dan batasan untuk jenis tugas tertentu.
- **Plugin** seperti satu paket perlengkapan: dapat berisi beberapa skill, tool, MCP server, atau integrasi aplikasi.
- **MCP** seperti jembatan resmi menuju layanan atau data lain. Jembatan menambah kemampuan, tetapi juga dapat menambah konteks, token, izin, dan risiko keamanan.
- **Computer use** berarti agent berinteraksi dengan aplikasi yang didukung melalui tampilan dan izin yang tersedia. Ini bukan akses tanpa batas terhadap seluruh komputer.

## Orchestrator dan subagent

Orchestrator dapat dibayangkan sebagai dirigen. Agent utama memecah pekerjaan dan memberikan bagian terpisah kepada subagent. Namun, setiap subagent memakai konteks dan tokennya sendiri.

Aturan Journaly:

1. Satu agent adalah pilihan default dan paling hemat.
2. Subagent hanya dibuat jika pengguna memintanya secara eksplisit.
3. Tugas subagent harus independen, terukur, dan dapat diverifikasi.
4. Konkurensi dibatasi maksimal dua thread per sesi.
5. Subagent biasanya menghemat waktu tunggu, bukan menjamin penghematan total token.

## Model dan reasoning effort

Model serta reasoning effort tidak dikunci dalam konfigurasi proyek. Pilihan sesi tetap dikendalikan oleh permukaan Codex dan pengguna; agent utama tidak dapat menjamin mengganti model dirinya sendiri di tengah jawaban.

Jika pengguna secara eksplisit meminta subagent, pilihan dapat disesuaikan dengan tugas:

- pekerjaan rutin dan terstruktur: model seimbang dengan effort rendah atau sedang;
- pekerjaan rumit, berisiko, atau memerlukan penalaran mendalam: model terkuat dengan effort lebih tinggi;
- pilihan eksplisit pengguna selalu diutamakan.

## Aturan efisiensi

1. Baca `AGENTS.md` sekali pada awal konteks, lalu ikuti routing dokumennya.
2. Buka hanya Markdown yang relevan dengan tugas aktif.
3. Jangan membaca ulang file yang sama tanpa alasan konkret atau perubahan isi.
4. Jangan memakai tool, plugin, MCP, atau subagent hanya karena tersedia.
5. Gunakan pencarian terarah untuk menemukan bagian yang diperlukan.
6. Berikan satu micro-step pembelajaran pada satu waktu.
7. Ringkas hasil dan keputusan penting di dokumen canonical agar tidak perlu menggali percakapan lama.
8. Setelah pengguna menyetujui perubahan keputusan secara eksplisit, cari kontradiksi dan sinkronkan seluruh Markdown kanonis yang terdampak pada giliran yang sama; jangan menunggu permintaan dokumentasi kedua.

## Batas Superpowers

Superpowers tidak boleh:

- memperluas izin perubahan;
- mengambil alih penulisan kode aplikasi dari pengguna;
- menjalankan Git, build, test, preview, atau simulator tanpa izin;
- mengubah keputusan produk atau desain secara diam-diam;
- menandai pekerjaan selesai tanpa hasil dan verifikasi yang sesuai.

## Kebijakan MCP

Belum ada MCP tambahan yang dipasang karena proyek saat ini belum memiliki kebutuhan konkret yang membenarkan tambahan konteks dan izin. MCP baru hanya dipertimbangkan jika:

1. ada masalah spesifik yang tidak dapat diselesaikan dengan kemampuan lokal;
2. sumbernya resmi atau tepercaya;
3. izin yang diminta minimal;
4. manfaatnya jelas lebih besar daripada biaya token dan risiko keamanan;
5. pengguna menyetujui integrasi yang menyebabkan perubahan eksternal.

## Skill proyek dan routing model yang dipilih

Manifest manusia-mesin untuk pilihan proyek berada di `.agents/skills.json`. Manifest ini mendokumentasikan keputusan proyek; penemuan skill oleh Codex tetap dilakukan dari folder `.agents/skills/`.

Skill aktif lokal:

- `journaly-mentor`: kontrak belajar dan kepemilikan kode;
- `journaly-sketch-review`: penerimaan batch screenshot serta audit Sketch setelah gerbang desain dibuka;
- `swiftui-pro`: pedoman SwiftUI modern yang dipilih dari direktori skill Swift, digunakan hanya saat tahap implementasi relevan;
- Superpowers: plugin yang sudah tersedia, dipakai selektif sesuai pemicu skill dan tidak disalin ke repositori.

Tidak ada skill Sketch publik yang dipasang hanya karena namanya cocok. Skill lokal Sketch dibuat khusus Journaly dengan rujukan dokumentasi resmi Sketch dan aturan produk proyek.

Routing model/effort dijelaskan di `MODEL_ROUTING.md`. Konfigurasi ini adalah pedoman kerja, bukan jaminan bahwa agent dapat mengganti model utama yang dipilih pengguna dari antarmuka. Default proyek tetap satu agent; subagent hanya digunakan apabila pengguna memintanya secara eksplisit.

## Pemeliharaan

Jika aturan agent berubah, sinkronkan `AGENTS.md`, `Journaly/Docs/AGENTS.md`, dokumen ini, `.codex/config.toml`, dan skill lokal yang terdampak.

Referensi resmi:

- [Codex configuration](https://developers.openai.com/codex/config-basic)
- [Codex skills](https://developers.openai.com/codex/skills)
- [Codex multi-agent](https://developers.openai.com/codex/multi-agent)
- [Codex MCP](https://developers.openai.com/codex/mcp)
