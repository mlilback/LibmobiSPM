# LibmobiSPM

Swift Package Manager wrapper for [libmobi](https://github.com/bfabiszewski/libmobi) v0.9 — a C library for reading and writing Mobipocket and Amazon KF8 (AZW3) ebooks.

Targets macOS and iOS/iPadOS. No external dependencies — uses libmobi's bundled miniz and internal xmlwriter.

## Usage

Add to your `Package.swift`:

```swift
.package(url: "https://github.com/mlilback/LibmobiSPM", from: "0.9.0"),
```

Then import in Swift:

```swift
import CLibmobi

guard let mobi = mobi_init() else { /* handle error */ }
defer { mobi_free(mobi) }

guard let file = fopen(url.fileSystemRepresentation, "rb") else { /* handle error */ }
defer { fclose(file) }

guard mobi_load_file(mobi, file) == MOBI_SUCCESS else { /* handle error */ }

guard let rawml = mobi_init_rawml(mobi) else { /* handle error */ }
defer { mobi_free_rawml(rawml) }

guard mobi_parse_rawml(rawml, mobi) == MOBI_SUCCESS else { /* handle error */ }
// rawml->markup contains HTML parts; rawml->resources contains images/CSS/fonts
```

## Supported formats

- MOBI (KF7)
- AZW3 (KF8)
- PalmDOC

DRM-encrypted files are not supported. `mobi_load_file` returns `MOBI_FILE_ENCRYPTED` for those.

## Build configuration

- Encryption support enabled (`USE_ENCRYPTION`)
- Internal xmlwriter (no libxml2 dependency)
- Bundled miniz (no system zlib dependency)
- Warnings suppressed (`-w`) — these are upstream libmobi warnings, not package warnings

## License

The Swift package wrapper (Package.swift, module.modulemap) is MIT licensed.

The vendored libmobi sources are LGPL v3+. See [LICENSE](LICENSE) for details.
