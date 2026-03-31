#!/bin/bash
# Script made by Un1q32
#credits to kita for veteris icon
# This script is licensed under the GNU GPLv3
# You can find the license here: http://www.gnu.org/licenses/gpl-3.0.html

rootcheck() {
    if [ "$EUID" != "0" ]; then
        printf "This script must be run as root!\n"
        exit 1
    fi
}

fixveteris() {
    rootcheck
    if [ -d /Applications/Veteris.app ]; then
        printf "Removing old Veteris icon...\n"
        rm -f /Applications/Veteris.app/AppIcon*
        printf "Adding new icon...\n"
        cp /usr/share/iconfix3/veteris.png /Applications/Veteris.app/Icon.png
    else
        printf "Veteris not found - terminating script...\n"
    fi
}

if [ -z "$1" ]; then
    fixveteris
    printf "Done.\n"
    exit 0
fi

case "$1" in
    ifile)
        fixifile
        printf "Done.\n"
        exit 0
    ;;

    *)
        printf '%s' "\
Usage: ${0##*/} [OPTION]

  ifile        Fix only iFile icon
"
        exit 1
    ;;
esac
