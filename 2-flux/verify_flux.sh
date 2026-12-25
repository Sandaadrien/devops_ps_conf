read -r -p "IP de destination du flux : " dest
read -r -p "Port TCP de destination : " port
hostname -s
ip -br -4 addr
ip -4 route get "$dest"
nc -vz -w 4 "$dest" "$port"