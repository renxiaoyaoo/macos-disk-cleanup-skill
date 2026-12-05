---
name: macos-disk-cleanup-skill
description: Diagnose low disk space on macOS, identify safe cleanup candidates, and reclaim disk space with scoped verification. Use for storage pressure, junk cleanup, oversized caches, developer artifacts, or generated media.
---

# macOS disk cleanup

Measure free space before changes. On current macOS, `df -h /System/Volumes/Data` is a useful baseline for the startup data volume. Use the equivalent target mount for an external disk. Start with targeted `du -x -h -d 1 <directory>` scans and drill into the largest results. Report inaccessible paths and incomplete scans. APFS snapshots, shared blocks, purgeable data, and Trash can make measured directory sizes differ from actual space recovered.

## Decide what can be reclaimed

- Identify the owner, purpose, exact paths, active consumers, and how each item can be restored or regenerated. “Cache”, “backup”, and “render” are directory names, not proof of expendability. Downloads, source and Git history, project libraries, VM disks, named container volumes, cloud sync folders, credentials, and backups may hold durable data. A large file only becomes a candidate after its contents and dependencies are understood.
- For developer artifacts, use the owning tool's preview or enumeration when available. Separate build output and unused downloads from simulators, images, databases, and installed toolchains the user still relies on. Prefer targeted cleanup over a system-wide prune.
- For Final Cut Pro and similar editors, inspect the project through the owning app when possible. **Before deleting generated media, verify the originals are online and usable, or verify an independent recoverable copy.** Check external volumes and media references. A symlink, a project database, or a backup filename alone does not establish recoverability. If originals are missing, offline, or unverified, retain renders, optimized media, and proxies until the user has resolved the dependency. With sources confirmed, use the app's scoped generated-files command and select only the authorized category. See Apple's [render-file instructions](https://support.apple.com/en-nz/guide/final-cut-pro/ver68a8c250/mac/26.6) and [optimized/proxy-media instructions](https://support.apple.com/en-tm/guide/final-cut-pro/verb8e5f6fd/mac).

## Reclaim and verify

Present the exact targets, estimated savings, and recovery implications before deletion when the user has not already approved that scope. Prefer the owning app or package manager and recoverable removal when practical. Moving files to Trash does not immediately reclaim their space. Treat emptying Trash, deleting snapshots, and removing recovery copies as distinct destructive actions requiring clear authorization.

Immediately before a filesystem operation validate the target count, type, resolved path, ownership, and any symlinks. Keep operations narrow and bounded. Do not follow links out of scope or use broad recursive deletion against home folders, volumes, whole Libraries, or package bundles. Stop on unexpected targets, active use, or an unclear recovery path. Do not interpret a permissions error as authorization to bypass protections.

Measure the same volume again. Report actual space recovered, what was removed, what can be regenerated, and any unresolved dependency or verification gap. Check affected application or developer functions when possible and stop when the user's space goal is met.
