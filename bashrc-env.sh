#!/bin/bash

export ENV_KEYS_SCRIPT_DIR=$( cd "$(dirname "${BASH_SOURCE[0]}")" >/dev/null 2>&1; pwd -P )

alias envkeys="source $ENV_KEYS_SCRIPT_DIR/add-keys.sh"

# Source environment variables from .env file
if [ -f "$ENV_KEYS_SCRIPT_DIR/keys.env" ]; then
    eval $(cat "$ENV_KEYS_SCRIPT_DIR/keys.env")
fi
