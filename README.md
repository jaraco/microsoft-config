This repo contains Jason's dev environment customizations at Microsoft.

## Network adapter commands

Dot-source `Ethernet.ps1` and `Bluetooth.ps1` from your PowerShell profile to
expose `ethernet down|up` and `bluetooth down|up|reset`. Both commands use
`sudo pwsh` for elevation. Bluetooth detects the physical adapter automatically
and refuses to act if zero or multiple adapters are found. Reset disables it,
waits two seconds, and enables it again.
