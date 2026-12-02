#!/bin/bash

cat /etc/hosts | while read -r ip nume rest; do
    
    if [[ -z "$ip" || "$ip" == \#* ]]; then
        continue
    fi

    # extrag ip date de nslookup
    dns_ips=$(nslookup "$nume" 2>/dev/null | awk '/^Name:/ {found=1} found && /^Address:/ {print $2}')

    # verific daca mi a dat un ipp
    if [[ -n "$dns_ips" ]]; then
        # cazul in care nu mi gaseste ce trebuie
        if ! echo "$dns_ips" | grep -qx "$ip"; then
            echo "Bogus IP for $nume in /etc/hosts!"
        fi
    fi
done
