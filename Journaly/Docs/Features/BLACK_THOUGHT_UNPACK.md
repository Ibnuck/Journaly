# Hitam — Thought Unpack Guide

> **Prasyarat wajib:** baca `Journaly/Docs/AGENTS.md`, konteks/arsitektur, `FEATURE_ROADMAP.md`, guide kuning/putih, dan `STATUS_CHECKLIST.md`. Enhancement AI juga wajib membaca `FOUNDATION_MODELS_GUIDE.md`.

Status awal: `NOT STARTED`. Nama/pemetaan hitam masih perlu validasi karena “thought record” lebih dekat ke memahami pikiran daripada ideation umum.

## 1. Outcome

Membantu pengguna mengurai satu situasi atau pikiran menjadi bagian yang dapat dilihat kembali—apa yang terjadi, apa yang terpikir/terasa, bukti atau perspektif alternatif yang pengguna pilih, dan langkah berikut—tanpa mendiagnosis atau menyatakan pikiran pengguna benar/salah.

## 2. Scope

### Manual-first

- Blank thought unpack dan template structured thought record.
- Sections opsional: situation, immediate thought, emotion/mood, supporting observations, alternative observations, balanced perspective, next step.
- Pengguna dapat melewati, mengganti urutan, atau beralih ke free text sesuai keputusan UX.
- Draft/recovery/edit/archive/delete dan optional link ke entry.
- Semua isi ditulis serta dikontrol pengguna.

### Enhancement AI opsional

- Menyarankan pemisahan kalimat menjadi kandidat section atau mengajukan pertanyaan klarifikasi.
- Tidak menilai “distorsi”, diagnosis, intent, risiko, atau kebenaran.
- Output berupa suggestion yang harus dikonfirmasi; teks asli tidak diubah otomatis.

### Non-goals

- Clinical CBT tool, medical record, crisis assessment, truth detector, argument winner, autonomous advice, atau ideation mind-map penuh.

## 3. UX contract

- Gunakan bahasa deskriptif seperti “Apa yang kamu perhatikan?” bukan “Apa yang salah?”
- Emotion optional dan dapat memakai kata sendiri.
- Supporting/alternative observations tidak dipaksa seimbang secara numerik.
- Pengguna dapat menyimpan partial record.
- Summary view mempertahankan kata pengguna dan membedakan suggestion AI bila ada.

## 4. Model konseptual

`ThoughtRecord`:

- stable ID, template ID/version, optional title;
- created/updated timestamps dan draft/completed/archived state;
- ordered `ThoughtSectionResponse`;
- optional mood identifiers dan linked entry IDs.

`ThoughtSectionResponse`: stable section ID/version, user text, order, updated timestamp.

AI suggestion, bila kelak ada, disimpan terpisah dengan provenance, source selection, prompt/model version metadata minimum, accepted/rejected state, dan delete control.

## 5. Workplan

### BK-000 — Naming/research validation

- Validasi kebutuhan, terminology, distinction dari guided reflection, dan clinical-risk boundary.
- Acceptance: nama, target users, scope, serta prototype disetujui.

### BK-010 — Template/content design

- Tentukan sections, helper copy, optionality, dan safety review.
- Acceptance: semua section dapat dipahami tanpa penjelasan klinis.

### BK-020 — Domain contracts

- ThoughtRecord, sections, state, template provenance, validation.
- Acceptance: partial/full/reorder/template-version/state tests lulus.

### BK-030 — Persistence/migration

- Repository, schema version, optional relationships, delete/archive.
- Acceptance: CRUD, migration dari kuning, relaunch, dan rollback lulus.

### BK-040 — Manual structured editor

- Section navigation, free-text escape hatch, draft, save/discard.
- Acceptance: back/forward/relaunch tidak kehilangan text atau focus.

### BK-050 — Detail/edit/summary

- Tampilkan kata pengguna tanpa interpretasi; edit/archive/delete.
- Acceptance: summary tidak mengubah order/content dan accessible.

### BK-060 — Optional journal linking

- Link/unlink sumber secara eksplisit.
- Acceptance: relasi dan delete semantics konsisten.

### BK-070 — AI extension boundary

- Protocol dan suggestion model terpisah; implementasi model hanya di milestone AI.
- Acceptance: manual feature build/test tanpa Foundation Models.

### BK-080 — Safety/accessibility/privacy

- Copy, localization, VoiceOver, Dynamic Type, keyboard, log/network, sensitive state.
- Acceptance: seluruh audit lulus tanpa blocker.

### BK-090 — Release gate

- Automated/manual evidence, known issues, user acceptance.

## 6. Test matrix

- Blank/partial/full, duplicate/reordered sections, template version missing.
- Very long input, list/newline, emoji, mixed language, dictation.
- Draft relaunch, save error, edit/archive/delete, linked entry deletion.
- VoiceOver section position/headings, Dynamic Type, keyboard focus.
- Copy/safety review dengan skenario pengguna menolak alternative perspective.
- AI suggestion absent/unavailable/rejected/accepted tidak mengubah original.

## 7. Privacy and safety

- Jangan menamai pola pikir sebagai diagnosis atau “distorsi” tanpa keputusan produk/clinical review yang sangat terpisah.
- Jangan menilai apakah pengguna berbohong, berbahaya, rasional, atau tidak.
- Jangan memunculkan record lama otomatis.
- Saran AI bukan fakta; tampilkan sumber dan kontrol reject/delete.

## 8. Keputusan terbuka

- Nama/fokus hitam: Thought Unpack, Thought Record, atau Ideation.
- Sections minimum serta kemampuan reorder/hide.
- Mood integration.
- Link ke standard journal atau subtype entry.
- Use case AI yang cukup aman dan bernilai.

## 9. Completion gate

- [ ] BK-000–BK-090 manual-first selesai.
- [ ] Naming/scope telah divalidasi dan tidak clinical.
- [ ] Partial/draft/template/migration/edit/delete flows lulus.
- [ ] Manual mode tidak bergantung pada AI.
- [ ] Safety/privacy/accessibility/localization lulus tanpa S0/S1.
- [ ] Evidence dan user acceptance tercatat.
