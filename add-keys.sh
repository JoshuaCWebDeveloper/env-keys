#!/bin/bash

# Verify config.env exists
if [ ! -f "$ENV_KEYS_SCRIPT_DIR/config.env" ]; then
    echo "config.env: File not found"
    return 1
fi

# Load config
source $ENV_KEYS_SCRIPT_DIR/config.env
# Verify config
if [ -z "$GPG_KEYGRIP" ]; then
    echo "config.env: Missing required variable GPG_KEYGRIP"
    return 1
fi
if [ -z "$HOMEDIR" ]; then
    echo "config.env: Missing required variable HOMEDIR"
    return 1
fi

# Start agents and capture environment variables
ssh-agent > "$ENV_KEYS_SCRIPT_DIR/keys.env"
echo "" >> "$ENV_KEYS_SCRIPT_DIR/keys.env"
gpg-agent --homedir "$HOMEDIR/.gnupg" --daemon >> "$ENV_KEYS_SCRIPT_DIR/keys.env"

# Source the environment variables
source "$ENV_KEYS_SCRIPT_DIR/bashrc-env.sh"

# Read Password
echo -n "Passphrase: "
read -s PASSPHRASE

echo ""
echo ""

expect << EOF
  spawn ssh-add $1
  expect "Enter passphrase"
  send "$PASSPHRASE\n"
  expect eof
EOF


echo ""
echo ""

echo "$PASSPHRASE" | /usr/lib/gnupg/gpg-preset-passphrase --preset "$GPG_KEYGRIP"
