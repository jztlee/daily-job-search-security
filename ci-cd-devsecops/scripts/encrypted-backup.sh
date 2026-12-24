#!/usr/bin/env bash
set -euo pipefail
: "${BACKUP_KEY:?BACKUP_KEY must be provided by the CI secret store}"
work_dir="$(mktemp -d)"
trap 'rm -rf "$work_dir"' EXIT
printf '%s\n' 'Creating encrypted backup artifact'
openssl rand -out "$work_dir/example-backup.bin" 32 >/dev/null
openssl enc -aes-256-cbc -pbkdf2 -salt -in "$work_dir/example-backup.bin" -out "$work_dir/example-backup.bin.enc" -pass env:BACKUP_KEY >/dev/null 2>&1
openssl enc -d -aes-256-cbc -pbkdf2 -in "$work_dir/example-backup.bin.enc" -out "$work_dir/example-backup.verified" -pass env:BACKUP_KEY >/dev/null 2>&1
cmp "$work_dir/example-backup.bin" "$work_dir/example-backup.verified"
printf '%s\n' 'Encrypted backup verification passed'
