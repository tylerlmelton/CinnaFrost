#!/usr/bin/env bash
set -euo pipefail

UUID="CinnaFrost@tylerlmelton"
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
DEST_PARENT="${HOME}/.local/share/cinnamon/extensions"
DEST_DIR="${DEST_PARENT}/${UUID}"

MODE="copy"
if [ "${1:-}" = "--symlink" ] || [ "${1:-}" = "--dev" ]; then
    MODE="symlink"
elif [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
    echo "Usage: ./install.sh [--symlink]"
    echo ""
    echo "  (default)    Copy extension files into ${DEST_DIR}"
    echo "  --symlink    Symlink this repository into ${DEST_DIR} for live development"
    exit 0
fi

mkdir -p "${DEST_PARENT}"

# Guard against running install.sh when the repo is already cloned directly into DEST_DIR
if [ -e "${DEST_DIR}" ] && [ "$(cd "${DEST_DIR}" && pwd -P)" = "${SRC_DIR}" ]; then
    echo "Extension is already located at ${DEST_DIR} — nothing to copy."
else
    if [ -L "${DEST_DIR}" ] || [ -e "${DEST_DIR}" ]; then
        rm -rf "${DEST_DIR}"
    fi

    if [ "${MODE}" = "symlink" ]; then
        ln -s "${SRC_DIR}" "${DEST_DIR}"
        echo "Installed symlink: ${DEST_DIR} -> ${SRC_DIR}"
    else
        mkdir -p "${DEST_DIR}"
        for item in metadata.json settings-schema.json icon.png LICENSE README.md 6.0 po; do
            if [ -e "${SRC_DIR}/${item}" ]; then
                cp -a "${SRC_DIR}/${item}" "${DEST_DIR}/"
            fi
        done
        echo "Installed extension files to: ${DEST_DIR}"
    fi
fi

echo ""
echo "Next steps:"
echo "  1. Open System Settings -> Extensions -> Manage"
echo "  2. Enable 'CinnaFrost' (and disable 'Blur Cinnamon' if installed)"
echo "  3. Press Alt+F2, type 'r', and hit Enter to reload Cinnamon on X11 if needed"
