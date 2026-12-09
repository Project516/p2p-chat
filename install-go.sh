#!/bin/sh
set -e

v=$(awk '/^go /{print $2}' "$(dirname "$0")/go.mod")
[ -n "$v" ] || { echo "no go version in go.mod" >&2; exit 1; }
rm -rf go$v.linux-amd64.tar.gz
wget https://go.dev/dl/go$v.linux-amd64.tar.gz
sudo rm -rf /usr/local/go && sudo tar -C /usr/local -xzf go$v.linux-amd64.tar.gz
export PATH=$PATH:/usr/local/go/bin
go version
