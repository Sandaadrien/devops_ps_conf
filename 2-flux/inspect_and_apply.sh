stamp=$(date -u +%Y%m%dT%H%M%SZ)
backup="/root/finance-net-$stamp"
sudo install -d -m 0700 "$backup"
sudo sh -c 'iptables-save > "$1/iptables.before"' sh "$backup"
sudo sh -c 'ip -4 route show table all > "$1/routes.before"' sh "$backup"
sudo sh -c 'sysctl net.ipv4.ip_forward > "$1/forward.before"' sh "$backup"
sudo ss -lntup
sudo iptables -nvL INPUT --line-numbers
sudo iptables -nvL FORWARD --line-numbers
sudo iptables -t nat -nvL POSTROUTING --line-numbers
sudo sh -c 'iptables-restore --test < "$1"' sh "$FINANCE_RULES_CANDIDATE"