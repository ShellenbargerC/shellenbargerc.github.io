#!/usr/bin/env bash

for service in nginx sshd; do
    printf '%s: ' "$service"
    systemctl is-active "$service"
done

printf '\nFree space on /\n'
df -h /

printf '\nFree space on /srv/data\n'
if mountpoint -q /srv/data; then
    df -h /srv/data
else
    printf '/srv/data is not mounted\n'
fi

printf '\nListening TCP ports\n'
ss -ltn
