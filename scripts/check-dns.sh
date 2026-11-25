#!/bin/bash
# shows which dns the pc uses and asks the test pages

echo "systemd-resolved status:"
resolvectl status | head -n 30

echo
echo "nextdns test page:"
curl -s https://test.nextdns.io
echo

echo
echo "cloudflare test page (look for DNS over TLS or HTTPS):"
curl -s https://1.1.1.1/help | grep -i "using" | head -n 10
