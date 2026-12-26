<img src="./assets/panko.png" alt="Panko, a smiling slice of bread" width="128">

# Panko Notes

A small floating notes window for macOS, written in Objective-C with AppKit.

> [!WARNING]
> Panko is in early development and doesn't save anything yet. Your text is gone when you quit.

## What works

- One dark window that stays above your other windows
- A title and a text area to write in
- `Cmd+N` brings the window back after you close it

The command and browse buttons in the title bar don't do anything yet.

## Requirements

- macOS 26.6 or later
- Xcode (tested with 27.2)

## Build

```bash
git clone https://git.d3ller.moe/d3ller/panko-notes.git
cd panko-notes
xcodebuild -project panko/panko.xcodeproj -scheme Panko -configuration Release -derivedDataPath build CODE_SIGN_IDENTITY=- build
open build/Build/Products/Release/Panko.app
```

`CODE_SIGN_IDENTITY=-` signs the app for your Mac only, so you don't need an Apple developer account.

To work on it, open `panko/panko.xcodeproj` in Xcode, pick your own team in Signing & Capabilities, then press Run. The debug build is called `Panko Dev`.

## License

[GPL-3.0-or-later](./LICENSE)
