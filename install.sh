#!/bin/bash
# Agentic Workflows Installer
# Installs skills, steering, and MCP servers for AI IDE agents

set -e

VERSION="1.0.0"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Print functions
print_header() {
    echo -e "${BLUE}========================================${NC}"
    echo -e "${BLUE}  Agentic Workflows Installer v${VERSION}${NC}"
    echo -e "${BLUE}========================================${NC}"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_info() {
    echo -e "${BLUE}ℹ${NC} $1"
}

# Help message
show_help() {
    cat << EOF
Usage: ./install.sh [OPTIONS]

Install agentic workflows for AI IDE agents.

OPTIONS:
    --ide <name>        Install for specific IDE (kiro, qoder, amazonq, claude, all)
    --global            Install to global config (~/.{ide}/)
    --local             Install to workspace (.{ide}/)
    --force             Overwrite existing files
    --dry-run           Show what would be installed without installing
    -h, --help          Show this help message

EXAMPLES:
    ./install.sh --ide kiro
    ./install.sh --ide all --global
    ./install.sh --ide qoder --local --force

SUPPORTED IDEs:
    kiro        - Kiro AI IDE
    qoder       - Qoder VS Code extension
    amazonq     - Amazon Q
    claude      - Claude Desktop
    all         - Install for all supported IDEs
EOF
}

# Parse arguments
IDE=""
INSTALL_MODE="global"
FORCE=false
DRY_RUN=false

while [[ $# -gt 0 ]]; do
    case $1 in
        --ide)
            IDE="$2"
            shift 2
            ;;
        --global)
            INSTALL_MODE="global"
            shift
            ;;
        --local)
            INSTALL_MODE="local"
            shift
            ;;
        --force)
            FORCE=true
            shift
            ;;
        --dry-run)
            DRY_RUN=true
            shift
            ;;
        -h|--help)
            show_help
            exit 0
            ;;
        *)
            print_error "Unknown option: $1"
            show_help
            exit 1
            ;;
    esac
done

# Validate IDE argument
if [ -z "$IDE" ]; then
    print_error "No IDE specified. Use --ide <name>"
    show_help
    exit 1
fi

# Get install path
get_install_path() {
    local ide=$1
    local mode=$2
    
    if [ "$mode" = "global" ]; then
        echo "$HOME/.$ide"
    else
        echo "./$ide"
    fi
}

# Install for single IDE
install_for_ide() {
    local ide=$1
    local install_path=$(get_install_path "$ide" "$INSTALL_MODE")
    
    print_info "Installing for $ide at $install_path"
    
    # Check if already exists
    if [ -d "$install_path" ] && [ "$FORCE" = false ]; then
        print_warning "$install_path already exists. Use --force to overwrite."
        return 1
    fi
    
    if [ "$DRY_RUN" = true ]; then
        print_info "[DRY RUN] Would create: $install_path"
        print_info "[DRY RUN] Would copy: skills/ → $install_path/skills/"
        print_info "[DRY RUN] Would copy: steering/ → $install_path/steering/"
        print_info "[DRY RUN] Would copy: mcp-servers/ → $install_path/mcp-servers/"
        print_info "[DRY RUN] Would copy: settings/ → $install_path/settings/"
        return 0
    fi
    
    # Create directories
    mkdir -p "$install_path"/{skills,steering,mcp-servers,settings}
    
    # Copy skills
    if [ -d "$SCRIPT_DIR/skills" ]; then
        cp -r "$SCRIPT_DIR/skills/"* "$install_path/skills/" 2>/dev/null || true
        print_success "Installed skills"
    fi
    
    # Copy steering
    if [ -d "$SCRIPT_DIR/steering" ]; then
        cp -r "$SCRIPT_DIR/steering/"* "$install_path/steering/" 2>/dev/null || true
        print_success "Installed steering"
    fi
    
    # Copy MCP servers
    if [ -d "$SCRIPT_DIR/mcp-servers" ]; then
        cp -r "$SCRIPT_DIR/mcp-servers/"* "$install_path/mcp-servers/" 2>/dev/null || true
        print_success "Installed MCP servers"
    fi
    
    # Copy settings
    if [ -d "$SCRIPT_DIR/settings" ]; then
        cp -r "$SCRIPT_DIR/settings/"* "$install_path/settings/" 2>/dev/null || true
        print_success "Installed settings"
    fi
    
    # Install MCP server dependencies
    print_info "Installing MCP server dependencies..."
    for server_dir in "$install_path/mcp-servers"/*; do
        if [ -d "$server_dir" ] && [ -f "$server_dir/pyproject.toml" ]; then
            server_name=$(basename "$server_dir")
            print_info "  Installing $server_name..."
            (cd "$server_dir" && uv sync --quiet) || print_warning "  Failed to install $server_name"
        fi
    done
    
    print_success "Installation complete for $ide!"
    
    # Post-install instructions
    echo ""
    print_info "Next steps:"
    echo "  1. Restart your IDE ($ide)"
    echo "  2. Check MCP servers are loaded"
    echo "  3. Test with: 'List available skills'"
}

# Main installation
print_header

if [ "$IDE" = "all" ]; then
    print_info "Installing for all supported IDEs..."
    for ide in kiro qoder amazonq claude; do
        echo ""
        install_for_ide "$ide" || true
    done
else
    install_for_ide "$IDE"
fi

echo ""
print_success "Done! 🎉"
