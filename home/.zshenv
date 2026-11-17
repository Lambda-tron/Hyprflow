# PATH lives here (not .zshrc) so Hyprland, which .zshrc starts on tty1,
# inherits it too: keybinds and Waybar can then call own apps by plain name.
export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$HOME/.flutter/flutter/bin:$PATH"
