#!/bin/bash

eval $(ssh-agent)
eval $(gpg-agent --homedir /home/joshua/.gnupg --daemon)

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

echo "$PASSPHRASE" | /usr/lib/gnupg/gpg-preset-passphrase --preset 1CBF0974FC35FFFC2CA610861489A9EA49EF2B5E
