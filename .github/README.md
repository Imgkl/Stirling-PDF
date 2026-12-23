# Stirling PDF

A fork of [Stirling-Tools/Stirling-PDF](https://github.com/Stirling-Tools/Stirling-PDF) that can also unlock password-protected PDFs carrying a digital signature.

Upstream makes these files view-only: every protection button is greyed out, even after you open the file with its password. Many official documents arrive this way, which is a problem when an upload form rejects locked files. Here, "Remove Password" and "Create an unprotected copy" work on them. You still need the password, and the unlocked copy no longer passes signature validation, so keep the original.

Everything else is upstream Stirling PDF: see its [README](../README.md) and [docs](https://docs.stirlingpdf.com).

## Versions

Calendar versions (`vYYYY.MM.N`), so they never clash with upstream's tags. The [changelog](../CHANGELOG.md) lists the upstream version separately from changes made here.

To release:

1. To take a new upstream release, use GitHub's **Sync fork** button.
2. Add a section for the new version to `CHANGELOG.md`.
3. Push a tag with that version.

CI then applies this fork's changes to the newest upstream release in the branch, checks that a signed PDF can be unlocked, and publishes an arm64 image and a GitHub Release. If any step fails, nothing is published.

The image is private because it includes parts of Stirling PDF whose [licence](../LICENSE) does not allow redistribution. For the same reason, upstream's own workflows are disabled here.
