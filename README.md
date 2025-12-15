# Launch CLI

A simple command-line tool to quickly launch your development environment with your preferred IDE and coding assistant.

## Features

- 🚀 Quick project environment setup with a single command
- 🎯 Interactive mode to choose IDE and CLI tool each time
- ⚡ Default mode for instant launch with your preferred tools
- ⚙️ Configurable - easily add new IDEs and CLI tools
- 🍎 macOS optimized (iTerm2 support)

## Installation

### Quick Install

```bash
# Clone or download this repository
cd launch-cli

# Run the installer
chmod +x install.sh
./install.sh

# Reload your shell
source ~/.zshrc  # or source ~/.bashrc for bash users
```

### Manual Installation

1. Copy the launch script to `~/bin/`:
   ```bash
   mkdir -p ~/bin
   cp launch ~/bin/launch
   chmod +x ~/bin/launch
   ```

2. Copy the config file:
   ```bash
   mkdir -p ~/.config/launch
   cp launch.config ~/.config/launch/launch.config
   ```

3. Add `~/bin` to your PATH (add to `~/.zshrc` or `~/.bashrc`):
   ```bash
   export PATH="$HOME/bin:$PATH"
   ```

4. Reload your shell:
   ```bash
   source ~/.zshrc  # or source ~/.bashrc
   ```

## Configuration

Edit `~/.config/launch/launch.config` to customize your setup:

```bash
# Set your default tools (used with launch -d)
DEFAULT_IDE="zed"    # Change to your preferred IDE
DEFAULT_CLI="claude" # Change to your preferred CLI tool

# Add more IDEs
IDES=(
    "code|VS Code"
    "zed|Zed"
    "cursor|Cursor"     # Add new ones here
)

# Add more CLI tools
CLI_TOOLS=(
    "claude|Claude Code"
    "opencode|OpenCode"
    "your-tool|Your Tool"  # Add new ones here
)
```

## Usage

### Interactive Mode
Choose your IDE and CLI tool each time:
```bash
cd ~/your-project
launch
```

You'll see a menu to select:
1. Which IDE to use
2. Which CLI tool to use

### Default Mode
Use your configured defaults for quick launch:
```bash
cd ~/your-project
launch -d
```

## What It Does

When you run `launch`, it:
1. Opens your chosen IDE with the current directory
2. Opens iTerm2 (or Terminal.app) with your chosen CLI tool
3. All in the context of your current project directory

## Requirements

- macOS (uses AppleScript for terminal automation)
- iTerm2 (recommended) or Terminal.app
- Your preferred IDE installed (VS Code, Zed, Cursor, etc.)
- Your preferred CLI tool installed (Claude Code, OpenCode, etc.)

## Troubleshooting

### "command not found: launch"
- Make sure you've run `source ~/.zshrc` or restarted your terminal
- Verify `~/bin` is in your PATH: `echo $PATH | grep ~/bin`

### IDE or CLI tool doesn't open
- Verify the command works in terminal: `which code`, `which claude`, etc.
- Update the config file with the correct command name

### Menu doesn't display in interactive mode
- Make sure you're using a recent version of bash or zsh
- Try iTerm2 if you're using the default Terminal.app

## License

MIT - Free to use and modify!
