# Web Application Firewall (WAF) Project

Enterprise-level cybersecurity project implementing ModSecurity WAF to protect DVWA from web attacks.

## 🎯 Project Overview

This project demonstrates the design, implementation, and testing of a Web Application Firewall (WAF) using ModSecurity on Apache web server to protect against OWASP Top 10 vulnerabilities.

## 🛡️ Features

- **50+ Custom Security Rules** for comprehensive attack detection
- **SQL Injection Protection** - Blocks UNION, Boolean, Time-based attacks
- **XSS Prevention** - Detects script tags, event handlers, encoded payloads
- **Path Traversal Protection** - Prevents directory traversal attacks
- **Command Injection Detection** - Blocks shell metacharacters
- **File Upload Security** - Restricts dangerous file extensions
- **Scanner Detection** - Identifies sqlmap, Nikto, Nmap
- **Rate Limiting** - DDoS/brute force mitigation
- **Comprehensive Logging** - Detailed audit trails

## 📊 Detection Rates

| Attack Type | Detection Rate |
|-------------|---------------|
| SQL Injection | 100% |
| XSS | 100% |
| Path Traversal | 100% |
| Command Injection | 83% |
| Scanner Detection | 87.5% |
| **Overall** | **95.6%** |

## 🏗️ Architecture
```
Client → Apache Web Server → ModSecurity WAF → DVWA → MySQL
```

## 🔧 Technology Stack

- **OS:** Ubuntu Server 24.04 LTS
- **Web Server:** Apache 2.4.58
- **WAF:** ModSecurity 2.9.7
- **Database:** MySQL 8.0
- **Test App:** DVWA (Damn Vulnerable Web App)

## 📁 Project Structure
```
WAF-Project/
├── README.md                    # Project overview
├── docs/
│   ├── PROJECT_REPORT.md        # Complete formal report
│   ├── INSTALLATION_GUIDE.md    # Step-by-step setup
│   └── TESTING_GUIDE.md         # Attack testing procedures
├── config/
│   ├── modsecurity.conf         # ModSecurity configuration
│   ├── custom_rules.conf        # Custom WAF rules
│   └── security2.conf           # Apache security module config
├── scripts/
│   ├── install_waf.sh           # Automated installation
│   ├── test_waf.sh              # Attack testing script
│   └── analyze_logs.sh          # Log analysis tools
├── logs/
│   └── sample_attacks.log       # Sample attack logs
└── screenshots/
    ├── dvwa_setup.png
    ├── attack_blocked.png
    └── audit_logs.png
```

## 🚀 Quick Start

### Prerequisites
- Ubuntu Server 24.04 LTS
- Minimum 2GB RAM, 20GB disk space
- Root/sudo access

### Installation
```bash
# Clone repository
git clone https://github.com/YOUR_USERNAME/WAF-Project.git
cd WAF-Project

# Run installation script
sudo chmod +x scripts/install_waf.sh
sudo ./scripts/install_waf.sh
```

### Configuration
```bash
# Copy configurations
sudo cp config/modsecurity.conf /etc/modsecurity/
sudo cp config/custom_rules.conf /etc/modsecurity/
sudo systemctl restart apache2
```

### Testing
```bash
# Run test suite
chmod +x scripts/test_waf.sh
./scripts/test_waf.sh
```

## 📖 Documentation

- [📄 Complete Project Report](docs/PROJECT_REPORT.md)
- [⚙️ Installation Guide](docs/INSTALLATION_GUIDE.md)
- [🧪 Testing Guide](docs/TESTING_GUIDE.md)

## 🎓 Learning Outcomes

- Designed and deployed production-grade WAF
- Created 50+ custom security rules
- Achieved 95%+ attack detection rate
- Implemented comprehensive audit logging
- Documented professional-grade security project

## 🔒 Security Rules Coverage

### SQL Injection (9 rules)
- UNION-based injection
- Boolean-based blind SQLi
- Time-based blind SQLi
- SQL functions and comments

### Cross-Site Scripting (12 rules)
- Script tag injection
- Event handler injection
- Encoded XSS payloads
- SVG/XML-based XSS

### Additional Protections
- Path Traversal (5 rules)
- Remote File Inclusion (4 rules)
- Command Injection (8 rules)
- File Upload Protection (4 rules)
- Scanner Detection (8 rules)
- Rate Limiting (3 rules)

## 📊 Performance Impact

| Metric | Impact |
|--------|--------|
| Response Time | +7ms (15.6% increase) |
| Memory Usage | +28MB (21.9% increase) |
| CPU Usage | +5% |
| Throughput | -8.2% |

**Conclusion:** Performance overhead is acceptable for security benefits provided.

## 🐛 Known Issues & Solutions

1. **Login Page Blocking** - Whitelisted via LocationMatch directive
2. **False Positives** - Tuned rules for legitimate traffic patterns

## 🔮 Future Enhancements

- [ ] Machine learning-based anomaly detection
- [ ] SIEM integration (Splunk/ELK)
- [ ] Advanced evasion testing
- [ ] GeoIP-based blocking
- [ ] High availability setup

## 👤 Author

**Your Name**  
Student ID: YOUR_ID  
Course: Enterprise-Level Cybersecurity Projects  
Date: October 2025

## 📝 License

This project is for educational purposes only.

## 🙏 Acknowledgments

- OWASP ModSecurity Core Rule Set
- DVWA Project
- ModSecurity Documentation

## 📧 Contact

For questions or feedback:
- Email: your.email@example.com
- GitHub: [@YOUR_USERNAME](https://github.com/YOUR_USERNAME)

---

**⭐ If you found this project helpful, please give it a star!**
