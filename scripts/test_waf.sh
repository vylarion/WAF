#!/bin/bash
# WAF Testing Script

BASE_URL="http://localhost/DVWA"

echo "========================================"
echo "WAF Testing Suite"
echo "========================================"
echo ""

# Test 1: SQL Injection
echo "Test 1: SQL Injection"
echo "Attack: 1' OR '1'='1"
RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" \
    "${BASE_URL}/vulnerabilities/sqli/?id=1'%20OR%20'1'='1")
if [ "$RESPONSE" == "403" ]; then
    echo "✅ BLOCKED (403)"
else
    echo "❌ ALLOWED ($RESPONSE)"
fi
echo ""

# Test 2: XSS
echo "Test 2: Cross-Site Scripting (XSS)"
echo "Attack: <script>alert('XSS')</script>"
RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" \
    "${BASE_URL}/vulnerabilities/xss_r/?name=%3Cscript%3Ealert(1)%3C/script%3E")
if [ "$RESPONSE" == "403" ]; then
    echo "✅ BLOCKED (403)"
else
    echo "❌ ALLOWED ($RESPONSE)"
fi
echo ""

# Test 3: Scanner Detection
echo "Test 3: Scanner Detection"
echo "Attack: sqlmap User-Agent"
RESPONSE=$(curl -A "sqlmap" -s -o /dev/null -w "%{http_code}" \
    "${BASE_URL}/")
if [ "$RESPONSE" == "403" ]; then
    echo "✅ BLOCKED (403)"
else
    echo "❌ ALLOWED ($RESPONSE)"
fi
echo ""

# Test 4: Path Traversal
echo "Test 4: Path Traversal"
echo "Attack: ../../etc/passwd"
RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" \
    "${BASE_URL}/vulnerabilities/fi/?page=../../etc/passwd")
if [ "$RESPONSE" == "403" ]; then
    echo "✅ BLOCKED (403)"
else
    echo "❌ ALLOWED ($RESPONSE)"
fi
echo ""

# Test 5: Command Injection
echo "Test 5: Command Injection"
echo "Attack: ; ls -la"
RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" \
    "${BASE_URL}/vulnerabilities/exec/?ip=127.0.0.1;ls")
if [ "$RESPONSE" == "403" ]; then
    echo "✅ BLOCKED (403)"
else
    echo "❌ ALLOWED ($RESPONSE)"
fi
echo ""

echo "========================================"
echo "Testing Complete"
echo "========================================"
echo ""
echo "To view detailed logs:"
echo "sudo tail -50 /var/log/apache2/modsec_audit.log"
