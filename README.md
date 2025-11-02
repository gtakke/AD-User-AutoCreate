# AD-User-AutoCreate 🧩

Automate bulk user creation in **Active Directory** from a CSV file — complete with default passwords, enforced password change at first logon, and detailed logging.

---

## 📘 Overview

**AD-User-AutoCreate** is a PowerShell automation tool designed for IT administrators who frequently onboard new users in an Active Directory environment.  
This script reads a structured CSV file and automatically creates users with consistent attributes and secure password policies.

---

## ⚙️ Features

- Bulk creation of users from a CSV file  
- Default password assignment (`P@ssw0rd123` by default)  
- Forces users to change password at next login  
- Detailed logging of success and errors  
- Skips users that already exist in AD  
- Fully customizable and safe for test environments  

---

## 🧾 Prerequisites

Before running the script:

1. **Environment**
   - Windows Server with **Active Directory PowerShell module**
   - Administrative privileges in AD
   - Test or sandbox domain (recommended)

2. **Required Files**
   - `Create-ADUsers.ps1` — main automation script  
   - `users.csv` — user data source  

---

## 🧩 CSV Format

Your CSV file (`users.csv`) should have the following headers:

```csv
GivenName,Surname,UserName,OU,Department,Title,EmailAddress
John,Smith,jsmith,OU=TestUsers,DC=yourdomain,DC=local,IT,Support Engineer,jsmith@yourdomain.local
Jane,Doe,jdoe,OU=TestUsers,DC=yourdomain,DC=local,HR,HR Specialist,jdoe@yourdomain.local