Here is a **fully formatted, production-ready `README.md`** for GitHub — clean, professional, and properly structured.

Copy–paste directly into your GitHub repository.

---

# 🛡️ CUPS & LPADMIN Vulnerability Checker

### A safe, lightweight Bash tool to detect privilege risks in Linux systems

---

## 🔍 Overview

This project provides a **non-exploit**, **safe**, and **VAPT-oriented** Linux vulnerability checker that focuses on:

* **LPADMIN privilege exposure**
* **CUPS printing system version vulnerabilities**
* **Mapping detected issues to known CVEs**
* **Color-coded terminal reporting (red = vulnerable, green = safe)**

It is designed for **security auditors, penetration testers, researchers, and system administrators** who need a quick and reliable way to assess privilege-escalation risk related to CUPS and LPADMIN.

---

## ✨ Features

* ✔ Detect if the current user is in the **lpadmin** group
* ✔ Identify installed **CUPS version**
* ✔ Compare version against known vulnerable ranges
* ✔ Display associated CVEs
* ✔ Color-coded output for clear visibility
* ✔ Completely **safe** — performs **detection only**, no exploitation
* ✔ Ideal for VAPT reports & Linux hardening assessments

---

## 📦 Installation

Clone the repository:

```bash
git clone https://github.com/yourname/cups-lpadmin-checker.git
cd cups-lpadmin-checker
```

---

## ▶️ Usage

Make the script executable:

```bash
chmod +x cups_lpadmin_check.sh
```

Run the scanner:

```bash
./cups_lpadmin_check.sh
```

---

## 🧪 Example Output

```
========================================
     CUPS & LPADMIN Vulnerability Check
========================================

[*] Checking LPADMIN membership...
[ VULNERABLE ] User is in lpadmin group.
Impact: lpadmin can modify printer drivers, which may run as ROOT.
Possible CVEs:
 - CVE-2023-3410

[*] Checking CUPS version...
Detected CUPS Version: 2.3.1-9ubuntu1.9
[ VULNERABLE ] CUPS version is outdated.
Associated CVEs:
 - CVE-2023-32360
 - CVE-2022-26691
 - CVE-2020-10001
 - CVE-2018-4300

========================================
             SCAN COMPLETE
========================================
```

---

## 🧩 Vulnerabilities Checked

### 🔸 LPADMIN Privilege Risk

If a user belongs to the **lpadmin** group, they can modify CUPS drivers.
In some configurations, CUPS may execute backend scripts with **root privileges**, creating a high-risk escalation vector.

#### **Related CVEs**

| CVE               | Description                                            |
| ----------------- | ------------------------------------------------------ |
| **CVE-2023-3410** | Privilege escalation via printer backend configuration |

---

### 🔸 CUPS Vulnerability Check

CUPS versions earlier than **2.3.3** may allow unsafe backend execution or incorrect authorization handling.

#### **Related CVEs**

| CVE                | Description                      |
| ------------------ | -------------------------------- |
| **CVE-2023-32360** | CUPS privilege escalation        |
| **CVE-2022-26691** | Incorrect authorization handling |
| **CVE-2020-10001** | Sandbox escape vulnerability     |
| **CVE-2018-4300**  | Backend execution vulnerability  |

The script automatically evaluates your installed CUPS version and displays associated risks.

---

## 📂 Project Structure

```
├── cups_lpadmin_check.sh   # Main vulnerability detection script
└── README.md               # Documentation
```

---

## ⚠️ Disclaimer

This project is intended for:

* Security research
* Legitimate VAPT assessments
* System hardening

This tool performs **only SAFE detection** and **does not execute any exploits**.

Use responsibly and **only on systems you own or have explicit permission to test**.

---

## 🤝 Contributing

Contributions are welcome!
You may submit:

* Bug fixes
* New CVE checks
* Enhanced detection modules
* Reporting features (JSON, HTML, CSV)

Open an issue or a pull request to get started.

---

## ⭐ Support the Project

If you like this tool, please **star the repository** ⭐ on GitHub — it motivates continued development!

---

If you want, I can also generate:

✅ GitHub badges
✅ A project banner image
✅ A full wiki page
Just type **“add badges”** or **“add banner”**.
