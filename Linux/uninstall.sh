red() { printf '\033[31m%s\033[0m\n' "$*"; }
green() { printf '\033[32m%s\033[0m\n' "$*"; }
yellow() { printf '\033[33m%s\033[0m\n' "$*"; }
blue() { printf '\033[34m%s\033[0m\n' "$*"; }

if [[ "$EUID" -ne 0 ]]; then
    red "The installation script requires root permission. Please execute it with 'sudo -E'..."
    exit
else
    yellow "Now running as root"
fi

install_path='/opt/NoitaSaveManager'
desktop_entry_name='noita-save-manager.desktop'
desktop_entry_link_path="/usr/share/applications/${desktop_entry_name}"
save_file_path="${HOME}/.local/share/NoitaSaveManager"

printf '\n'
blue "The script will:"
yellow "1. Remove '${install_path}'"
yellow "2. Remove '${desktop_entry_link_path}'"
yellow "3. Remove your saved game saves ('${save_file_path}') if you want"
read -rp "Continue?(y/n):" confirm
if [[ "$confirm" != "y" && "$confirm" != "yes" ]]; then
    exit
fi

printf '\n'
blue "Remove the executable and relative resources"
if [[ -e "${install_path}" ]]; then
    if rm -rf "${install_path}"; then
        green "'${install_path}' was removed"
    else
        red "Fail to remove '${install_path}'!"
    fi
else
    red "'${install_path}' does not exist!"
fi

printf '\n'
blue "Remove symlink"
if [[ -L "${desktop_entry_link_path}" ]]; then
    if rm -f "${desktop_entry_link_path}"; then
        green "'${desktop_entry_name}' was removed"
    else
        red "Fail to remove '${desktop_entry_link_path}'!"
    fi
else
    red "'${desktop_entry_link_path}' does not exist!"
fi

printf '\n'
blue "Remove saves"
if [[ -e "${save_file_path}" ]]; then
    printf '\033[33m%s\033[0m' "Do you want to remove saved game saves from '${save_file_path}'(y/n):"
    read -r confirm
    if [ "$confirm" = "y" ] || [ "$confirm" = "yes" ]; then
        if rm -rf "${save_file_path}"; then
            green "'${save_file_path}' was removed"
        else
            red "Fail to remove '${save_file_path}'!"
        fi
    else
        yellow "'${desktop_entry_link_path}' was preserved"
    fi
else
    red "'${save_file_path}' does not exist!"
fi
