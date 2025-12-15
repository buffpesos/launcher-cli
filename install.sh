#!/bin/bash

# Launch CLI Installer
# Installs the launch command for quick project environment setup

set -e

echo "Installing Launch CLI..."
echo ""

# Detect shell
SHELL_NAME=$(basename "$SHELL")
case "$SHELL_NAME" in
    zsh)
        RC_FILE="$HOME/.zshrc"
        ;;
    bash)
        RC_FILE="$HOME/.bashrc"
        ;;
    *)
        echo "Unsupported shell: $SHELL_NAME"
        echo "Please manually add ~/bin to your PATH"
        RC_FILE=""
        ;;
esac

# Create ~/bin directory if it doesn't exist
if [ ! -d "$HOME/bin" ]; then
    echo "Creating ~/bin directory..."
    mkdir -p "$HOME/bin"
fi

# Copy launch script
echo "Installing launch script to ~/bin/launch..."
cp launch "$HOME/bin/launch"
chmod +x "$HOME/bin/launch"

# Create config directory
if [ ! -d "$HOME/.config/launch" ]; then
    echo "Creating ~/.config/launch directory..."
    mkdir -p "$HOME/.config/launch"
fi

# Copy config file (don't overwrite if exists)
if [ -f "$HOME/.config/launch/launch.config" ]; then
    echo "Config file already exists, skipping..."
else
    echo "Installing config file to ~/.config/launch/launch.config..."
    cp launch.config "$HOME/.config/launch/launch.config"
fi

# Add ~/bin to PATH if not already there
if [ -n "$RC_FILE" ]; then
    if ! grep -q 'export PATH=.*\$HOME/bin' "$RC_FILE" 2>/dev/null; then
        echo ""
        echo "Adding ~/bin to PATH in $RC_FILE..."
        echo '' >> "$RC_FILE"
        echo '# Add ~/bin to PATH for custom scripts' >> "$RC_FILE"
        echo 'export PATH="$HOME/bin:$PATH"' >> "$RC_FILE"
        echo ""
        echo "✓ Added to $RC_FILE"
        echo "  Please run: source $RC_FILE"
    else
        echo "~/bin already in PATH"
    fi
fi

echo ""
echo "✓ Installation complete!"
echo ""
echo "Configuration file: ~/.config/launch/launch.config"
echo ""
echo "Usage:"
echo "  launch       - Interactive mode (choose IDE and CLI tool)"
echo "  launch -d    - Default mode (uses configured defaults)"
echo ""
echo "To use now, run:"
echo "  source $RC_FILE"
echo "  launch"
