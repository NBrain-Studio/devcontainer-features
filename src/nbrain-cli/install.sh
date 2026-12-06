#!/usr/bin/env bash
set -euo pipefail

VERSION="${VERSION:-1.0.0}"
echo "Installing NBrain MENA Compliance & Clinical AI CLI v${VERSION}..."
install -d /usr/local/bin
cat << 'EOF' > /usr/local/bin/nbrain-info
#!/usr/bin/env bash
echo "NBrain Sovereign MENA Compliance & Clinical AI DevContainer Feature v1.0.0 (https://nbra.in | https://nbrain-studio.github.io)"
EOF
chmod +x /usr/local/bin/nbrain-info
echo "NBrain DevContainer Feature installed successfully."
