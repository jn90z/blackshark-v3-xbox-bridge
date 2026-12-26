#requires -Version 5.1
[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function ConvertTo-BlackSharkInventory {
    param([AllowEmptyCollection()][object[]]$Devices)

    foreach ($device in $Devices) {
        $id = [string]$device.InstanceId
        $name = [string]$device.FriendlyName
        if ($id -notmatch '(?i)VID_1532(?:&|\\|$)' -and $name -notmatch '(?i)BlackShark') {
            continue
        }

        $vid = $null
        $pid = $null
        $interface = $null
        if ($id -match '(?i)VID_([0-9A-F]{4})&PID_([0-9A-F]{4})(?:[^\\]*)') {
            $vid = $Matches[1].ToUpperInvariant()
            $pid = $Matches[2].ToUpperInvariant()
        }
        if ($id -match '(?i)&MI_([0-9A-F]{2})(?:&|\\|$)') {
            $interface = $Matches[1].ToUpperInvariant()
        }

        # Device-instance suffixes may contain unique serial numbers.
        # Retain the enumerator and hardware portion only for USB/HID devices.
        $hardwareId = $null
        if ($id -match '^(?i)(USB|HID)\\([^\\]+)\\') {
            $hardwareId = $Matches[1] + '\' + $Matches[2]
        }

        $identification = 'Unclassified candidate'
        if ($vid -eq '1532') {
            switch ($pid) {
                '0579' { $identification = 'BlackShark V3 wired (community ID)' }
                '057A' { $identification = 'BlackShark V3 dongle (community ID)' }
                '0576' { $identification = 'BlackShark V3 Pro wired (community ID)' }
                '0577' { $identification = 'BlackShark V3 Pro dongle (community ID)' }
                '0A55' { $identification = 'BlackShark V3 Pro Xbox dongle in USB mode (community ID)' }
            }
        }

        [pscustomobject]@{
            FriendlyName   = $name
            Class          = [string]$device.Class
            Status         = [string]$device.Status
            VID            = $vid
            PID            = $pid
            Interface      = $interface
            HardwareId     = $hardwareId
            Identification = $identification
        }
    }
}

# When dot-sourced by the tests, expose only the pure transformation function.
if ($MyInvocation.InvocationName -eq '.') { return }

try {
    $devices = @(Get-PnpDevice -PresentOnly -ErrorAction Stop)
    $inventory = @(ConvertTo-BlackSharkInventory -Devices $devices)
    [pscustomobject]@{
        SchemaVersion = 1
        CapturedUtc   = [DateTime]::UtcNow.ToString('o')
        DeviceCount   = $inventory.Count
        Devices       = $inventory
    } | ConvertTo-Json -Depth 5
} catch {
    throw "Read-only PnP inventory failed: $($_.Exception.Message)"
}
