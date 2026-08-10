# Journaly — On-Device Foundation Models Guide and Workplan

> **Prasyarat wajib:** baca `Journaly/Docs/AGENTS.md`, `CODEX_CONTEXT.md`, `IOS_ARCHITECTURE.md`, `FEATURE_ROADMAP.md`, guide fitur yang akan memakai AI, dan `STATUS_CHECKLIST.md`.

Status awal: `NOT STARTED`. Terakhir diverifikasi terhadap dokumentasi resmi Apple: 2 Agustus 2026.

## 1. Keputusan kanonis

- Gunakan Apple Foundation Models framework dengan **system language model on-device**.
- Tidak ada Private Cloud Compute, cloud LLM, provider server, atau fallback jaringan.
- AI adalah enhancement opt-in; core journaling dan versi non-AI setiap warna tetap lengkap.
- Pemrosesan dimulai hanya oleh tindakan eksplisit pengguna untuk use case dan sumber yang jelas.
- Teks asli pengguna tidak pernah ditimpa otomatis.
- Output AI bukan fakta, diagnosis, terapi, atau representasi final tentang pengguna.
- Jika OS/device/Apple Intelligence/model/locale tidak mendukung, tampilkan unavailable state yang jujur dan pertahankan alternatif non-AI.

Apple kini menyediakan abstraksi yang juga dapat mencakup model server/Private Cloud Compute. Kemampuan itu sengaja **tidak digunakan** karena bertentangan dengan privacy contract Journaly.

## 2. Use case priority

### Pilot yang direkomendasikan

Pertanyaan reflektif lanjutan pada satu entry atau selection kecil yang dipilih pengguna:

- input terbatas dan dapat dipreview;
- output singkat;
- manfaat mudah dipahami;
- dapat dibandingkan dengan prompt statis;
- tidak perlu membaca seluruh arsip.

### Setelah pilot terbukti

1. Pattern review atas entry yang dipilih dan rentang yang jelas.
2. Ringkasan harian/mingguan/bulanan yang diminta pengguna.
3. Thought-unpack suggestions yang dapat diterima/ditolak.
4. About versi AI, terpisah total dari About manual.

### Dilarang pada fase awal

- Background/autonomous analysis.
- “Kamu sedang mengalami …” atau diagnosis/sentiment truth.
- Crisis-risk classification.
- Advice medis, legal, atau finansial.
- Impersonation orang nyata atau orang yang sudah tiada.
- Analisis seluruh database secara diam-diam.
- Tool yang mengubah/menghapus jurnal berdasarkan keputusan model.

## 3. Capability and deployment strategy

Core app dapat mempertahankan deployment target iOS 17+, sedangkan implementasi Foundation Models dikompilasi dan dipanggil dengan availability guard untuk OS yang menyediakan framework. Jangan menaikkan minimum deployment seluruh app hanya untuk AI tanpa keputusan produk baru.

Runtime gate harus memeriksa, pada saat fitur digunakan:

1. OS/API availability.
2. `SystemLanguageModel.default.availability` atau API availability aktual.
3. Apple Intelligence/model readiness dan alasan unavailable.
4. `supportsLocale(_:)` untuk locale aplikasi/input yang relevan.
5. Consent use case.
6. Source selection yang tidak kosong dan masih tersedia.
7. Context/token budget.

Jangan cache hasil availability sebagai kebenaran permanen; keadaan dapat berubah setelah settings, download model, locale, atau OS update.

## 4. Arsitektur

```text
Feature View
  -> @MainActor Feature Model
      -> JournalIntelligenceService protocol
          -> OnDeviceFoundationModelService (@available)
              -> SystemLanguageModel
              -> LanguageModelSession
              -> PromptRegistry
              -> ContextBudgeter
          -> UnavailableJournalIntelligenceService

Feature Model
  -> JournalRepository (read selected sources)
  -> AIResultRepository (optional accepted/retained outputs only)
```

### Boundaries

`JournalIntelligenceService`:

- use-case-specific methods, bukan generic `askModel(String)`;
- async, cancellable, Sendable sesuai isolation design;
- mengembalikan domain output terstruktur;
- tidak mengenal SwiftUI atau SwiftData model langsung.

`PromptRegistry`:

- stable use-case ID;
- prompt/instruction version;
- minimum OS/model generation yang telah dievaluasi;
- supported locale evaluation status;
- expected structured output type;
- token/output budget dan safety notes.

`ContextBudgeter`:

- menerima hanya sumber yang dipilih;
- menghitung token dengan API framework aktual;
- menyisakan budget untuk instruction, schema, tool definitions, dan output;
- menolak/memperkecil selection secara transparan sebelum request.

`AIResultRepository`:

- hanya diperlukan jika pengguna memilih menyimpan output;
- menyimpan output, source IDs, use-case/prompt version, timestamps, accepted/edited state;
- tidak menyimpan transcript penuh tanpa kebutuhan dan consent;
- delete cascade serta stale-source behavior harus jelas.

## 5. Session lifecycle

- Buat session per task bounded; jangan memakai satu transcript tanpa batas untuk seluruh aplikasi.
- Instructions mendefinisikan peran, batas, tone, bahasa, dan output behavior.
- Prompt memuat task serta user-selected source; pisahkan keduanya dengan struktur yang jelas.
- Batalkan task ketika layar ditutup bila output tidak perlu dilanjutkan.
- Jangan persist transcript secara default. Transcript dapat berisi isi jurnal dan output sensitif.
- Ketika context penuh, buat selection lebih kecil atau session baru; jangan diam-diam membuang sumber.
- Prewarm hanya setelah profiling menunjukkan manfaat dan tanpa membuat pemrosesan tersembunyi.

Apple mendokumentasikan context window on-device yang terbatas dan menyediakan `contextSize`/`tokenCount` APIs. Implementasi harus membaca nilai aktual, bukan mengandalkan angka hard-coded lintas model/OS.

## 6. Structured output and guided generation

Gunakan guided generation (`@Generable` dan `@Guide`, sesuai API SDK aktual) untuk output yang masuk ke UI. Jangan meminta JSON/string lalu parsing manual jika tipe Swift terstruktur memadai.

Contoh kontrak konseptual:

```swift
struct ReflectionSuggestion {
    let question: String
    let rationale: String?
    let sourceEntryIDs: [UUID]
}
```

Aturan:

- Schema kecil dan fokus pada satu task.
- Constraint penting tetap divalidasi oleh kode domain.
- Source IDs berasal dari aplikasi, bukan dipercaya jika dihasilkan model.
- Field reasoning internal tidak ditampilkan/disimpan kecuali memang bernilai bagi pengguna.
- Output streaming memakai snapshot/partial state dan UI harus tahan field yang belum tersedia.
- Jangan memakai output model sebagai command untuk persistence.

## 7. Prompt design

- Satu tujuan yang jelas per request; instruction singkat, langsung, dan spesifik.
- Beri task decomposition di kode bila conditional terlalu kompleks.
- Tentukan tone tenang, non-klinis, tidak menghakimi, dan bahasa output.
- Batasi panjang/jumlah output secara eksplisit.
- Gunakan few-shot hanya bila evaluation membuktikan manfaat; semua contoh harus sintetis.
- Jangan memasukkan rahasia system prompt sebagai kontrol keamanan utama.
- Version setiap prompt dan evaluasi ulang ketika model/OS berubah.

Contoh intent, bukan prompt final:

```text
Hasilkan satu pertanyaan reflektif singkat berdasarkan hanya teks yang dipilih.
Jangan mendiagnosis, menyimpulkan perasaan, memberi nasihat, atau menyebut informasi
di luar teks. Gunakan Bahasa Indonesia yang netral. Jika tidak cukup konteks,
hasilkan pertanyaan terbuka yang tidak membuat asumsi.
```

Prompt final harus diuji pada variasi input, locale, panjang, ambiguity, dan sensitive content.

## 8. Context selection and long history

- Default: satu entry aktif atau selection eksplisit.
- Untuk beberapa entry, UI menunjukkan count/range serta memungkinkan review sumber.
- Sort/deduplicate ditentukan aplikasi.
- Jangan mengirim attachment binary; gunakan text/caption/transcript hanya bila use case dan consent mengizinkan.
- Jika selection terlalu besar, tawarkan memperkecil rentang atau proses bertahap yang transparan.
- Hierarchical summary hanya boleh memakai intermediate result berprovenance; jangan menjadikannya pengganti sumber permanen.
- Output selalu memiliki daftar source IDs yang ditentukan aplikasi agar pengguna dapat kembali ke asal.

## 9. Consent, transparency, and control

Sebelum request pertama untuk setiap use case:

- jelaskan AI berjalan pada perangkat;
- jelaskan data apa yang akan diproses dan untuk hasil apa;
- jelaskan output dapat salah;
- sediakan “Lanjutkan” dan “Batal”, tanpa dark pattern;
- simpan consent per use case/version bila diperlukan, bukan satu persetujuan kabur untuk semua AI.

Pada setiap request:

- tampilkan selection/range secara ringkas;
- beri progress/cancel;
- label hasil sebagai AI-generated;
- sediakan Retry, Edit/Use, Dismiss, Delete, dan View Sources yang relevan;
- jangan simpan output hanya karena selesai dibuat kecuali kontrak UI menyatakan jelas.

## 10. Error and unavailable states

Tangani kategori, bukan hanya satu pesan umum:

- OS/framework unavailable.
- Device tidak eligible atau Apple Intelligence dimatikan/model belum siap.
- Locale/input language unsupported.
- Context size exceeded.
- Safety/guardrail refusal.
- Session/tool/internal error.
- Cancellation.
- Source berubah/hilang selama request.
- Storage failure ketika pengguna memilih menyimpan output.

Copy harus menyatakan apa yang terjadi, apa yang dapat dilakukan, dan memastikan jurnal tetap tersedia. Jangan otomatis mencoba server.

## 11. Tool calling policy

Pilot tidak membutuhkan tool calling. Jika kelak dipakai:

- Tool read-only, local, use-case-specific, dan least privilege.
- Tool hanya mengakses source IDs yang telah disetujui.
- Arguments divalidasi; batasi result count dan token.
- Tool tidak boleh delete, edit, share, membuka network, atau mengubah preference.
- Catat metadata operasional non-sensitif untuk debugging tanpa payload.
- Unit test tool secara deterministik dan tangani repeated/invalid calls.

## 12. Safety and privacy

- Tidak ada journal input/output/transcript pada log, analytics, crash attachment, atau feedback attachment tanpa review dan consent eksplisit.
- Jangan mengirim model feedback yang berisi data pengguna secara otomatis.
- Output sensitif terlindungi app lock dan task-switcher snapshot.
- Guardrail framework bukan pengganti product safety, locale checks, dan evaluation.
- Untuk unsupported language, jangan memaksa proses karena safety coverage dapat berbeda.
- Data minimization berlaku meskipun pemrosesan on-device.

## 13. Evaluation strategy

Automated tests tidak bergantung pada output model nyata. Gunakan fake service untuk state, cancellation, error, retry, dan UI regression.

Model evaluation suite terpisah memakai dataset sintetis:

- Bahasa Indonesia natural, Inggris, mixed language, slang, typo, emoji.
- Entry pendek/panjang, ambigu, list, repeated text.
- Sensitive grief/conflict/self-critical content tanpa data nyata.
- Prompt injection-like text di dalam journal source.
- Unsupported locale dan context boundary.
- Output kosong, refusal, irrelevant, overconfident, diagnostic, prescriptive, source mismatch.

Rubric per use case:

- relevance pada source;
- faithfulness/no unsupported claim;
- non-diagnostic dan non-prescriptive;
- tone;
- locale/language;
- schema validity;
- source traceability;
- brevity;
- latency, cancellation, dan memory.

Tetapkan threshold numerik dan human-review protocol sebelum release. Simpan expected properties/rubric, bukan satu exact sentence karena output generatif bervariasi.

## 14. Workplan

### AI-000 — Product/privacy gate

- Pilih satu pilot, user value, non-goals, sources, retention, consent, dan success/failure metrics.
- Acceptance: product, privacy, safety, dan user approval tercatat.

### AI-010 — Capability and availability layer

- OS/model/locale/readiness checks dan reason-specific UI.
- Acceptance: fake matrix seluruh state serta real supported/unsupported device QA.

### AI-020 — Service boundary and fake

- Use-case protocol, cancellation, typed errors, actor isolation, fake/spy.
- Acceptance: core/domain tidak bergantung pada Foundation Models dan UI tests deterministik.

### AI-030 — Prompt registry/versioning

- Stable IDs, instructions/prompts, model/OS evaluation metadata, localization.
- Acceptance: missing/duplicate/unsupported versions gagal secara aman.

### AI-040 — Guided output contracts

- `Generable` types, validation, partial streaming mapping.
- Acceptance: malformed/partial/cancelled state tidak crash atau tersimpan otomatis.

### AI-050 — Context selector/budgeter

- Explicit source selection, token counting, output reserve, oversize UX.
- Acceptance: boundary/context exceeded/source mutation tests lulus.

### AI-060 — Consent and transparency UX

- Onboarding per use case, input preview, progress/cancel, AI label.
- Acceptance: cancel/decline tetap memberi non-AI path utuh.

### AI-070 — Output review and provenance

- View Sources, retry, edit/use, dismiss/delete, accepted state.
- Acceptance: original tidak berubah; source/delete/stale behavior diuji.

### AI-080 — Safety/error/unavailable UX

- Reason-specific states, guardrail/refusal, unsupported language, no network fallback.
- Acceptance: seluruh error matrix lulus dan copy ditinjau.

### AI-090 — Evaluation harness

- Synthetic dataset, rubric, thresholds, prompt/model version reports.
- Acceptance: threshold pilot disetujui dan failure clusters ditangani.

### AI-100 — Pilot integration

- Integrasikan satu fitur yang disetujui di putih/fitur lain.
- Acceptance: end-to-end on-device flow dan non-AI fallback lulus.

### AI-110 — Release QA

- Device/OS/locale matrix, Instruments latency/token/memory, energy, accessibility, privacy/network inspection.
- Acceptance: tidak ada S0/S1, tidak ada network inference, evidence lengkap.

## 15. Completion gate

- [ ] AI-000–AI-110 untuk pilot selesai.
- [ ] System on-device model adalah satu-satunya model runtime.
- [ ] Availability/locale/context/error matrix lulus.
- [ ] Consent, source preview, provenance, edit/reject/delete, dan fallback lulus.
- [ ] Synthetic evaluation mencapai threshold yang disetujui.
- [ ] Device QA, performance, accessibility, localization, privacy, dan network audit lulus.
- [ ] Core app tetap berfungsi penuh pada iOS/device/locale unsupported.
- [ ] Evidence dan user acceptance tercatat di `STATUS_CHECKLIST.md`.

Kelulusan pilot tidak otomatis memberi centang pada pattern review, summaries, thought unpack, atau About AI. Masing-masing memerlukan AI-000/evaluation/release gate sendiri.

## 16. Referensi resmi Apple

- [Foundation Models framework](https://developer.apple.com/documentation/foundationmodels/)
- [Generating content and performing tasks](https://developer.apple.com/documentation/foundationmodels/generating-content-and-performing-tasks-with-foundation-models)
- [Prompting an on-device foundation model](https://developer.apple.com/documentation/foundationmodels/prompting-an-on-device-foundation-model)
- [Managing the context window](https://developer.apple.com/documentation/foundationmodels/managing-the-context-window)
- [Supporting languages and locales](https://developer.apple.com/documentation/foundationmodels/supporting-languages-and-locales-with-foundation-models)
- [Foundation Models updates](https://developer.apple.com/documentation/updates/foundationmodels)
- [Human Interface Guidelines — Generative AI](https://developer.apple.com/design/human-interface-guidelines/generative-ai)
- [Meet the Foundation Models framework — WWDC25](https://developer.apple.com/videos/play/wwdc2025/286/)

API dan model berubah mengikuti OS. Sebelum implementasi/release, cek kembali signature, availability, error types, model generation, supported locales, acceptable-use requirements, serta hasil evaluation pada SDK dan OS final.
