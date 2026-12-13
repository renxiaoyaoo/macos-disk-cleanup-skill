# Reclaim and verify

Present the exact targets, estimated savings, and recovery implications before deletion when the user has not already approved that scope. Prefer the owning app or package manager and recoverable removal when practical. Moving files to Trash does not immediately reclaim their space. Treat emptying Trash, deleting snapshots, and removing recovery copies as distinct destructive actions requiring clear authorization.

Immediately before a filesystem operation validate the target count, type, resolved path, ownership, and any symlinks. Keep operations narrow and bounded. Do not follow links out of scope or use broad recursive deletion against home folders, volumes, whole Libraries, or package bundles. Stop on unexpected targets, active use, or an unclear recovery path. Do not interpret a permissions error as authorization to bypass protections.

Measure the same volume again. Report actual space recovered, what was removed, what can be regenerated, and any unresolved dependency or verification gap. Check affected application or developer functions when possible and stop when the user's space goal is met.
