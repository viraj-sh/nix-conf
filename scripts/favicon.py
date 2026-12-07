#!/usr/bin/env nix-shell
#!nix-shell -i python3 -p python3Packages.pillow
"""favicon - bundle exported PNG icons in a directory into a multi-size .ico file.

Usage:
    favicon.py DIR                          # bundle icon_*.png in DIR -> DIR/favicon.ico
    favicon.py DIR -o app.ico               # custom output filename/path
    favicon.py DIR --prefix logo_           # match logo_16.png, logo_32.png, etc.
    favicon.py DIR --from-png master.png    # resize a single master PNG into all sizes
    favicon.py DIR --debug                  # verbose logs on stderr
"""

import argparse
import sys
from pathlib import Path
from PIL import Image

DEFAULT_SIZES = [16, 24, 32, 48, 64, 128, 256]
REQUIRED_SIZES = [16, 24, 32, 48, 256]


def log_debug(msg: str, debug: bool) -> None:
    if debug:
        print(f"[DEBUG] {msg}", file=sys.stderr)


def collect_from_dir(directory: Path, prefix: str, debug: bool) -> list[Image.Image]:
    images: list[Image.Image] = []
    missing_required: list[int] = []

    for size in DEFAULT_SIZES:
        candidate = directory / f"{prefix}{size}.png"
        if candidate.is_file():
            log_debug(f"Found {candidate}", debug)
            img = Image.open(candidate).convert("RGBA")
            if img.size != (size, size):
                log_debug(
                    f"Resizing {candidate.name} from {img.size} to {(size, size)}",
                    debug,
                )
                img = img.resize((size, size), Image.Resampling.LANCZOS)
            images.append(img)
        elif size in REQUIRED_SIZES:
            missing_required.append(size)

    if missing_required:
        missing_str = ", ".join(f"{prefix}{s}.png" for s in missing_required)
        print(f"Error: Missing required icon files in {directory}: {missing_str}", file=sys.stderr)
        sys.exit(1)

    return images


def generate_from_master(master_path: Path, debug: bool) -> list[Image.Image]:
    if not master_path.is_file():
        print(f"Error: Master image not found: {master_path}", file=sys.stderr)
        sys.exit(1)

    log_debug(f"Opening master image {master_path}", debug)
    base = Image.open(master_path).convert("RGBA")
    images: list[Image.Image] = []

    for size in DEFAULT_SIZES:
        log_debug(f"Generating {size}x{size} layer", debug)
        images.append(base.resize((size, size), Image.Resampling.LANCZOS))

    return images


def main() -> None:
    parser = argparse.ArgumentParser(
        prog="favicon.py",
        description="Bundle PNG icons into a multi-size .ico file.",
    )
    parser.add_argument(
        "dir",
        type=Path,
        help="Target directory containing icon PNGs (or output directory)",
    )
    parser.add_argument(
        "-o",
        "--output",
        type=Path,
        default=None,
        help="Output .ico path (default: DIR/favicon.ico)",
    )
    parser.add_argument(
        "--prefix",
        default="icon_",
        help="Filename prefix for PNGs in DIR (default: icon_)",
    )
    parser.add_argument(
        "--from-png",
        type=Path,
        default=None,
        help="Generate all sizes from a single master PNG instead of individual files",
    )
    parser.add_argument(
        "--debug",
        action="store_true",
        help="Print verbose logs to stderr",
    )

    args = parser.parse_args()
    target_dir: Path = args.dir.resolve()

    if not target_dir.is_dir():
        print(f"Error: Directory not found: {target_dir}", file=sys.stderr)
        sys.exit(1)

    output_path: Path = (
        args.output.resolve() if args.output else target_dir / "favicon.ico"
    )

    if args.from_png:
        master = args.from_png if args.from_png.is_absolute() else (target_dir / args.from_png)
        images = generate_from_master(master.resolve(), args.debug)
    else:
        images = collect_from_dir(target_dir, args.prefix, args.debug)

    sizes = [(img.width, img.height) for img in images]
    log_debug(f"Saving {len(images)} layers {sizes} -> {output_path}", args.debug)

    images[0].save(
        output_path,
        format="ICO",
        append_images=images[1:],
        sizes=sizes,
    )

    size_labels = ", ".join(f"{w}x{h}" for w, h in sizes)
    print(f"Created {output_path} ({size_labels})")


if __name__ == "__main__":
    main()
