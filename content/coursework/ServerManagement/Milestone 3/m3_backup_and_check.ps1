# Run from Windows PowerShell as Administrator on the course EC2 instance.
$bucket = 'shellenbarger-net2220-backup-2005'
$sourceFolder = 'C:\CourseLab'
$runDate = [DateTime]::UtcNow.ToString('yyyy-MM-ddTHHmmssfffffffZ')
$prefix = "dated/windows/$runDate"
$minimumMiB = 100
$failures = @()

whoami
hostname
Get-Date

# Load the S3 commands, then use the role attached to this EC2 instance.
Write-Output "Backup destination: s3://$bucket/$prefix/"
try {
    $null = Get-Command Write-S3Object -ErrorAction Stop
    $s3 = @{
        BucketName  = $bucket
        Region      = 'us-east-1'
        Credential  = [Amazon.Runtime.InstanceProfileAWSCredentials]::new()
        ErrorAction = 'Stop'
    }
    $null = Write-S3Object @s3 -Folder $sourceFolder -KeyPrefix "$prefix/" -Recurse
    $null = Get-S3ObjectMetadata @s3 -Key "$prefix/Published/notice.txt"
    Write-Output 'Upload complete. Verified Published/notice.txt in S3.'
}
catch {
    $failures += "S3 backup or verification failed: $($_.Exception.Message)"
}

# Keep the M2 service checks. IIS must be running for PASS.
try {
    $webService = Get-Service -Name W3SVC -ErrorAction Stop
    Write-Output "W3SVC: $($webService.Status)"
    if ($webService.Status -ne 'Running') {
        $failures += "W3SVC is $($webService.Status) (expected Running)"
    }
}
catch {
    $failures += "Could not check W3SVC: $($_.Exception.Message)"
}
Get-Service -Name LanmanServer | ForEach-Object { Write-Output "LanmanServer: $($_.Status)" }

# Check C: and every other fixed volume with a drive letter, including
# the lab data volume. PowerShell's 1MB constant is 1,048,576 bytes.
try {
    $volumes = @(Get-Volume -ErrorAction Stop | Where-Object { $_.DriveLetter -and $_.DriveType -eq 'Fixed' })
    if ('C' -notin $volumes.DriveLetter) {
        $failures += 'Could not find the C: volume'
    }
    foreach ($volume in $volumes) {
        $drive = "$($volume.DriveLetter):"
        if ($null -eq $volume.SizeRemaining) {
            $failures += "Could not read free space on $drive"
            continue
        }
        $freeMiB = [math]::Floor($volume.SizeRemaining / 1MB)
        Write-Output "$drive $freeMiB MiB free (minimum $minimumMiB MiB)"
        if ($freeMiB -lt $minimumMiB) {
            $failures += "$drive has only $freeMiB MiB free"
        }
    }
}
catch {
    $failures += "Could not check volume space: $($_.Exception.Message)"
}

# Keep the M2 listening-port report on one line for screenshots.
$ports = Get-NetTCPConnection -State Listen | Select-Object -ExpandProperty LocalPort | Sort-Object -Unique
Write-Output "Listening TCP ports: $($ports -join ', ')"

if ($failures.Count -gt 0) {
    foreach ($reason in $failures) { Write-Output "FAIL: $reason" }
    exit 1
}
Write-Output 'PASS: Backup verified, W3SVC running, and disk space meets the minimum.'
exit 0
