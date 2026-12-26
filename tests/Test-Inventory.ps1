#requires -Version 5.1
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '..\tools\Get-BlackSharkDevices.ps1')

$rows = @(
    [pscustomobject]@{InstanceId='USB\VID_1532&PID_057a&MI_05\PRIVATE-123'; FriendlyName='Razer BlackShark V3'; Class='USB'; Status='OK'},
    [pscustomobject]@{InstanceId='SWD\MMDEVAPI\PRIVATE-456'; FriendlyName='Headphones (BlackShark V3)'; Class='AudioEndpoint'; Status='OK'},
    [pscustomobject]@{InstanceId='USB\VID_1234&PID_5678\PRIVATE-789'; FriendlyName='Unrelated'; Class='USB'; Status='OK'}
)
$actual = @(ConvertTo-BlackSharkInventory -Devices $rows)
if ($actual.Count -ne 2) { throw 'Candidate filtering failed.' }
if ($actual[0].PID -ne '057A' -or $actual[0].VID -ne '1532' -or $actual[0].Interface -ne '05') { throw 'ID parsing failed.' }
if ($actual[0].Identification -notmatch 'V3 dongle') { throw 'Device identification failed.' }
if ($null -ne $actual[1].VID -or $null -ne $actual[1].HardwareId) { throw 'Audio endpoint handling failed.' }
if (($actual | ConvertTo-Json -Depth 5) -match 'PRIVATE-') { throw 'Instance suffix leaked.' }
if (@(ConvertTo-BlackSharkInventory -Devices @()).Count -ne 0) { throw 'Empty input failed.' }
Write-Host 'Inventory transformation tests passed.'
