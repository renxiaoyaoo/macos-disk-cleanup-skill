---
name: macos-disk-cleanup-skill
description: Diagnose low disk space on macOS, identify safe cleanup candidates, and reclaim disk space with scoped verification. Use for storage pressure, junk cleanup, oversized caches, developer artifacts, or generated media.
---

# macOS disk cleanup

For a space assessment, use [diagnosis](references/diagnosis.md) to measure
the target volume and identify recoverable items. Keep diagnosis read-only.

For authorized reclamation, use [cleanup](references/cleanup.md). Confirm
the exact targets and recovery plan before deletion. Preserve user data
and stop on uncertain ownership or scope. Verify actual space recovered
on the same volume and report any remaining risks.
