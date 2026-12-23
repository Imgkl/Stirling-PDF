# Changelog

Personal fork of [Stirling-Tools/Stirling-PDF](https://github.com/Stirling-Tools/Stirling-PDF).
Versions are calendar-based (`vYYYY.MM.N`) so they never collide with
upstream's tags. Each release lists the upstream version it is built on
separately from the fork's own changes.

Images: `ghcr.io/imgkl/stirling-pdf:<version>` (arm64, private, built from each
tag by a separate private repository).

## v2026.12.0 — 2026-12-23

### Upstream
- Stirling PDF **v3.6.2**.

### Fork
- Added: passwords can be removed from PDFs that are also digitally signed,
  through "Remove Password" and "Create an unprotected copy". Upstream makes
  these files view-only and its server answers `403`, even with the owner
  password. The dialog warns that the unlocked copy no longer passes signature
  validation.
- Unchanged: the permissions password is still required where one is set, the
  `blockSignedPdfEdits` setting still applies, and "Change Permissions" stays
  off for signed files.
- CI tests the unlock on a signed, encrypted PDF before publishing an image.
