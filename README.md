# macOS Rounded Corners

A tiny native Swift utility that rounds the bottom-left and bottom-right corners of a MacBook's built-in display.

## Features

- Adds subtle 16 px rounded corners at the bottom of the built-in display.
- Uses native AppKit and CoreGraphics.
- Leaves external displays untouched.
- Rebuilds the masks when display configuration changes.
- Ignores mouse events, so the overlays do not interfere with interaction.

## Requirements

- macOS
- Swift compiler (included with Xcode Command Line Tools)

## Build and run

Clone the repository, then run:

```sh
swiftc RoundedCorners.swift -o rounded-corners
./rounded-corners
```

Keep the process running while you want the rounded corners enabled. Stop it with `Ctrl+C`.

## Customize

Change the `radius` value in `RoundedCornersController` to adjust the corner size. The default is `16` points.

## License

MIT. See [LICENSE](LICENSE).
