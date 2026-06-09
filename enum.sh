#!/bin/bash

BOLD='\033[1m'
CYAN='\033[0;36m'
GREEN='\033[0;32m'
RESET='\033[0m'

section() {
    echo -e "\n${CYAN}${BOLD}━━━ $1 ━━━${RESET}"
}

section "System Information"
echo -e "${GREEN}Kernel & Architecture:${RESET}";  uname -a
echo -e "${GREEN}Hostname:${RESET}";               hostname
echo -e "${GREEN}OS Release:${RESET}";             cat /etc/os-release 2>/dev/null
echo -e "${GREEN}CPU Info:${RESET}";               lscpu 2>/dev/null
echo -e "${GREEN}Memory:${RESET}";                 free -h
echo -e "${GREEN}Logged-in Users:${RESET}";        w

section "Permissions & Ownership"
echo -e "${GREEN}Current User:${RESET}";           whoami
echo -e "${GREEN}User & Group IDs:${RESET}";       id
echo -e "${GREEN}Sudo Privileges:${RESET}";        sudo -l 2>/dev/null
echo -e "${GREEN}Current Dir Listing:${RESET}";    ls -la
echo -e "${GREEN}/tmp Permissions:${RESET}";       ls -ld /tmp

section "SUID Binaries"
echo -e "${GREEN}Searching for SUID files (this may take a moment)...${RESET}"
find / -perm -4000 2>/dev/null

echo -e "\n${CYAN}${BOLD}━━━ Done ━━━${RESET}\n"
