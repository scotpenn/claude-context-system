# Claude Code Global Context Management System

## Overview

A global context management system designed for Claude Code that enables intelligent project context management across sessions. Initialize complete AI-assisted development environments with a single command in any new project.

- **Cross-session State Persistence**: Project state and progress maintained across different conversations
- **Modular Development Management**: Independent context management for functional modules  
- **Knowledge Base Accumulation**: Record development patterns and best practices
- **Automated Management**: Simplify common project management tasks with scripts

## Quick Installation

### Method 1: One-click Install Script (Recommended)
```bash
# Download and run install script
curl -sSL https://raw.githubusercontent.com/your-username/claude-context-system/main/install.sh | bash

# Or download first then execute
curl -O https://raw.githubusercontent.com/your-username/claude-context-system/main/install.sh
chmod +x install.sh
./install.sh
```

### Method 2: Manual Clone Install
```bash
# Clone to global directory
git clone https://github.com/your-username/claude-context-system.git ~/.claude-system

# Add to PATH (add to ~/.bashrc or ~/.zshrc)
export PATH="$PATH:$HOME/.claude-system/bin"

# Or create symbolic link
ln -s ~/.claude-system/bin/claude-init /usr/local/bin/claude-init
```

### Method 3: Direct Download
```bash
# Download initialization script
curl -O https://raw.githubusercontent.com/your-username/claude-context-system/main/bin/claude-init
chmod +x claude-init
sudo mv claude-init /usr/local/bin/
```

## Usage

### Initialize New Projects
```bash
# Auto-detect project type and initialize
cd your-new-project
claude-init

# Specify project type
claude-init --type nextjs
claude-init --type python
claude-init --type ios
```

### Available Commands
```bash
# Basic commands
claude-init                    # Initialize .claude system
claude-init --list-templates   # View available templates
claude-init --version          # Check version

# Project types
claude-init --type nextjs      # Next.js project
claude-init --type python      # Python project  
claude-init --type ios         # iOS project
claude-init --type fullstack   # Full-stack project

# Advanced options
claude-init --minimal          # Minimal installation
claude-init --with-tools       # Include development tools
claude-init --english          # English-first mode
```

### Project Structure After Initialization
```
your-project/
├── .claude/                   # 🧠 Claude Context Management System
│   ├── PROJECT.md            # Project overview
│   ├── CONTEXT.md            # Current context
│   ├── STATE.md              # State persistence
│   ├── context/              # Context management
│   ├── templates/            # Template library
│   ├── scripts/              # Management scripts
│   └── rules/                # Rule files
├── CLAUDE.md                 # AI Development Guide (auto-generated)
└── claude-project-config.json # Project configuration
```

## System Features

### 1. Project Type Auto-detection
System automatically generates appropriate configurations based on project type:
- Technology stack configurations
- Development toolchains
- Code standards
- Template libraries

### 2. Intelligent Content Generation
- Auto-detect project information (package.json, requirements.txt, etc.)
- Generate corresponding CLAUDE.md guides
- Configure suitable development tools

### 3. Extensible Template System
- Built-in templates for multiple project types
- Support for custom templates
- Remote template loading via Git URL

### 4. Version Management and Updates
```bash
# Update system
claude-init --update

# Check for updates
claude-init --check-update

# Rollback version
claude-init --rollback
```

## Configuration Files

### Global Configuration (~/.claude-config.json)
```json
{
  "version": "1.0.0",
  "defaultLanguage": "en-US",
  "defaultProjectType": "autodetect",
  "templatesPath": "~/.claude-system/templates",
  "customTemplates": [
    "https://github.com/your-org/custom-template.git"
  ],
  "userPreferences": {
    "includeTools": true,
    "englishFirst": true,
    "autoGitInit": true
  }
}
```

### Project Configuration (claude-project-config.json)
```json
{
  "projectType": "nextjs",
  "createdAt": "2024-08-09",
  "systemVersion": "1.0.0",
  "modules": ["auth", "payment", "map"],
  "customizations": {
    "additionalTools": ["stripe", "mapbox"],
    "excludeTemplates": ["mobile"]
  }
}
```

## Template System

### Built-in Templates
- **nextjs**: Next.js + TypeScript + Tailwind
- **python**: Python + FastAPI + SQLAlchemy
- **ios**: SwiftUI + Combine
- **fullstack**: Full-stack application template
- **minimal**: Minimal template

### Custom Templates
```bash
# Add custom template
claude-init --add-template https://github.com/your-org/template.git

# Use custom template
claude-init --template your-custom-template
```

## Development Tools Integration

### VS Code Integration
```json
// .vscode/settings.json (auto-generated)
{
  "claude.contextPath": ".claude",
  "claude.autoLoadContext": true,
  "claude.language": "en-US"
}
```

### Git Hooks Integration
```bash
#!/bin/sh
# pre-commit hook (auto-generated)
python .claude/scripts/rule-checker.py
```

## Best Practices

### 1. Project Initialization Workflow
```bash
# 1. Create project directory
mkdir my-new-project && cd my-new-project

# 2. Initialize Git
git init

# 3. Initialize Claude context system
claude-init --type nextjs --with-tools

# 4. Start development
code .
```

### 2. Team Collaboration
```bash
# After team members clone project
git clone your-project-repo
cd your-project

# Check Claude system status
python .claude/scripts/context_manager.py status

# Sync team configuration
claude-init --sync
```

### 3. System Maintenance
```bash
# Update templates regularly
claude-init --update-templates

# Clean old files
claude-init --cleanup

# System health check
claude-init --health-check
```

## Troubleshooting

### Common Issues
1. **Command not found**: Ensure PATH configuration is correct
2. **Permission issues**: Use sudo to install to system directories
3. **Template loading failed**: Check network connection and Git configuration
4. **Configuration conflicts**: Use `claude-init --reset` to reset

### Logging and Debugging
```bash
# Enable verbose logging
claude-init --verbose

# View system logs
cat ~/.claude-system/logs/claude-init.log

# Debug mode
claude-init --debug
```

## Contributing and Extensions

### Contributing Templates
1. Fork the project repository
2. Add new templates in `templates/` directory
3. Update `templates.json` configuration
4. Submit PR

### Developing New Features
Refer to `CONTRIBUTING.md` for development guidelines

## License

MIT License - See LICENSE file for details