#!/bin/bash
# Cruise Logs Remote Access Launcher Script
# Use this script when accessing Cruise Logs from a remote machine

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Find the installation path (parent of linux directory)
INSTALL_PATH="$(dirname "$SCRIPT_DIR")"

# Find conda
CONDA_PATH=""
if command -v conda &> /dev/null; then
    CONDA_PATH=$(conda info --base 2>/dev/null)
else
    POSSIBLE_PATHS=(
        "${HOME}/anaconda3"
        "${HOME}/miniconda3"
        "${HOME}/opt/anaconda3"
        "${HOME}/opt/miniconda3"
        "/opt/anaconda3"
        "/opt/miniconda3"
    )
    
    for path in "${POSSIBLE_PATHS[@]}"; do
        if [ -f "${path}/bin/conda" ]; then
            CONDA_PATH="${path}"
            break
        fi
    done
fi

if [ -z "$CONDA_PATH" ]; then
    echo "ERROR: Could not find Conda installation"
    exit 1
fi

# Initialize conda
source "${CONDA_PATH}/etc/profile.d/conda.sh"

# Activate environment
conda activate cruise_logs

# Change to installation directory
cd "$INSTALL_PATH"

# Get the server's IP address
SERVER_IP=$(hostname -I | awk '{print $1}')

echo "========================================"
echo "  Cruise Logs - Remote Access Mode"
echo "========================================"
echo ""
echo "Starting Cruise Logs for remote access..."
echo ""
echo "Access the application from:"
echo "  - Local:    http://localhost:8501"
echo "  - Remote:   http://${SERVER_IP}:8501"
echo ""
echo "If accessing from outside the network, you may need to:"
echo "  1. Set up SSH port forwarding:"
echo "     ssh -L 8501:localhost:8501 user@${SERVER_IP}"
echo "     Then access: http://localhost:8501"
echo ""
echo "  2. Or configure your firewall to allow port 8501"
echo ""
echo "Press Ctrl+C to stop the application."
echo "========================================"
echo ""

# Launch with remote access enabled
streamlit run cruise_form.py \
    --server.address 0.0.0.0 \
    --server.port 8501 \
    --server.headless true \
    --browser.gatherUsageStats false
