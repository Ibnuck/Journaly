# Journaly — Model and Reasoning Routing

> Baca `AGENTS.md` terlebih dahulu. Dokumen ini mengatur pemilihan model secara hemat, bukan memberi izin untuk mengubah kode, menjalankan Git, build, test, atau simulator.

## Prinsip

- Model utama tidak dikunci di konfigurasi proyek supaya dapat disesuaikan dengan jenis tugas.
- Gunakan model dan reasoning effort terendah yang masih menghasilkan pekerjaan yang benar.
- Jangan menaikkan effort hanya karena tugas panjang; naikkan hanya bila risiko atau kompleksitas penalarannya memang bertambah.
- Jangan mengganti model task utama secara diam-diam. Pilihan model task utama tetap terlihat dan dikendalikan pengguna di Codex.
- Default adalah satu agent. Subagent hanya dipakai bila pengguna secara eksplisit meminta delegasi atau pekerjaan paralel.

## Routing yang disarankan

| Jenis pekerjaan | Model | Effort | Alasan |
|---|---|---:|---|
| Menerima dan mengatalogkan screenshot Sketch sebelum hard gate | GPT-5.6 Terra | Low | Hanya pencatatan ringkas, tanpa audit desain. |
| Penjelasan belajar satu micro-step, perubahan dokumentasi sederhana | GPT-5.6 Terra | Medium | Cepat dan hemat untuk pekerjaan terstruktur. |
| Audit terpadu seluruh desain setelah hard gate | GPT-5.6 Sol | High | Memerlukan konsistensi lintas layar, hierarki, aksesibilitas, dan handoff teknis. |
| Arsitektur Swift, privasi, Foundation Models, concurrency, atau debugging sulit | GPT-5.6 Sol | High | Risiko teknis dan kebutuhan penalaran lebih tinggi. |
| Pemeriksaan fakta atau API yang mungkin berubah | Model sesuai tugas + sumber resmi | Medium | Akurasi sumber lebih penting daripada effort maksimum. |

Effort `xhigh` atau lebih tinggi tidak menjadi default. Gunakan hanya ketika `high` telah terbukti tidak cukup untuk masalah yang sangat kompleks.

## Efisiensi konteks

- Baca satu file satu kali per kebutuhan dan simpan ringkasan kerja yang padat.
- Jangan membaca ulang screenshot atau Markdown yang tidak berubah.
- Untuk komponen desain yang dipakai ulang, dokumentasikan spesifikasi dasarnya sekali lalu catat hanya perbedaan variannya.
- Pisahkan sesi besar menjadi checkpoint yang jelas agar instruksi penting tidak hilang saat context compaction.
- Pasang skill spesialis secara bertahap ketika fasenya dimulai; jangan memuat semua skill Swift sekaligus.

## Batasan otomatisasi

Codex dapat memilih model khusus saat membuat subagent apabila pengguna meminta subagent dan alat mendukungnya. Codex tidak dapat menjamin pergantian model task utama secara otomatis di tengah percakapan; pengguna tetap memegang kontrol atas model task utama.
