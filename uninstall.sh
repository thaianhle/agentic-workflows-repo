#!/bin/bash
# Agentic Workflows Uninstaller

set -e

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

print_success() { echo -e "${GREEN}✓${NC} $1"; }
print_error() { echo -e "${RED}✗${NC} $1"; }
print_warning() { echo -e "${YELLOW}⚠${NC} $1"; }

IDE=""
INSTALL_MODE="global"

while [[ $# -gt 0 ]]; do
    case $1 in
        --ide) IDE="$2"; shift 2 ;;
        --global) INSTALL_MODE="global"; shift ;;
        --local) INSTALL_MODE="local"; shift ;;
        *) print_error "Unknown option: $1"; exit 1 ;;
    esac
done

if [ -z "$IDE" ]; then
    print_error "No IDE specified. Use --ide <name>"
    exit 1
fi

get_install_path() {
    if [ "$INSTALL_MODE" = "global" ]; then
        echo "$HOME/.$1"
    else
        echo "./$1"
    fi
}

uninstall_for_ide() {
    local ide=$1
    local install_path=$(get_install_path "$ide")
    
    if [ ! -d "$install_path" ]; then
        print_warning "$install_path does not exist"
        return
    fi
    
    print_warning "Removing $install_path..."
    rm -rf "$install_path"
    print_success "Uninstalled $ide"
}

if [ "$IDE" = "all" ]; then
    for ide in kiro qoder amazonq claude; do
        uninstall_for_ide "$ide"
    done
else
    uninstall_for_ide "$IDE"
fi

print_success "Done!"
