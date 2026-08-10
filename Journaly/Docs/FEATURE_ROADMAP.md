# Journaly — Feature Roadmap by Color

> **Prasyarat wajib:** baca `Journaly/Docs/AGENTS.md`, `CODEX_CONTEXT.md`, dan `IOS_ARCHITECTURE.md` sampai selesai sebelum menggunakan roadmap ini.

Dokumen ini mengubah peta ideation berwarna menjadi urutan delivery yang dapat dieksekusi. Detail produk, UX, model data, testing, dan acceptance criteria berada pada guide masing-masing warna.

## 1. Tujuan dan batas

- Menentukan dependency dan gate antarfase tanpa mengaktifkan pekerjaan secara otomatis.
- Menjaga core journaling tetap sederhana, lokal, dan dapat berjalan tanpa AI.
- Menghindari pembangunan tujuh produk terpisah; semua warna memakai fondasi entry, repository, design system, privacy, dan accessibility yang sama.
- Memisahkan fitur non-AI dari enhancement AI sehingga device yang tidak mendukung Foundation Models tetap memperoleh pengalaman lengkap.
- Menunda keputusan yang belum tervalidasi daripada menguncinya di schema atau UI terlalu dini.

Roadmap ini adalah rekomendasi urutan, bukan janji tanggal. Pengguna harus menyebut ID langkah atau milestone yang hendak diaktifkan.

## 2. Status resmi

| Status | Makna |
|---|---|
| `NOT STARTED` | Belum ada implementasi terverifikasi. Folder/placeholder tidak mengubah status. |
| `IN PROGRESS` | Ada pekerjaan aktif, tetapi completion gate belum lulus. |
| `BLOCKED` | Ada keputusan, dependency, atau kendala eksternal yang mencegah kemajuan. |
| `READY FOR QA` | Implementasi dan automated test selesai; manual QA/review masih diperlukan. |
| `DONE` | Seluruh acceptance criteria dan bukti pada `STATUS_CHECKLIST.md` lengkap. |

Hanya `STATUS_CHECKLIST.md` yang menjadi sumber status lintas fitur. Checklist pada guide adalah kriteria, bukan bukti dengan sendirinya.

## 3. Peta dependency

| Warna/fondasi | Dependency wajib | Dependency opsional | Dapat berjalan tanpa AI |
|---|---|---|---|
| Foundation proyek | Keputusan JY-000/JY-001 | CI | Ya |
| Kuning — Core Journal | Foundation, domain, persistence | App lock sebelum beta | Ya |
| Hijau — Goal & Progress | Kuning stabil, schema migration | Calendar/reminder | Ya |
| Putih — Guided Reflection | Kuning stabil, prompt library | Foundation Models untuk personalisasi | Ya |
| Oranye — Self-Compassion/Future Self | Kuning stabil, template/session boundary | Reminder/scheduled reveal | Ya |
| Merah — Memory Capsule | Kuning stabil, attachment storage, permission UX | Transcription | Ya |
| Ungu — Closure Letter | Kuning stabil, sensitive-content UX | Scheduled archive | Ya |
| Hitam — Thought Unpack | Kuning stabil, structured entry boundary | Foundation Models untuk bantuan ekstraksi | Ya |
| Foundation Models | Kuning selesai, privacy gate, supported OS/device | Warna putih/hitam/About | Tidak pada device yang unsupported; core tetap berjalan |

## 4. Urutan release yang direkomendasikan

### R0 — Product and engineering foundation

Gunakan `WORKPLAN.md` Phase 0–2.

Exit gate:

- Keputusan produk minimum disetujui.
- App composition root, domain, repository, dan SwiftData schema stabil.
- Migration plan, logging policy, fake repository, dan test harness tersedia.
- Belum ada feature milestone yang dianggap selesai hanya karena fondasi ada.

### R1 — Yellow Core Journal MVP

Gunakan `WORKPLAN.md` Phase 3–9 dan `Features/YELLOW_CORE_JOURNAL.md`.

Exit gate:

- Create, read, edit, delete, mood opsional, one-line, dan five-minute mode bekerja.
- `JY-303` pencarian lokal text/tanggal/mood beserta history yang dapat dihapus bekerja tanpa network atau AI.
- `JY-700–JY-702` app lock opt-in, snapshot protection, dan halaman Pengaturan lulus; lock tersedia sebelum beta tetapi default pengguna mati.
- Relaunch, background/foreground, error path, app lock, accessibility, localization, dan privacy audit lulus.
- Tidak ada jaringan tak disengaja atau isi jurnal di log.
- Beta readiness disetujui pengguna.

### R2 — Shared extensibility hardening

Tujuan: menyiapkan ekstensi warna tanpa membuat framework generik berlebihan.

Langkah:

- `SH-200` Audit domain entry dan pastikan variasi memakai stable identifiers/versioned payload.
- `SH-201` Tambahkan migration fixture dari schema kuning.
- `SH-202` Definisikan capability/feature flag internal untuk fitur eksperimental.
- `SH-203` Audit navigation, search, delete cascade, export/backup behavior, dan storage budget.
- `SH-204` Ekstrak template/session component hanya jika minimal dua warna memerlukan semantics yang sama.

Exit gate:

- Data kuning lama tetap dapat dibaca setelah warna baru ditambahkan.
- Fitur dapat dimatikan tanpa membuat entry lama hilang.
- Tidak ada abstraksi yang hanya memiliki satu implementasi tanpa alasan testing atau boundary sistem.

### R3 — Structured non-AI experiences

Urutan rekomendasi:

1. Putih versi prompt statis.
2. Oranye.
3. Ungu.
4. Hitam versi manual.
5. Hijau.

Alasan: putih/oranye/ungu/hitam dapat memvalidasi pola template dan structured entry dengan risiko storage lebih kecil; hijau membawa lifecycle goal/progress yang lebih luas. Pengguna boleh memilih urutan lain setelah dependency diverifikasi.

Exit gate tiap warna:

- Guide warna terkait selesai.
- Entry lintas warna coexist tanpa mengubah makna entry lama.
- Pengguna dapat membedakan mode, keluar tanpa kehilangan tulisan, dan menghapus datanya.
- Copy tidak memaksa, mendiagnosis, atau membuat klaim kesehatan mental.

### R4 — Red media foundation

Kerjakan setelah storage, migration, dan privacy kuning stabil.

Exit gate:

- Foto/audio memiliki ownership, lifecycle, cleanup, quota, dan failure recovery yang jelas.
- Permission denial tidak memblokir text journal.
- Orphan file, partial write, playback interruption, dan low-storage path diuji.
- Metadata lokasi tidak disimpan tanpa keputusan eksplisit.

### R5 — Foundation Models pilot

Gunakan `FOUNDATION_MODELS_GUIDE.md`. Mulai dari satu use case kecil yang bernilai dan dapat dievaluasi; rekomendasi awal adalah pertanyaan reflektif opsional pada putih, bukan analisis otomatis seluruh arsip.

Exit gate:

- Hanya model on-device yang dipakai; tidak ada Private Cloud Compute atau provider server.
- Availability dan locale diperiksa pada runtime.
- Consent granular, data selection, source attribution, delete/retry, unavailable state, safety copy, dan evaluation suite lulus.
- Core dan seluruh mode non-AI tetap berfungsi pada device unsupported.

### R6 — AI expansion

Hanya setelah pilot terbukti:

- `AI-X01` Pattern review opt-in dengan sumber terpilih.
- `AI-X02` Ringkasan periode yang diminta pengguna.
- `AI-X03` Thought-unpack assistance.
- `AI-X04` About versi AI, terpisah dari About manual.

Setiap use case memerlukan consent dan evaluation sendiri. Kelulusan satu use case tidak otomatis meluluskan yang lain.

## 5. Workstream lintas warna

### Product discovery

- Validasi kebutuhan, pemicu penggunaan, istilah, dan risiko emosional.
- Tentukan non-goals serta success signal yang tidak mendorong streak.
- Uji prototype dengan data sintetis dan skenario berhenti/skip/delete.

### Data architecture

- Pakai identifier stabil dan schema version.
- Tentukan ownership serta delete cascade setiap child object/attachment.
- Siapkan migration test sebelum mengubah production schema.
- Jangan menyimpan derived AI output sebagai kebenaran tentang pengguna.

### Privacy and safety

- Local-first dan offline-capable.
- Permission diminta saat fitur dipakai, dengan alasan spesifik.
- Sensitive resurfacing selalu opt-in.
- Hindari log payload sensitif; audit network dan app-switcher snapshot.

### Accessibility and localization

- Dynamic Type sampai accessibility sizes.
- VoiceOver label/value/order, Voice Control name, contrast, Reduce Motion, dan target sentuh.
- Arti tidak bergantung pada warna.
- String Catalog, format tanggal lokal, RTL/pseudo-localization bila relevan.

### Quality

- Unit test domain dan feature model.
- Integration test repository/migration/storage.
- UI test alur kritis dan recovery.
- Manual QA device/simulator matrix.
- Performance/memory/storage check sesuai fitur.

## 6. Gate sebelum suatu warna dimulai

- [ ] Pengguna mengaktifkan ID/milestone secara eksplisit.
- [ ] Problem statement dan target outcome disetujui.
- [ ] Scope dan non-goals jelas.
- [ ] Dependency sebelumnya berstatus `DONE` atau pengecualian disetujui.
- [ ] Keputusan terbuka yang memengaruhi schema/UX sudah dijawab.
- [ ] Threat/privacy review awal selesai.
- [ ] Acceptance criteria dan test matrix siap sebelum coding.
- [ ] Migration/rollback strategy siap bila schema berubah.

## 7. Gate sebelum suatu warna selesai

- [ ] Semua item wajib guide terkait selesai.
- [ ] Build Debug dan konfigurasi rilis relevan berhasil.
- [ ] Unit, integration, dan UI tests relevan lulus berulang.
- [ ] Manual QA utama, error, lifecycle, dan recovery lulus.
- [ ] Accessibility dan localization audit lulus.
- [ ] Privacy/security/log/network audit lulus.
- [ ] Migration serta delete/export/backup behavior terverifikasi.
- [ ] Known issues tidak memiliki blocker/severity tinggi.
- [ ] Evidence dicatat pada `STATUS_CHECKLIST.md`.
- [ ] Pengguna menerima scope yang benar-benar dikirim.

## 8. Hal yang tidak boleh dilakukan

- Membangun seluruh warna sekaligus.
- Memakai warna visual sebagai satu-satunya pembeda aksesibilitas.
- Menjadikan mood, prompt, goal, atau AI wajib untuk menyimpan jurnal.
- Mengubah teks asli pengguna berdasarkan output AI tanpa tindakan eksplisit.
- Membuka media/location/network permission saat launch.
- Menandai milestone selesai berdasarkan code review saja tanpa build/test/QA evidence.

## 9. Dokumen eksekusi

- Kuning: `WORKPLAN.md` + `Features/YELLOW_CORE_JOURNAL.md`.
- Warna lain: guide di `Features/` dengan ID langkah masing-masing.
- AI: `FOUNDATION_MODELS_GUIDE.md`.
- Status dan evidence: `STATUS_CHECKLIST.md`.
