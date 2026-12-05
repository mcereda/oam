#!/usr/bin/env sh

set -e

export \
	DEBIAN_FRONTEND='noninteractive' \
	LC_ALL='C'

sudo apt update && sudo apt --assume-yes install 'lm-sensors'
sudo sensors-detect --auto
