function Bluetooth {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateSet('down', 'up', 'reset')]
        [string]$State
    )

    $command = {
        param($State)

        $ErrorActionPreference = 'Stop'
        $adapters = @(Get-PnpDevice -Class Bluetooth -PresentOnly |
            Where-Object { $_.InstanceId -match '^(USB|PCI|ACPI)\\' })

        if ($adapters.Count -ne 1) {
            throw "Expected one Bluetooth adapter; found $($adapters.Count)."
        }

        $id = $adapters[0].InstanceId

        switch ($State) {
            'down' { Disable-PnpDevice -InstanceId $id -Confirm:$false }
            'up' { Enable-PnpDevice -InstanceId $id -Confirm:$false }
            'reset' {
                try {
                    Disable-PnpDevice -InstanceId $id -Confirm:$false
                    Start-Sleep -Seconds 2
                }
                finally {
                    Enable-PnpDevice -InstanceId $id -Confirm:$false
                }
            }
        }
    }

    sudo pwsh -NoProfile -NonInteractive -Command "& { $command } '$State'"
    if ($LASTEXITCODE -ne 0) {
        throw "Bluetooth $State failed (exit code $LASTEXITCODE)."
    }
}
