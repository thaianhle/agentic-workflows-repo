# Agentic Workflows Installer (PowerShell)
# Installs skills, steering, and MCP servers for AI IDE agents

param(
    [Parameter(Mandatory=$true)]
    [ValidateSet("kiro", "qoder", "amazonq", "claude", "all")]
    [string]$IDE,
    
    [switch]$Global,
    [switch]$Local,
    [switch]$Force,
    [switch]$DryRun,
    [switch]$Help
)

$VERSION = "1.0.0"
$SCRIPT_DIR = Split-Path -Parent $MyInvocation.MyCommand.Path

# Colors
function Write-Header {
    Write-Host "========================================" -ForegroundColor Blue
    Write-Host "  Agentic Workflows Installer v$VERSION" -ForegroundColor Blue
    Write-Host "========================================" -ForegroundColor Blue
}

function Write-Success {
    param([string]$Message)
    Write-Host "✓ $Message" -ForegroundColor Green
}

function Write-Error {
    param([string]$Message)
    Write-Host "✗ $Message" -ForegroundColor Red
}

function Write-Warning {
    param([string]$Message)
    Write-Host "⚠ $Message" -ForegroundColor Yellow
}

function Write-Info {
    param([string]$Message)
    Write-Host "ℹ $Message" -ForegroundColor Cyan
}

# Help message
function Show-Help {
    @"
Usage: .\install.ps1 -IDE <name> [OPTIONS]

Install agentic workflows for AI IDE agents.

PARAMETERS:
    -IDE <name>         Install for specific IDE (kiro, qoder, amazonq, claude, all)
    -Global             Install to global config (~/.{ide}/)
    -Local              Install to workspace (.{ide}/)
    -Force              Overwrite existing files
    -DryRun             Show what would be installed without installing
    -Help               Show this help message

EXAMPLES:
    .\install.ps1 -IDE kiro
    .\install.ps1 -IDE all -Global
    .\install.ps1 -IDE qoder -Local -Force

SUPPORTED IDEs:
    kiro        - Kiro AI IDE
    qoder       - Qoder VS Code extension
    amazonq     - Amazon Q
    claude      - Claude Desktop
    all         - Install for all supported IDEs
"@
}

if ($Help) {
    Show-Help
    exit 0
}

# Determine install mode
$INSTALL_MODE = if ($Local) { "local" } else { "global" }

# Get install path
function Get-InstallPath {
    param(
        [string]$IDE,
        [string]$Mode
    )
    
    if ($Mode -eq "global") {
        return Join-Path $env:USERPROFILE ".$IDE"
    } else {
        return ".\.$IDE"
    }
}

# Install for single IDE
function Install-ForIDE {
    param([string]$IDEName)
    
    $installPath = Get-InstallPath -IDE $IDEName -Mode $INSTALL_MODE
    
    Write-Info "Installing for $IDEName at $installPath"
    
    # Check if already exists
    if ((Test-Path $installPath) -and -not $Force) {
        Write-Warning "$installPath already exists. Use -Force to overwrite."
        return
    }
    
    if ($DryRun) {
        Write-Info "[DRY RUN] Would create: $installPath"
        Write-Info "[DRY RUN] Would copy: skills/ → $installPath\skills\"
        Write-Info "[DRY RUN] Would copy: steering/ → $installPath\steering\"
        Write-Info "[DRY RUN] Would copy: mcp-servers/ → $installPath\mcp-servers\"
        Write-Info "[DRY RUN] Would copy: settings/ → $installPath\settings\"
        return
    }
    
    # Create directories
    New-Item -ItemType Directory -Force -Path "$installPath\skills" | Out-Null
    New-Item -ItemType Directory -Force -Path "$installPath\steering" | Out-Null
    New-Item -ItemType Directory -Force -Path "$installPath\mcp-servers" | Out-Null
    New-Item -ItemType Directory -Force -Path "$installPath\settings" | Out-Null
    
    # Copy skills
    if (Test-Path "$SCRIPT_DIR\skills") {
        Copy-Item -Path "$SCRIPT_DIR\skills\*" -Destination "$installPath\skills\" -Recurse -Force -ErrorAction SilentlyContinue
        Write-Success "Installed skills"
    }
    
    # Copy steering
    if (Test-Path "$SCRIPT_DIR\steering") {
        Copy-Item -Path "$SCRIPT_DIR\steering\*" -Destination "$installPath\steering\" -Recurse -Force -ErrorAction SilentlyContinue
        Write-Success "Installed steering"
    }
    
    # Copy MCP servers
    if (Test-Path "$SCRIPT_DIR\mcp-servers") {
        Copy-Item -Path "$SCRIPT_DIR\mcp-servers\*" -Destination "$installPath\mcp-servers\" -Recurse -Force -ErrorAction SilentlyContinue
        Write-Success "Installed MCP servers"
    }
    
    # Copy settings
    if (Test-Path "$SCRIPT_DIR\settings") {
        Copy-Item -Path "$SCRIPT_DIR\settings\*" -Destination "$installPath\settings\" -Recurse -Force -ErrorAction SilentlyContinue
        Write-Success "Installed settings"
    }
    
    # Install MCP server dependencies
    Write-Info "Installing MCP server dependencies..."
    Get-ChildItem -Path "$installPath\mcp-servers" -Directory | ForEach-Object {
        $serverDir = $_.FullName
        $serverName = $_.Name
        if (Test-Path "$serverDir\pyproject.toml") {
            Write-Info "  Installing $serverName..."
            Push-Location $serverDir
            try {
                uv sync --quiet
            } catch {
                Write-Warning "  Failed to install $serverName"
            }
            Pop-Location
        }
    }
    
    Write-Success "Installation complete for $IDEName!"
    
    # Post-install instructions
    Write-Host ""
    Write-Info "Next steps:"
    Write-Host "  1. Restart your IDE ($IDEName)"
    Write-Host "  2. Check MCP servers are loaded"
    Write-Host "  3. Test with: 'List available skills'"
}

# Main installation
Write-Header

if ($IDE -eq "all") {
    Write-Info "Installing for all supported IDEs..."
    @("kiro", "qoder", "amazonq", "claude") | ForEach-Object {
        Write-Host ""
        Install-ForIDE -IDEName $_
    }
} else {
    Install-ForIDE -IDEName $IDE
}

Write-Host ""
Write-Success "Done! 🎉"
