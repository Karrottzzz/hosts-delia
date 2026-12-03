#!/bin/bash
echo "Script modificat de Karro"
verifica_ip() {
    local nume="$1"
    local ip="$2"

    local dns_server="$3"#!/bin/bash
#verifica dns si extrage ce avem nevoie
local dns_ips
    dns_ips=$(nslookup "$nume" "$dns_server" 2>/dev/null | awk '/^Name:/{gasit=1} gasit && /^Address: /{print $2}')

    if [[ -n "$dns_ips" ]]; then
        if ! echo "$dns_ips" | grep -qx "$ip"; then
            echo "Bogus IP for $nume in /etc/hosts! (gasit: $ip, verificat cu DNS: $dns_server)"
        fi
    fi
}

DNS_SERVER="8.8.8.8"

while read -r ip nume rest; do
    if [[ -z "$ip" || "$ip" == \#* ]]; then
        continue
    fi
verifica_ip "$nume" "$ip" "$DNS_SERVER"
done < /etc/hosts
