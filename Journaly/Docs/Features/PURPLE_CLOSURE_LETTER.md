# Ungu — Closure Letter Guide

> **Prasyarat wajib:** baca `Journaly/Docs/AGENTS.md`, konteks/arsitektur, `FEATURE_ROADMAP.md`, guide kuning/oranye, dan `STATUS_CHECKLIST.md`.

Status awal: `NOT STARTED`.

## 1. Outcome

Menyediakan ruang privat untuk menulis surat yang tidak harus dikirim, misalnya terkait kehilangan, perpisahan, konflik, atau sesuatu yang belum sempat disampaikan. Produk memfasilitasi ekspresi, bukan menentukan arti atau tindakan pengguna.

## 2. Product boundaries

### Wajib

- Unsent letter berbasis free text dengan template opsional.
- Recipient label opsional dan tidak harus nama orang.
- Draft, complete, archive, reopen/edit, dan delete.
- Safe exit serta neutral sensitive-content introduction.
- Tidak ada share/send action sebagai primary CTA.

### Non-goals

- Mengirim surat, mencari kontak, mendorong rekonsiliasi, reminder untuk menghubungi seseorang.
- Grief diagnosis, therapy flow, crisis counseling, sentiment scoring, atau AI impersonation.
- Scheduled deletion/reveal pada v1 kecuali discovery terpisah.

## 3. UX contract

- Intro singkat menjelaskan surat tetap privat dan tidak dikirim.
- Pengguna dapat memilih blank letter atau prompt lokal yang dapat dilewati.
- CTA utama adalah simpan/selesai, bukan kirim.
- Exit/discard jelas; draft policy konsisten dengan kuning.
- Setelah selesai, tawarkan kembali ke journal/archive—bukan tindakan emosional preskriptif.
- Jangan memakai animasi yang mensimulasikan surat dikirim atau dihancurkan tanpa konfirmasi.

## 4. Model konseptual

`ClosureLetter`:

- stable ID, optional recipientLabel, optional subject, body;
- template ID/version optional;
- state: draft, completed, archived;
- created/updated/completed timestamps;
- optional linked journal entry ID.

Identity penerima tidak dinormalisasi ke Contacts dan tidak dianalisis. Delete/archive semantics serta recovery diputuskan sebelum persistence.

## 5. Workplan

### PU-000 — Discovery/safety policy

- Validasi istilah, audiences, template, intro, after-completion flow, dan high-risk misuse.
- Acceptance: policy dan prototype disetujui.

### PU-010 — Domain contracts

- Model/state/validation/template provenance.
- Acceptance: draft/complete/reopen/archive/delete transitions diuji.

### PU-020 — Persistence/migration

- Repository, schema version, relasi opsional, recovery.
- Acceptance: CRUD, migration dari kuning, relaunch, dan failure rollback lulus.

### PU-030 — Entry point/introduction

- Jelaskan private/unsent dengan copy non-klinis; blank/template choice.
- Acceptance: pengguna dapat skip intro setelah first use tanpa kehilangan konteks privasi.

### PU-040 — Letter editor

- Recipient/subject optional, body, draft, keyboard/dictation, cancel/save.
- Acceptance: tidak ada field emosional wajib dan failure tidak mengklaim sukses.

### PU-050 — Completion/archive

- Mark complete, read, edit/reopen sesuai policy, archive/delete.
- Acceptance: state dan timestamps konsisten; destructive action dikonfirmasi.

### PU-060 — Optional templates

- Prompt lokal, versioned, reviewed, dan skippable.
- Acceptance: template update tidak mengubah surat lama.

### PU-070 — App lock/snapshot integration

- Lindungi list preview, editor, detail, dan task-switcher.
- Acceptance: content tidak terlihat sebelum unlock ketika lock aktif.

### PU-080 — Safety/accessibility/privacy QA

- Copy review, VoiceOver, Dynamic Type, localization, log/network, lifecycle.
- Acceptance: seluruh blocker diperbaiki.

### PU-090 — Release gate

- Automated/manual evidence, known issues, user acceptance.

## 6. Test matrix

- Blank/recipient-only/body-only/long/emoji/dictation.
- Draft relaunch, complete/reopen/archive/unarchive/delete.
- Save/delete failure dan linked-entry deletion.
- Template missing/deprecated/version changed.
- App lock, app switcher, notification absence, VoiceOver focus, Dynamic Type.
- Copy audit memastikan tidak ada “send/contact/forgive/move on” sebagai instruksi.

## 7. Privacy and safety

- Recipient label dan body adalah data sensitif; jangan log atau hubungkan ke Contacts.
- Tidak ada share sheet kecuali fase sharing terpisah disetujui dengan friction yang tepat.
- Jangan membangkitkan suara/pesan seolah berasal dari orang lain.
- Sediakan cara berhenti tanpa pesan bersalah; Journaly tidak mengklaim layanan bantuan.

## 8. Keputusan terbuka

- Nama “Closure Letter” vs “Unsent Letter”.
- Recipient/subject fields.
- Reopen setelah complete.
- Archive terpisah atau bagian filter journal.
- Template awal dan apakah entry dapat dikonversi ke standard journal.

## 9. Completion gate

- [ ] PU-000–PU-090 selesai.
- [ ] Draft/complete/reopen/archive/delete dan migration lulus.
- [ ] Tidak ada send/contact integration atau prescriptive emotional copy.
- [ ] App lock, privacy, safety, accessibility, localization lulus.
- [ ] Tidak ada S0/S1 issue.
- [ ] Evidence dan user acceptance tercatat.
