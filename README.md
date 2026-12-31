# About this fork

This unofficial fork adds two `ContentProvider` endpoints to [AnkiDroid](https://github.com/ankidroid/Anki-Android):

- **Read-only media access** (`/media/files/<filename>`) lets external apps open local card images and audio by filename. It requires both the existing card database permission and the separate `READ_COLLECTION_MEDIA` permission.
- **Native undo** (`/undo`, via `ContentResolver.update`) undoes the latest operation in the collection's shared undo stack, regardless of its type or which app performed it.

**This fork does not accept third-party changes.** Please submit pull requests to the [official AnkiDroid repository](https://github.com/ankidroid/Anki-Android/pulls).

<!-- upstream-sync -->
**Last upstream sync:** 2026-12-31 05:34:17 UTC ([`123506485ba`](https://github.com/ankidroid/Anki-Android/commit/123506485baea46992e1a8cdb143fc7dd7942254))
<!-- /upstream-sync -->

<!-- fork-apk -->
The APK download and file checksums will appear here after the first successful build.
<!-- /fork-apk -->

The APK uses this fork's signing key, not the official AnkiDroid key. It cannot update an official install in place. Back up your collection before switching builds.
