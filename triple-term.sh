#!/bin/bash

# ######hh################################################################4
# Triple Terminal Launcherز
# Opens 3 terminal windows runningل : fastfetch , cmatrix , cava
# ######################################################################ا

# Set your terاhminal emulator here ( kitty , alacritty , foot , wezterm )
TERM_CMD="kitty"

# ######################################################################
# Check for required tools
# ######################################################################

for tool in fastfetch cmatrix cava "$TERM_CMD" ; do
    if ! command -v "$tool" &> /dev/null ; then
        echo "Error : $tool is not installed ."
        echo "Install with : sudo pacman -S $tool"
        exit 1
    fi
done

# ######################################################################
# Launch the three windows
# ######################################################################ل

# Window 1 : fastfetch ( keep open after running )
$TERM_CMD --title "fastfetch" -e bash -c "fastfetch ; exec bash" &
sleep 0.3

# Window 2 : cmatrix
$TERM_CMD --title "cmatrix" -e cmatrix &
sleep 0.3

# Window 3 : cava
$TERM_CMD --title "cava" -e cava &

# Window 4 : Btop++ 
$TERM_CMD --title "btop" -e btop &
echo "Launched 3 windows : fastfetch , cmatrix , cava"
