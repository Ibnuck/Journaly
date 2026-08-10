---
name: journaly-sketch-review
description: Receive, catalog, and later audit Journaly Sketch screenshots. Use whenever the user sends Sketch screenshots or asks about Journaly UI specifications, naming, spacing, hierarchy, contrast, native iOS elements, or design handoff.
---

# Journaly Sketch Review

## Hard gate

The exact phrase `DESAIN MVP 1 SUDAH SELESAI SEMUA` is the only batch-completion trigger.

Before the trigger:

- acknowledge and catalog each screenshot;
- do not critique or correct the design yet;
- do not update canonical design Markdown;
- do not infer that missing screens are finished;
- do not start coding.

After the trigger:

- perform one consolidated audit across the full submitted batch;
- return the complete correction list in chat so the user can update Sketch manually;
- write the corrected canonical specifications to the design Markdown;
- transition toward coding only when the user directs it.

## Element classification

Classify every relevant element as one of these:

1. **System-owned iPhone chrome** — status bar, Dynamic Island, and home indicator. Treat these as references and never recreate them as custom app UI.
2. **Apple-native or UI-kit-derived** — native or lightly adapted Apple iOS 26 components. Record the native source and any Journaly-specific modification.
3. **Journaly custom** — branding, illustrations, cards, typography choices, colors, and custom layout rules.

## Consolidated audit

Check:

- journaling-specific information priority and visual hierarchy;
- contrast and semantic color roles;
- typography, spacing, padding, alignment, and stack structure;
- resizing behavior, localization, and Dynamic Type implications;
- accessibility, touch targets, scroll behavior, and content clipping;
- reusable components, variants, and consistent layer naming.

Normalize duplicate or automatic Sketch names into semantic names. Record reusable components once and document only meaningful differences in their variants. Prefer responsive layout rules over raw absolute coordinates when the later SwiftUI implementation should adapt to different content or device sizes.

## Efficiency

- Process each new screenshot once and maintain a compact batch catalog.
- Do not reread unchanged files or screenshots without a specific reason.
- Delay the detailed audit and long explanation until the hard gate is received.
- Preserve the user as the code author; when coding begins, teach one micro-step at a time with only small syntax examples.
