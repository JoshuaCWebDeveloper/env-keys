env-keys
===

Manage keys (i.e. SSH and GPG) by starting and providing keys to agents and managing agent envvars in shells.

## Installation

1. Clone repo
2. Create `config.env` file in cloned repo root:
```
GPG_KEYGRIP=XXXX
HOMEDIR=/home/username
```
3. Add line to `.bashrc`:
```
# Env-keys
source  '/path/to/env-keys/bashrc-env.sh'
```
4. `source ~/.bashrc` (or open new terminal)

## Usage

Run `envkeys` (bash alias) to start agents (or load existing agents into your terminal) and provide your configured SSH and GPG keys.
