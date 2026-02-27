#!/bin/bash
set -e
sudo systemctl stop httpd || sudo systemctl stop apache2 || true