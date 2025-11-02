<#  
.SYNOPSIS  
  Bulk-create Active Directory users from CSV, set default password and force change at next logon  
.DESCRIPTION  
  This script reads a CSV file “users.csv” which should have headers:  
    GivenName, Surname, UserName, OU, Department, Title, EmailAddress  
  It creates each user in the specified OU, sets a default password, and configures "ChangePasswordAtLogon".  
  Logs success/failure to a log file.  
#>

# --- CONFIGURATION ---
$csvPath     = ".\users.csv"
$logPath     = ".\logs\creation_log.txt"
$defaultPwd  = "P@ssw0rd123" | ConvertTo-SecureString -AsPlainText -Force
# ---------------------

# Ensure log folder exists
$logFolder = Split-Path $logPath
if (!(Test-Path $logFolder)) {
    New-Item -ItemType Directory -Path $logFolder | Out-Null
}

# Start log
"[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] Script started." | Out-File -FilePath $logPath -Append

# Import CSV
try {
    $users = Import-Csv -Path $csvPath
} catch {
    "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] ERROR: Failed to open CSV at '$csvPath'. $_" | Out-File -FilePath $logPath -Append
    exit 1
}

foreach ($u in $users) {
    $given   = $u.GivenName
    $surname = $u.Surname
    $sam     = $u.UserName
    $ou      = $u.OU
    $dept    = $u.Department
    $title   = $u.Title
    $email   = $u.EmailAddress

    try {
        # Check if user exists
        if (Get-ADUser -Filter { SamAccountName -eq $sam } -ErrorAction Stop) {
            "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] SKIP: User '$sam' already exists." | Out-File -FilePath $logPath -Append
            continue
        }
    } catch {
        # If Get-ADUser returns nothing, it's OK — go ahead and create
    }

    try {
        # Create user
        New-ADUser -Name ("$given $surname") `
                   -GivenName $given `
                   -Surname $surname `
                   -SamAccountName $sam `
                   -UserPrincipalName ("$sam@yourdomain.local") `
                   -Path $ou `
                   -Department $dept `
                   -Title $title `
                   -EmailAddress $email `
                   -AccountPassword $defaultPwd `
                   -Enabled $true `
                   -ChangePasswordAtLogon $true `
                   -PasswordNeverExpires $false `
                   -CannotChangePassword $false

        "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] SUCCESS: Created user '$sam'." | Out-File -FilePath $logPath -Append

    } catch {
        "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] ERROR: Failed to create user '$sam'. $_" | Out-File -FilePath $logPath -Append
        continue
    }
}

"[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] Script completed." | Out-File -FilePath $logPath -Append