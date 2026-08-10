# Putih — Guided Reflection Guide

> **Prasyarat wajib:** baca `Journaly/Docs/AGENTS.md`, konteks/arsitektur, `FEATURE_ROADMAP.md`, guide kuning, dan `STATUS_CHECKLIST.md`. Untuk enhancement AI, baca juga `FOUNDATION_MODELS_GUIDE.md`.

Status awal: `NOT STARTED`.

## 1. Outcome

Membantu pengguna yang ingin menulis tetapi belum tahu harus mulai dari mana melalui prompt yang tenang, relevan, dapat dilewati, dan tidak mengubah Journaly menjadi percakapan terapi.

## 2. Dua lapisan produk

### Putih non-AI — wajib dikirim lebih dahulu

- Curated prompt library lokal.
- Kategori/intent, favorite/recent bila dibutuhkan.
- Guided session satu atau beberapa pertanyaan yang deterministik.
- Pengguna dapat skip, mengganti prompt, atau beralih ke free writing.
- Jawaban tersimpan sebagai entry milik pengguna; prompt/version provenance tersimpan untuk konteks.

### Putih AI — enhancement opsional

- Follow-up question atau pattern review yang diminta pengguna.
- Hanya model on-device dan hanya setelah seluruh AI gate lulus.
- Fitur non-AI tetap utuh jika model unavailable atau bahasa tidak didukung.

## 3. Scope/non-goals

Wajib: prompt selection, guided editor, progress yang tidak menekan, save/recovery, prompt versioning, accessibility, dan safety copy.

Non-goals: diagnosis, terapi, crisis counselor, prompt otomatis dari seluruh arsip, autonomous background analysis, cloud inference, atau klaim memahami perasaan pengguna.

## 4. Model konseptual

`PromptDefinition`:

- stable ID dan semantic version;
- category/intent stable ID;
- localized title/body/helper copy;
- response format: freeText, shortText, list, atau multiQuestion;
- optional safety note;
- active/deprecated metadata.

`GuidedSession`:

- ID, prompt ID/version, started/updated/completed timestamps;
- ordered responses atau draft;
- optional resulting JournalEntry ID;
- tidak menyimpan user-facing prompt sebagai satu-satunya identity.

Jika prompt diperbarui, entry lama tetap dapat menunjukkan versi yang digunakan tanpa mengubah jawaban.

## 5. UX contract

- Prompt adalah tawaran, bukan kewajiban.
- “Lewati”, “Ganti pertanyaan”, dan “Tulis bebas” mudah ditemukan.
- Multi-question menampilkan posisi, menyimpan draft, dan membolehkan kembali.
- Tidak ada progress streak atau pesan yang menyalahkan skip.
- Pattern review tidak muncul otomatis pada launch dan tidak membaca entry tanpa consent granular.

## 6. Workplan

### WH-000 — Discovery/content policy

- Tentukan kategori, jumlah prompt awal, tone, author/review process, dan sensitive-topic policy.
- Acceptance: prompt inventory ditinjau produk/safety dan keputusan UX disetujui.

### WH-010 — Prompt domain/registry

- Definisikan stable ID, version, localization, deprecation, dan validation.
- Acceptance: duplicate ID, missing localization, invalid flow, dan legacy version diuji.

### WH-020 — Prompt library storage

- Bundled/local source tanpa network; repository/cache hanya bila diperlukan.
- Acceptance: load failure memiliki fallback dan tidak merusak core journal.

### WH-030 — Browse/select prompt

- Category, prompt detail/preview, random-next hanya jika tidak terasa memaksa.
- Acceptance: filter dan navigation dapat diakses serta localized.

### WH-040 — Guided editor/session

- Jawab, next/back/skip, draft recovery, save as journal entry.
- Acceptance: terminate/relaunch dan save failure tidak kehilangan jawaban tanpa penjelasan.

### WH-050 — Prompt provenance/history

- Simpan prompt ID/version dan relasi entry; tampilkan prompt lama dengan aman.
- Acceptance: update/deprecate/delete prompt tidak mengubah entry lama.

### WH-060 — Safety and copy review

- Audit diagnosis, leading language, crisis implication, guilt, dan sensitive prompts.
- Acceptance: copy review selesai dan exit/free-writing path selalu tersedia.

### WH-070 — AI extension boundary

- Definisikan protocol/capability UI saja; jangan memanggil model sampai AI milestone aktif.
- Acceptance: build non-AI tidak mengimpor AI ke domain/core dan unavailable state jelas.

### WH-080 — Quality/accessibility/privacy

- Unit, integration, UI, localization, Dynamic Type, VoiceOver, draft/lifecycle, dan log audit.
- Acceptance: semua blocker diperbaiki.

### WH-090 — Release gate

- Content sign-off, test evidence, known issues, user acceptance.
- Acceptance: completion gate non-AI tercatat.

## 7. Test matrix

- Registry validation, localization fallback, deprecated/unknown prompt.
- Single/multi-question next/back/skip/resume/finish.
- Draft relaunch, partial response, save error, delete resulting entry.
- Long prompt/answer, emoji, RTL/pseudo-localization, Dynamic Type.
- VoiceOver focus ketika pertanyaan berubah.
- AI capability hidden/disabled tanpa menghambat prompt statis.

## 8. Privacy and safety

- Prompt category tidak boleh dipakai untuk menyimpulkan kondisi pengguna.
- Jawaban diperlakukan sebagai journal content sensitif.
- Tidak ada background analysis atau analytics payload.
- Untuk konten berat, beri jalan keluar netral; jangan berpura-pura memberi bantuan klinis.

## 9. Keputusan terbuka

- Kategori dan jumlah prompt v1.
- Prompt single-question vs guided sequence.
- Random prompt/favorite/recent.
- Bagaimana prompt provenance ditampilkan.
- Use case AI pilot pertama dan apakah pattern review masuk versi putih awal.

## 10. Completion gate

- [ ] WH-000–WH-090 non-AI selesai.
- [ ] Prompt content, versioning, draft, dan migration lulus.
- [ ] Skip/change/free-write selalu tersedia.
- [ ] Accessibility/localization/privacy/safety audit lulus.
- [ ] AI tetap terpisah dan tidak diperlukan untuk fungsi putih.
- [ ] Evidence dan user acceptance tercatat.

