# Claude Code Global Context Management System - Quick Install Guide

## 🎯 System Overview

This is an intelligent project context management system designed for Claude Code that can quickly initialize a complete AI-assisted development environment in any new project with a single command.

## 🚀 Three Installation Methods

### Method 1: One-click Install Script (Recommended)

```bash
# Download and run install script
curl -sSL https://raw.githubusercontent.com/your-username/claude-context-system/main/install.sh | bash

# Or download first then execute
curl -O https://raw.githubusercontent.com/your-username/claude-context-system/main/install.sh
chmod +x install.sh
./install.sh
```

### Method 2: Manual Clone Installation

```bash
# 1. Clone to global directory
git clone https://github.com/your-username/claude-context-system.git ~/.claude-system

# 2. Create global command link
sudo ln -sf ~/.claude-system/bin/claude-init /usr/local/bin/claude-init

# 3. Verify installation
claude-init --version
```

### Method 3: Local Development Installation (Current Test Method)

```bash
# 1. In current feng shui project directory, claude-context-system/ has been created
# 2. Create global link
sudo ln -sf $(pwd)/claude-context-system/bin/claude-init /usr/local/bin/claude-init

# 3. Or add to PATH (temporary)
export PATH="$PATH:$(pwd)/claude-context-system/bin"

# 4. Or use full path each time
python3 $(pwd)/claude-context-system/bin/claude-init
```

## 📋 Quick Usage

### Basic Usage
```bash
# Initialize in any project directory
cd your-new-project
claude-init

# Specify project type
claude-init --type nextjs
claude-init --type python
claude-init --type ios
```

### Advanced Options
```bash
# View all available commands
claude-init --help

# View available templates
claude-init --list-templates

# Minimal installation
claude-init --minimal

# Exclude development tools
claude-init --no-tools
```

## 🔧 System Configuration

### Global Configuration File (~/.claude-config.json)

Automatically created after installation, can be manually adjusted:

```json
{
  "version": "1.0.0",
  "defaultLanguage": "en-US",
  "defaultProjectType": "autodetect",
  "templatesPath": "~/.claude-system/templates",
  "userPreferences": {
    "includeTools": true,
    "englishFirst": true,
    "autoGitInit": false
  }
}
```

### Project Auto-detection

The system will automatically detect project type based on files:
- `package.json` + `next` → Next.js project
- `package.json` + `react` → React project  
- `requirements.txt` / `pyproject.toml` → Python project
- `*.xcodeproj` → iOS project
- `go.mod` → Go project
- `Cargo.toml` → Rust project

## 📁 Generated Project Structure

After initialization, the following will be created:

```
your-project/
├── .claude/                   # 🧠 Claude Context Management System
│   ├── PROJECT.md            # Project overview
│   ├── CONTEXT.md            # Current context  
│   ├── STATE.md              # State persistence
│   ├── context/              # Context management directory
│   ├── templates/            # Template library
│   ├── scripts/              # Management scripts
│   └── rules/                # Rule files
├── CLAUDE.md                 # AI Development guide
└── claude-project-config.json # Project configuration
```

## 🎪 Test Verification (Completed)

We have verified the core functionality of the system in a test directory:

```bash
# ✅ Successfully created test project
python3 ../claude-context-system/bin/claude-init --type generic

# ✅ Generated complete directory structure
# ✅ Created all core files (PROJECT.md, CONTEXT.md, STATE.md)
# ✅ Generated project-specific CLAUDE.md
# ✅ Management scripts run normally
python3 .claude/scripts/context_manager.py status
```

## 📊 System Features

- ✅ **Cross-session State Persistence**: Claude Code can maintain project context across different conversations
- ✅ **Project Type Auto-adaptation**: Auto-detect and configure corresponding tech stacks
- ✅ **Intelligent Content Generation**: Automatically generate configurations and guides matching project types
- ✅ **Modular Management**: Independent development contexts for functional modules
- ✅ **Knowledge Base Accumulation**: Systematic recording of development patterns and best practices
- ✅ **Global Availability**: Install once, use in any project

## 🚧 Usage Workflow

### 1. New Project Initialization
```bash
mkdir my-awesome-project
cd my-awesome-project
claude-init --type nextjs
```

### 2. Existing Project Migration
```bash
cd existing-project
claude-init  # Auto-detect project type
```

### 3. Team Collaboration
```bash
# After team members clone project
git clone team-project
cd team-project

# Check Claude context system status
python .claude/scripts/context_manager.py status

# Update system if needed
claude-init --update
```

## 🛠️ Troubleshooting

### Common Issues

**Q: Command not found `claude-init: command not found`**
```bash
# Check PATH
echo $PATH

# Manually add to PATH (temporary)
export PATH="$PATH:~/.claude-system/bin"

# Permanently add to shell configuration
echo 'export PATH="$PATH:~/.claude-system/bin"' >> ~/.bashrc  # or ~/.zshrc
```

**Q: Permission issues**
```bash
# Use sudo to create global link
sudo ln -sf ~/.claude-system/bin/claude-init /usr/local/bin/claude-init

# Or modify file permissions
chmod +x ~/.claude-system/bin/claude-init
```

**Q: Python version issues**
```bash
# Check Python version
python3 --version  # Requires 3.7+

# If system Python version is too old, use pyenv or other tools to manage Python versions
```

## 🎯 Next Steps

1. **Improve Template Library**: Add templates for more project types
2. **Feature Enhancement**: Add module management, auto-update, etc.  
3. **Team Integration**: Support team-shared custom templates
4. **IDE Integration**: VS Code plugin support
5. **Package Manager Distribution**: npm, pip, brew, etc.

## 📮 Feedback and Contribution

If you have any questions or suggestions, please:
1. Submit Issues to the project repository
2. Contribute code and templates
3. Improve documentation and examples

---

**Start using the Claude Code intelligent context management system now and make AI-assisted development more efficient!** 🚀