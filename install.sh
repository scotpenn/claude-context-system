#!/bin/bash
#
# Claude Code Global Context Management System Installation Script
# Usage: curl -sSL https://raw.githubusercontent.com/your-username/claude-context-system/main/install.sh | bash
#

set -e

INSTALL_DIR="$HOME/.claude-system"
BIN_DIR="/usr/local/bin"
REPO_URL="https://github.com/your-username/claude-context-system.git"

echo "🚀 Claude Code Global Context Management System Installer"
echo "=========================================================="

# Check system requirements
check_requirements() {
    echo "📋 Checking system requirements..."
    
    if ! command -v python3 &> /dev/null; then
        echo "❌ Python 3 is not installed. Please install Python 3.7+"
        exit 1
    fi
    
    if ! command -v git &> /dev/null; then
        echo "❌ Git is not installed. Please install Git first"
        exit 1
    fi
    
    echo "✅ System requirements check passed"
}

# Install system files
install_system() {
    echo "📦 Installing Claude Context Management System..."
    
    # Backup existing installation
    if [ -d "$INSTALL_DIR" ]; then
        echo "⚠️ Found existing installation, creating backup..."
        mv "$INSTALL_DIR" "${INSTALL_DIR}.backup.$(date +%Y%m%d_%H%M%S)"
    fi
    
    # Clone repository
    echo "📥 Downloading system files..."
    git clone "$REPO_URL" "$INSTALL_DIR"
    
    # Set permissions
    chmod +x "$INSTALL_DIR/bin/claude-init"
    
    echo "✅ System files installation completed"
}

# Create symbolic link
create_symlink() {
    echo "🔗 Creating global command link..."
    
    # Check permissions
    if [ ! -w "$BIN_DIR" ]; then
        echo "🔐 Admin privileges required to create global command..."
        sudo ln -sf "$INSTALL_DIR/bin/claude-init" "$BIN_DIR/claude-init"
    else
        ln -sf "$INSTALL_DIR/bin/claude-init" "$BIN_DIR/claude-init"
    fi
    
    echo "✅ Global command created successfully"
}

# Create global configuration
create_config() {
    echo "⚙️ Creating global configuration file..."
    
    CONFIG_FILE="$HOME/.claude-config.json"
    
    if [ ! -f "$CONFIG_FILE" ]; then
        cat > "$CONFIG_FILE" << EOF
{
  "version": "1.0.0",
  "defaultLanguage": "en-US",
  "defaultProjectType": "autodetect",
  "templatesPath": "$INSTALL_DIR/templates",
  "customTemplates": [],
  "userPreferences": {
    "includeTools": true,
    "englishFirst": true,
    "autoGitInit": false
  }
}
EOF
        echo "✅ Global configuration created successfully"
    else
        echo "ℹ️ Configuration file already exists, skipping creation"
    fi
}

# Verify installation
verify_installation() {
    echo "🔍 Verifying installation..."
    
    if command -v claude-init &> /dev/null; then
        echo "✅ claude-init command is available"
        claude-init --version
    else
        echo "❌ Installation verification failed, claude-init command not available"
        echo "Please check PATH configuration or manually add: export PATH=\"\$PATH:$INSTALL_DIR/bin\""
        exit 1
    fi
}

# Show completion message
show_completion() {
    echo ""
    echo "🎉 Claude Code Context Management System Installation Complete!"
    echo "=============================================================="
    echo ""
    echo "📋 Quick Start:"
    echo "  cd your-project-directory"
    echo "  claude-init                    # Auto-detect project type"
    echo "  claude-init --type nextjs      # Specify project type"
    echo ""
    echo "🔧 Available Commands:"
    echo "  claude-init --help             # View help"
    echo "  claude-init --version          # Check version"
    echo "  claude-init --list-templates   # View available templates"
    echo ""
    echo "📚 Documentation and Support:"
    echo "  Configuration file: ~/.claude-config.json"
    echo "  Installation directory: $INSTALL_DIR"
    echo "  Project repository: $REPO_URL"
    echo ""
    echo "💡 Tip: If command is not available, please reload terminal or run:"
    echo "  export PATH=\"\$PATH:$INSTALL_DIR/bin\""
}

# Main installation process
main() {
    check_requirements
    install_system
    create_symlink
    create_config
    verify_installation
    show_completion
}

# Execute installation
main "$@"