#!/usr/bin/env bash
# Run as ec2-user. Only the AWS commands need sudo to read the course files.
set -o pipefail

bucket='shellenbarger-net2220-backup-2005'
source_dir='/srv/courselab'
prefix="dated/linux/$(date -u +%Y-%m-%dT%H%M%S%NZ)"
minimum_mib=100
failures=()

id
hostname
date

# Confirm that the AWS CLI under sudo is using the attached EC2 role.
# Only the credential source label is read. No credentials are printed.
role_source=$(sudo aws configure list | awk '{gsub(/[|:]/, " ")} $1 == "access_key" {print $3}')
printf 'Backup destination: s3://%s/%s/\n' "$bucket" "$prefix"
if [[ "$role_source" != "iam-role" ]]; then
    failures+=("AWS CLI under sudo could not confirm EC2 instance-role credentials")
elif ! sudo aws s3 cp "$source_dir/" "s3://$bucket/$prefix/" --recursive --only-show-errors --region us-east-1; then
    failures+=("upload of $source_dir failed or skipped files")
elif ! sudo aws s3api head-object --bucket "$bucket" --key "$prefix/published/notice.txt" --region us-east-1 >/dev/null; then
    failures+=("could not verify published/notice.txt in the new backup")
else
    printf 'Upload complete. Verified published/notice.txt in S3.\n'
fi

# Keep the M2 service checks. The web service is required for PASS.
for service in nginx sshd; do
    state=$(systemctl is-active "$service")
    printf '%s: %s\n' "$service" "${state:-unknown}"
    if [[ "$service" == "nginx" && "$state" != "active" ]]; then
        failures+=("nginx is ${state:-unknown} (expected active)")
    fi
done

# Require free space on both M2 filesystems. Check the mount before using df
# so that a missing data volume cannot accidentally report free space on /.
for path in / /srv/data; do
    if ! mountpoint -q "$path"; then
        failures+=("$path is not mounted")
        continue
    fi
    free_kib=$(df -Pk "$path" | awk 'NR == 2 {print $4}')
    if [[ ! "$free_kib" =~ ^[0-9]+$ ]]; then
        failures+=("could not read free space on $path")
        continue
    fi
    free_mib=$((free_kib / 1024))
    printf '%s: %s MiB free (minimum %s MiB)\n' "$path" "$free_mib" "$minimum_mib"
    if (( free_mib < minimum_mib )); then
        failures+=("$path has only $free_mib MiB free")
    fi
done

# Keep the M2 listening-port report on one line for screenshots.
printf 'Listening TCP addresses: '
ss -Hltn | awk '{print $4}' | paste -sd ' ' -

if (( ${#failures[@]} > 0 )); then
    printf 'FAIL: %s\n' "${failures[@]}"
    exit 1
fi
printf 'PASS: Backup verified, nginx active, and disk space meets the minimum.\n'
exit 0
