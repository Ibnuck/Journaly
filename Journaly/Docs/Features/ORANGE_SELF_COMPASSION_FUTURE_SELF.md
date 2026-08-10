# Oranye — Self-Compassion and Future Self Guide

> **Prasyarat wajib:** baca `Journaly/Docs/AGENTS.md`, konteks/arsitektur, `FEATURE_ROADMAP.md`, guide kuning/putih, dan `STATUS_CHECKLIST.md`.

Status awal: `NOT STARTED`.

## 1. Outcome

Memberi ruang terstruktur untuk menulis kepada diri sendiri dengan nada yang lebih ramah atau membayangkan perspektif diri di masa depan, tanpa memaksa optimisme dan tanpa klaim terapeutik.

## 2. Modes

### Self-Compassion Writing

- Acknowledge: apa yang sedang terasa sulit, dengan kata pengguna.
- Normalize tanpa generalisasi medis: mengakui bahwa kesulitan dapat terjadi.
- Kind response: apa yang ingin pengguna katakan kepada dirinya seperti kepada orang yang dipercaya.
- Next gentle step opsional.

Semua bagian dapat dilewati atau digabung menjadi free text.

### Future-Self Letter

- Pilih horizon atau tanggal buka opsional.
- Tulis surat kepada diri masa depan atau dari perspektif diri masa depan.
- Save sebagai private letter.
- Scheduled reveal hanya jika pengguna mengaktifkan; entry tetap dapat diakses sesuai keputusan UX yang transparan.

## 3. Scope/non-goals

Wajib: template lokal, editor, draft, optional reveal metadata, archive/delete, accessibility, dan sensitive copy.

Non-goals: AI therapist, forced positive reframing, mood diagnosis, automatic reminders, public sharing, prediksi masa depan, atau menyembunyikan data sehingga pengguna kehilangan kontrol.

## 4. Model konseptual

`ReflectiveLetter`:

- ID, kind (selfCompassion/futureSelf), title optional, body/sections;
- created/updated timestamps;
- optional intendedOpenDate dan revealPreference;
- state: draft, completed, archived;
- optional linked source entry IDs hanya dengan pilihan eksplisit.

Invariant:

- Date disimpan secara absolut dengan calendar/timezone policy yang diuji.
- Reveal metadata tidak mengubah ownership atau kemampuan delete.
- Template version dipertahankan untuk entry lama.

## 5. Workplan

### OR-000 — Discovery/safety decisions

- Validasi terminology, flow, reveal behavior, reminder, dan sensitive copy.
- Acceptance: prototype dan policy disetujui.

### OR-010 — Domain/template contracts

- ReflectiveLetter, section, template ID/version, date/reveal state.
- Acceptance: validation/state/date unit tests lulus.

### OR-020 — Persistence/migration

- Repository, schema version, migration fixture, delete/archive semantics.
- Acceptance: CRUD, relaunch, migration, dan failure rollback lulus.

### OR-030 — Mode selection/onboarding

- Jelaskan perbedaan mode secara singkat dan non-klinis.
- Acceptance: skip/back dan free writing tersedia.

### OR-040 — Self-compassion editor

- Optional sections, free text, draft recovery, gentle helper copy.
- Acceptance: tidak ada bagian wajib selain aturan save minimum yang disetujui.

### OR-050 — Future-self editor

- Perspective/horizon/date opsional, preview, save.
- Acceptance: timezone, past date, changed date, dan no-date behavior diuji.

### OR-060 — Reveal/archive experience

- Implementasikan hanya behavior yang diputuskan; notification memerlukan consent terpisah.
- Acceptance: launch/background/timezone change tidak membuka/menyembunyikan data secara salah.

### OR-070 — Integration

- List/filter/detail/edit/delete dan optional link ke journal.
- Acceptance: navigation dan delete relationship konsisten.

### OR-080 — Quality/safety/accessibility

- Content review, Dynamic Type, VoiceOver, localization, privacy/log, lifecycle.
- Acceptance: audit lulus tanpa blocker.

### OR-090 — Release gate

- Automated/manual evidence, known issues, user acceptance.

## 6. Test matrix

- Optional sections empty/partial/full; switching template tanpa silent data loss.
- Draft relaunch, cancel/discard, save failure.
- Date nil/past/future, DST/timezone/calendar change.
- Archive/unarchive/delete, linked entry deleted.
- Long text, emoji, dictation, Dynamic Type, VoiceOver section navigation.
- Copy review untuk pengguna yang tidak ingin positive reframing.

## 7. Privacy and safety

- Jangan otomatis membuka surat sensitif lewat notification preview.
- Notification content, bila kelak ada, harus generik dan configurable.
- Jangan menjanjikan penyembuhan atau memberi instruksi kesehatan.
- Pengguna dapat berhenti, mengubah, mengarsipkan, atau menghapus kapan pun.

## 8. Keputusan terbuka

- Nama final kedua mode.
- Scheduled reveal benar-benar mengunci tampilan atau hanya memberi pengingat.
- Reminder pada v1 oranye.
- Sectioned responses disimpan terstruktur atau dirender menjadi body.
- Relasi dengan entry/mood.

## 9. Completion gate

- [ ] OR-000–OR-090 selesai.
- [ ] Self-compassion dan future-self journeys lulus.
- [ ] Draft/date/timezone/reveal/archive/delete tests lulus.
- [ ] Safety, privacy, accessibility, localization lulus.
- [ ] Tidak ada forced positivity atau S0/S1 issue.
- [ ] Evidence dan user acceptance tercatat.
