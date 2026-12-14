# System Data and macOS categories

The Storage settings categories ("macOS", "System Data", "Documents",
"Developer", and so on) are Apple's own accounting. They overlap with
directory measurements and use different rules, so do not force them to sum
to a `du` total. Reconcile against `df -h /System/Volumes/Data` and
`diskutil apfs list`, then explain each large bucket by its real path.

## The "macOS" category

It is mostly APFS volumes, not deletable files: System, Preboot, Recovery,
VM (swap), and Update. Measure them with `diskutil apfs list` (Capacity
Consumed per volume). Preboot can look large; it is system-managed and must
not be pruned by hand. Check local snapshots separately with
`diskutil apfs listSnapshots /System/Volumes/Data` and
`tmutil listlocalsnapshots /`; deleting snapshots is a distinct destructive
action needing clear authorization. Report purgeable space from
`diskutil info /System/Volumes/Data` instead of treating it as recovered.

## "System Data" buckets to check

Use targeted `du -x -k -d 1 <directory>` scans. The `-x` flag matters:
mounted simulator runtime volumes live inside the directory tree and are
otherwise double-counted.

- `/System/Library/AssetsV2` — downloaded system assets: simulator
  runtimes, Siri/language models, fonts, software-update assets. System
  managed; do not delete by hand. Remove simulator runtimes through Xcode
  settings or `xcrun simctl runtime delete`, and let update assets clear
  after the update completes and the Mac restarts.
- Simulator data — `/Library/Developer/CoreSimulator` (including the dyld
  cache, which regenerates) and `~/Library/Developer/CoreSimulator/Devices`.
  Prefer `xcrun simctl delete unavailable` and removing runtimes the user no
  longer develops for.
- Duplicate developer SDKs — for example a Homebrew
  `share/android-commandlinetools` next to `~/Library/Android/sdk`, each
  with per-API `system-images`. Before removing a copy, verify the active
  SDK root (`ANDROID_SDK_ROOT`/`ANDROID_HOME`), which SDK running emulators
  were launched from, and which system images existing AVDs reference.
  Images for API levels with no remaining AVD are candidates; the copy an
  active emulator uses is not.
- `~/Library/Containers` — often VM disks (UTM, Docker, and similar). A VM
  disk is user data, not cache; remove only through the owning app or with
  explicit authorization.
- `~/Library/Application Support` — browser profiles can hold gigabytes
  beyond cache, including on-device AI models (for example Chrome's
  `OptGuideOnDeviceModel`, which may download again if the feature stays
  enabled). Separate profile data from cache before proposing removal.
- Toolchain data under `~/Library`, such as `Arduino15` (the `staging`
  download cache is reclaimable; `packages` are installed toolchains) and
  Android SDK `system-images`/`ndk` directories.
- `/Library/Application Support` and `/Library/Developer` — shared app data
  and command-line tools. Attribute each large item to its owning app
  before proposing removal; licensing and shared components may belong to
  an app the user is keeping.
- `/private/var` — `folders` holds per-user temporary data and `db` holds
  system databases. A restart clears much of the temporary data; do not
  delete these by hand.
- Logs in `~/Library/Logs` and `/private/var/log`, Trash (`~/.Trash`), and
  other user accounts under `/Users`.

## Messages and other app libraries

Measure `~/Library/Messages` and its `Attachments` subdirectory before
proposing anything; it is often smaller than expected. Clean through the
Messages app or Storage settings (large attachments, conversation
retention), not by deleting files under `Attachments`, which breaks the
message database's references. The same rule applies to Mail and Photos
libraries: use the owning app's controls and verify cloud state before
treating local copies as expendable.
