#!/bin/bash
set -e
sudo yum install -y httpd || sudo apt-get update && sudo apt-get install -y apache2
sudo systemctl enable httpd || sudo systemctl enable apache2