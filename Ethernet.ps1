function Ethernet {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateSet('down', 'up')]
        [string]$State
    )

    if ($State -eq 'down') {
        sudo pwsh -c 'Get-NetAdapter -InterfaceDescription "Realtek USB GbE Family Controller" | Disable-NetAdapter -Confirm:$false'
        return
    }

    sudo pwsh -c 'Get-NetAdapter -InterfaceDescription "Realtek USB GbE Family Controller" | Enable-NetAdapter -Confirm:$false'
}
