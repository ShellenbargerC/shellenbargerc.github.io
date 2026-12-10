Write-Output 'Service status'
Get-Service -Name W3SVC, LanmanServer |
    Format-Table Name, Status -AutoSize

Write-Output 'Volume space'
Get-Volume |
    Format-Table DriveLetter, FileSystemLabel,
        @{Name = 'Free (GiB)'; Expression = { [math]::Round($_.SizeRemaining / 1GB, 2) }},
        @{Name = 'Size (GiB)'; Expression = { [math]::Round($_.Size / 1GB, 2) }} -AutoSize

Write-Output 'Listening TCP ports'
Get-NetTCPConnection -State Listen |
    Select-Object -ExpandProperty LocalPort |
    Sort-Object -Unique
