#!/usr/bin/env sh

usage() {
    echo "Usage: $0 --width=<px> --height=<px> <input> <output.sixel>"
    exit 1
}

WIDTH=""
HEIGHT=""
INPUT=""
OUTPUT=""

for arg in "$@"; do
    case "$arg" in
        --width=*)  WIDTH="${arg#--width=}" ;;
        --height=*) HEIGHT="${arg#--height=}" ;;
        -*)         echo "Unknown option: $arg"; usage ;;
        *)
            if [ -z "$INPUT" ]; then
                INPUT="$arg"
            elif [ -z "$OUTPUT" ]; then
                OUTPUT="$arg"
            fi
            ;;
    esac
done

[ -z "$INPUT" ] || [ -z "$OUTPUT" ] && usage
[ -z "$WIDTH" ] && [ -z "$HEIGHT" ] && usage

SIZE="${WIDTH:-}x${HEIGHT:-}"
[ -z "$WIDTH" ]  && SIZE="x${HEIGHT}"
[ -z "$HEIGHT" ] && SIZE="${WIDTH}x"

convert "$INPUT" -resize "${SIZE}!" "$INPUT.tmp.png" &&
img2sixel "$INPUT.tmp.png" > "$OUTPUT" &&
rm "$INPUT.tmp.png"

echo "Done: $OUTPUT (${SIZE})"
