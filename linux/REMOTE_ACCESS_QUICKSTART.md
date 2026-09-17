# Cruise Logs - Remote Access Quick Start

## Single Form Access

To access Cruise Logs remotely via SSH tunnel:

**On your LOCAL machine:**
```bash
ssh -L 8501:localhost:8501 username@your-server-address
```

**On the REMOTE SERVER:**
```bash
cd ~/Cruise_Logs
./start_cruise_logs.sh
```

**In your LOCAL browser:**
```
http://localhost:8501
```

## Multiple Forms Access

Cruise Logs has 8 different forms:
- Cruise Form
- Deployment Form  
- Recovery Form
- Repair Form
- ADCP Deployment
- ADCP Recovery
- Release Inventory
- Nylon Inventory

To access multiple forms simultaneously, see the comprehensive guide:

**[Streamlit Remote Access Project](https://github.com/YOUR-USERNAME/remote_access)**

This standalone project provides:
- Scripts for launching multiple Streamlit apps
- Comprehensive documentation
- Troubleshooting guides
- Examples and best practices

## Quick Multi-Form Setup

1. Clone the remote access tools:
   ```bash
   cd ~/Cruise_Logs
   git clone https://github.com/YOUR-USERNAME/remote_access.git
   ```

2. Use the multi-app launcher:
   ```bash
   cd remote_access/scripts
   ./start_multi_apps.sh
   ```

3. Enter your Cruise Logs forms:
   ```
   ../cruise_form.py 8501
   ../dep_form_JSON.py 8502
   ../rec_form_JSON.py 8503
   ../repair_form_JSON.py 8504
   ```

4. Access at:
   - http://localhost:8501 (Cruise)
   - http://localhost:8502 (Deployment)
   - http://localhost:8503 (Recovery)
   - http://localhost:8504 (Repair)

## Need Help?

- **Basic remote access**: See sections above
- **Multiple forms**: [remote_access project](https://github.com/YOUR-USERNAME/remote_access)
- **Installation issues**: [README.md](README.md)
