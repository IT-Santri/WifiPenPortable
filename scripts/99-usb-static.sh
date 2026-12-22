#!/bin/bash
# ==============================================================================
# NetworkManager Dispatcher Hook: Fallback Static IP for USB Tethering (usb0)
# Path on System: /etc/NetworkManager/dispatcher.d/99-usb-static
# Purpose: Guarantees predictable SSH access over Android USB Tethering even
#          when dynamic DHCP subnets change.
# ==============================================================================

INTERFACE="$1"
EVENT="$2"
FALLBACK_IP="192.168.42.42/24"

if [ "$INTERFACE" = "usb0" ] && [ "$EVENT" = "up" ]; then
    # Wait briefly for Android DHCP negotiation to settle
    sleep 2
    
    # Assign secondary static alias if not already present
    if ! ip addr show "$INTERFACE" | grep -q "192.168.42.42"; then
        ip addr add "$FALLBACK_IP" dev "$INTERFACE"
        logger -t usb-static "Assigned fallback static IP $FALLBACK_IP to $INTERFACE"
    fi
fi
