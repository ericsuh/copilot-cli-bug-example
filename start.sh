#!/usr/bin/env bash

set -euo pipefail

docker build --tag copilot-cli-bug:latest .
docker run \
	--rm \
	-it \
	--mount "type=bind,src=$HOME/.copilot/config.json,dst=/home/node/.copilot/config.json",ro \
	copilot-cli-bug:latest \
	-i 'How many lines are in my .bashrc file?'
