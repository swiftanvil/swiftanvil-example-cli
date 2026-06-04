# WordCounter

> Example CLI tool demonstrating SwiftAnvil conventions.

## What it demonstrates

| Convention | How it's used |
|------------|---------------|
| Swift 6 + StrictConcurrency | Enabled in `Package.swift` and source |
| ArgumentParser | `@main` command with flags and arguments |
| Swift Testing | Modern `#expect` assertions |
| macOS 15+ | Platform policy compliance |

## Usage

```bash
# Build
swift build -c release

# Count everything
wordcounter /path/to/file.txt

# Count only words
wordcounter /path/to/file.txt --words

# Count only lines
wordcounter /path/to/file.txt --lines

# Count only characters
wordcounter /path/to/file.txt --chars
```

## Build & Test

```bash
swift build
swift test
```

## License

MIT — see LICENSE for details.
