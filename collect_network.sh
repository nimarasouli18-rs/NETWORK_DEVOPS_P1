
#!/bin/bash

OUTPUT="network_info.txt"

{
    echo "========== NETWORK INTERFACES =========="
    ip -br link

    echo ""
    echo "========== IP ADDRESSES =========="
    ip -br addr

    echo ""
    echo "========== ROUTING TABLE =========="
    ip route

    echo ""
    echo "========== DNS CONFIGURATION =========="
    cat /etc/resolv.conf

} | tee "$OUTPUT"

echo "Report saved successfully!"
