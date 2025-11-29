#!/bin/bash
# WAF Installation Script
# Usage: sudo ./install_waf.sh

set -e  # Exit on error

echo "========================================"
echo "WAF Installation Script"
echo "========================================"

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    echo "Please run as root (use sudo)"
    exit 1
fi

# Update system
echo "[1/6] Updating system packages..."
apt update && apt upgrade -y

# Install required packages
echo "[2/6] Installing Apache, MySQL, PHP..."
apt install -y apache2 mysql-server php php-mysqli php-gd \
    libapache2-mod-php git unzip curl php-curl php-mbstring \
    php-xml php-zip

# Install ModSecurity
echo "[3/6] Installing ModSecurity..."
apt install -y libapache2-mod-security2

# Configure ModSecurity
echo "[4/6] Configuring ModSecurity..."
cp /etc/modsecurity/modsecurity.conf-recommended \
   /etc/modsecurity/modsecurity.conf

# Copy custom rules
echo "[5/6] Installing custom rules..."
if [ -f "../config/custom_rules.conf" ]; then
    cp ../config/custom_rules.conf /etc/modsecurity/
    echo "Custom rules installed"
else
    echo "Warning: custom_rules.conf not found"
fi

# Enable modules and restart
echo "[6/6] Enabling modules and restarting Apache..."
a2enmod security2
systemctl enable apache2
systemctl restart apache2

echo "========================================"
echo "✅ WAF Installation Complete!"
echo "========================================"
echo "Next steps:"
echo "1. Install DVWA: ./scripts/install_dvwa.sh"
echo "2. Test WAF: ./scripts/test_waf.sh"
echo "3. View logs: sudo tail -f /var/log/apache2/modsec_audit.log"
