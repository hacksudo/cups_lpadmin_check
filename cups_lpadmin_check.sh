#!/bin/bash

# Colors
RED="\e[31m"
GREEN="\e[32m"
YELLOW="\e[33m"
RESET="\e[0m"

echo -e "${YELLOW}========================================${RESET}"
echo -e "${YELLOW}     CUPS & LPADMIN Vulnerability Check ${RESET}"
echo -e "${YELLOW}========================================${RESET}"

# -------------------------------
# 1. CHECK LPADMIN GROUP
# -------------------------------
echo -e "\n${YELLOW}[*] Checking LPADMIN membership...${RESET}"

if groups | grep -q "lpadmin"; then
    echo -e "${RED}[ VULNERABLE ]${RESET} User is in lpadmin group."

    echo -e "${RED}Impact:${RESET} lpadmin can modify printer drivers, which can execute code as ROOT."

    echo -e "${RED}Possible CVEs:${RESET}"
    echo -e " - CVE-2023-3410  → Printer backend privilege escalation"
    echo -e " - Multiple historic CUPS backend execution vectors"

else
    echo -e "${GREEN}[ SAFE ]${RESET} User is NOT in lpadmin group."
fi


# -------------------------------
# 2. CHECK CUPS VERSION
# -------------------------------
echo -e "\n${YELLOW}[*] Checking CUPS version...${RESET}"

CUPS_VER=$(apt show cups 2>/dev/null | grep ^Version | awk '{print $2}')

if [[ -z "$CUPS_VER" ]]; then
    echo -e "${RED}[ NOT INSTALLED ]${RESET} CUPS is not installed."
    exit 0
fi

echo -e "Detected CUPS Version: ${YELLOW}$CUPS_VER${RESET}"

# Compare version
# Vulnerable if CUPS < 2.3.3
if dpkg --compare-versions "$CUPS_VER" lt "2.3.3"; then
    echo -e "${RED}[ VULNERABLE ]${RESET} CUPS version is outdated."

    echo -e "${RED}Associated CVEs:${RESET}"
    echo -e " - CVE-2023-32360  → CUPS privilege escalation"
    echo -e " - CVE-2022-26691  → CUPS incorrect authorization"
    echo -e " - CVE-2020-10001  → CUPS backend sandbox bypass"
    echo -e " - CVE-2018-4300   → CUPS backend code execution"

    echo -e "${RED}Impact:${RESET} Older CUPS versions allow unsafe backend execution that may run as ROOT."

else
    echo -e "${GREEN}[ SAFE ]${RESET} CUPS version is generally not in known vulnerable range (< 2.3.3)."
fi


# -------------------------------
# 3. SUMMARY
# -------------------------------
echo -e "\n${YELLOW}========================================${RESET}"
echo -e "${YELLOW}              SCAN COMPLETE              ${RESET}"
echo -e "${YELLOW}========================================${RESET}"
