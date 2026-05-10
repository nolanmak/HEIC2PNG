# HEIC2PNG

Convert HEIC files to PNG on macOS, deleting the originals after a successful conversion. Uses the built-in `sips` command — no dependencies.

## Usage

```sh
./heic2png.sh                       # converts HEIC files in ~/Downloads
./heic2png.sh ~/Pictures/some-dir   # converts HEIC files in a different folder
```

## Behavior

- Scans the target directory (top-level only) for `.heic` / `.HEIC` files.
- Converts each to a same-name `.png` with `sips`.
- Deletes the original `.heic` only after the PNG is written and non-empty.
- Skips conversion if a same-name `.png` already exists.
- Prints a summary: converted / skipped / failed.

## Install

```sh
git clone https://github.com/nolanmak/HEIC2PNG.git
cd HEIC2PNG
chmod +x heic2png.sh
```

Optional — put it on your PATH:

```sh
ln -s "$PWD/heic2png.sh" /usr/local/bin/heic2png
```

## Requirements

macOS (uses `sips`, which ships with the OS).
