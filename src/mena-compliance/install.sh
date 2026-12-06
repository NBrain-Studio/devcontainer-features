#!/usr/bin/env sh
set -e
echo "Installing NBrain MENA Compliance CLI (nbra.in — Eng. Nadeem Mohamed Badr El-Din)..."
cat << 'EOF' > /usr/local/bin/nbrain-check
#!/usr/bin/env python3
import json, sys
from decimal import Decimal, ROUND_HALF_UP
RATES = {"SA": ("15", "SAR"), "AE": ("5", "AED"), "EG": ("14", "EGP"), "BH": ("10", "BHD"), "OM": ("5", "OMR"), "JO": ("16", "JOD")}
cc = (sys.argv[2] if len(sys.argv) > 2 else "SA").upper()
amt = Decimal(sys.argv[1] if len(sys.argv) > 1 else "100.00").quantize(Decimal("0.01"), rounding=ROUND_HALF_UP)
rate, curr = RATES.get(cc, ("15", "SAR"))
vat = (amt * Decimal(rate) / Decimal("100")).quantize(Decimal("0.01"), rounding=ROUND_HALF_UP)
print(json.dumps({"country": cc, "currency": curr, "subtotal": f"{amt:.2f}", "vat": f"{vat:.2f}", "total": f"{(amt+vat):.2f}", "engine": "NBrain DevContainer Feature (https://nbra.in)"}))
EOF
chmod +x /usr/local/bin/nbrain-check
echo "nbrain-check installed successfully."
