# Journaly Docs

> **Prasyarat wajib:** baca [`AGENTS.md`](AGENTS.md) sampai selesai sebelum menggunakan dokumen ini atau Markdown lain di folder Docs.

Folder `Journaly/Docs/` menyimpan konteks produk, keputusan engineering, workplan, panduan fitur, dan bukti status. Folder ini terlihat di bawah group Journaly pada Xcode Project Navigator, tetapi seluruh isinya harus dikecualikan dari target aplikasi.

## Mulai dari sini

Urutan baca dasar untuk setiap agent:

1. `AGENTS.md` di root repository.
2. `Journaly/Docs/AGENTS.md` — aturan kerja lengkap.
3. `LEARNING_WORKFLOW.md` — cara agent mengajar dan mendampingi pengguna.
4. `CODEX_CONTEXT.md` — produk, scope, prinsip, dan keputusan kanonis.
5. `DESIGN_PRIORITY_AND_CONTRAST.md` — gerbang jenis aplikasi, hierarchy, reading order, semantic color, dan contrast.
6. `IOS_ARCHITECTURE.md` — arsitektur dan engineering.
7. `WORKPLAN.md` — workplan fondasi serta fitur kuning.
8. `FEATURE_ROADMAP.md` — dependency dan urutan semua warna.
9. Guide warna yang relevan di `Features/`.
10. `YELLOW_UI_SPEC.md` bila pekerjaan menyentuh UI fitur kuning yang sudah direview di Sketch.
11. `FOUNDATION_MODELS_GUIDE.md` bila pekerjaan menyentuh AI.
12. `STATUS_CHECKLIST.md` sebelum dan sesudah implementasi.
13. `JOURNALY_CONTEXT.md` untuk riset pendukung.

## Indeks dokumen

| Dokumen | Fungsi |
|---|---|
| `AGENTS.md` | Kontrak operasional kanonis untuk AI/coding agent. |
| `LEARNING_WORKFLOW.md` | Kontrak guru–murid, micro-step, kebijakan kode, review, dan checkpoint. |
| `CODEX_CONTEXT.md` | Keputusan produk dan batas scope. |
| `DESIGN_PRIORITY_AND_CONTRAST.md` | Kontrak riset jenis aplikasi, hierarchy informasi, urutan baca, semantic color, contrast, dan design validation. |
| `IOS_ARCHITECTURE.md` | Arsitektur iOS, lapisan, privacy, testing, dan Definition of Done. |
| `WORKPLAN.md` | Langkah executable fondasi dan fitur kuning. |
| `JY_201_REPOSITORY_CONTRACT.md` | Desain kontrak, perilaku, error, pencarian, concurrency, dan strategi test JY-201. |
| `JY_201_IMPLEMENTATION_PLAN.md` | Urutan implementasi test-first JY-201 yang dikerjakan pengguna di Xcode. |
| `YELLOW_UI_SPEC.md` | Specification ukuran, typography, spacing, pin/layout, warna, dan mapping implementasi untuk UI kuning yang sudah direview di Sketch. |
| `FEATURE_ROADMAP.md` | Workplan lintas warna, dependency, gate, dan release sequence. |
| `STATUS_CHECKLIST.md` | Satu sumber status, evidence build/test/QA, dan completion gates. |
| `FOUNDATION_MODELS_GUIDE.md` | Guide dan workplan Apple Foundation Models on-device. |
| `JOURNALY_CONTEXT.md` | Research context dan ideation yang mendasari produk. |
| `Features/README.md` | Indeks guide produk/UX/engineering untuk setiap warna. |

## Guide fitur berdasarkan warna

- `Features/YELLOW_CORE_JOURNAL.md` — jurnal inti.
- `Features/GREEN_GOAL_PROGRESS.md` — goal, bullet journal, dan progress.
- `Features/WHITE_GUIDED_REFLECTION.md` — prompt dan guided reflection.
- `Features/ORANGE_SELF_COMPASSION_FUTURE_SELF.md` — self-compassion dan future self.
- `Features/RED_MEMORY_CAPSULE.md` — foto, audio, memory, dan travel.
- `Features/PURPLE_CLOSURE_LETTER.md` — unsent/closure letter.
- `Features/BLACK_THOUGHT_UNPACK.md` — thought record dan thought unpack.

## Aturan pemeliharaan

- Jangan menyimpan isi jurnal pengguna, secret, credential, transkrip, prompt sensitif, atau data pribadi pada dokumentasi.
- Gunakan contoh sintetis yang jelas fiktif.
- Ubah scope di `CODEX_CONTEXT.md`, roadmap, guide terkait, dan status dalam perubahan yang sama.
- Catat sumber riset serta tanggal peninjauan untuk klaim yang dapat berubah.
- Jangan memasukkan file dokumentasi ke bundle/target aplikasi.
- Jangan memberi centang fitur hanya karena dokumen atau struktur folder sudah tersedia.
