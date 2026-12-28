# macOS Rounded Corners

A tiny native Swift utility that rounds the bottom-left and bottom-right corners of a MacBook's built-in display.

## Features

- Adds subtle 16 px rounded corners at the bottom of the built-in display.
- Uses native AppKit and CoreGraphics.
- Leaves external displays untouched.
- Rebuilds the masks when display configuration changes.
- Ignores mouse events, so the overlays do not interfere with interaction.

## Install

Open Terminal, paste this command, and press Enter:

```sh
curl -fsSL https://raw.githubusercontent.com/thomasrene/macos-rounded-corners/main/RoundedCorners.swift -o /tmp/RoundedCorners.swift && swiftc /tmp/RoundedCorners.swift -o "$HOME/rounded-corners" && (nohup "$HOME/rounded-corners" >/dev/null 2>&1 &)
```

That's it — the rounded corners will appear immediately and the utility will keep running in the background.

**Requirement:** macOS with the Swift compiler installed. If `swiftc` is missing, install Apple's free Command Line Tools with:

```sh
xcode-select --install
```

## Stop

To stop the utility:

```sh
pkill -x rounded-corners
```

## Customize

To adjust the corner size, change the `radius` value in `RoundedCornersController` (default: `16` points), then run the install command again.

## License

MIT. See [LICENSE](LICENSE).
