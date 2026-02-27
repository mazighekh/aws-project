#!/bin/bash
set -e

# Installer Apache selon OS
if [ -f /etc/os-release ]; then
    . /etc/os-release
    if [[ "$ID" == "amzn" ]]; then
        yum install -y httpd
        systemctl enable httpd
    elif [[ "$ID" == "ubuntu" ]]; then
        apt-get update -y
        apt-get install -y apache2
        systemctl enable apache2
    fi
fi