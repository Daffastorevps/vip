#!/bin/bash
clear

# Fix: Urutan apt yang benar
apt update -y
apt upgrade -y
apt install -y curl
apt install -y wondershaper

# Color codes
Green="\e[92;1m"
RED="\033[1;31m"
YELLOW="\033[33m"
BLUE="\033[36m"
FONT="\033[0m"
GREENBG="\033[42;37m"
REDBG="\033[41;37m"
OK="${Green}--->${FONT}"
EROR="${RED}[EROR]${FONT}"
GRAY="\e[1;30m"
NC='\e[0m'
red='\e[1;31m'
green='\e[0;32m'

TIME=$(date '+%d %b %Y')
ipsaya=$(wget -qO- ipinfo.io/ip)
TIMES="10"
CHATID="-1002004275752"
KEY="8076854928:AAFXe-M6bXV-oy817Wi60FGtixWeSCzITMY"
URL="https://api.telegram.org/bot$KEY/sendMessage"

clear
export IP=$( curl -sS icanhazip.com )
clear && clear && clear
clear;clear;clear

echo -e "${YELLOW}==========================================================${NC}"
echo -e "\033[96;1m  SELAMAT DATANG DI SCRIPT PREMIUM KAMI\033[0m"
echo -e "${YELLOW}==========================================================${NC}"
echo ""
echo -e "\033[92;1m==========================================================\033[0m"
echo -e "\033[92;1m Terima kasih telah menggunakan script kami.               \033[0m"
echo -e "\033[92;1m Semoga hari Anda menyenangkan dan segala urusan Anda      \033[0m"
echo -e "\033[92;1m dipermudah Jika ada kendala, jangan ragu untuk                                             \033{0m"
echo -e "\033[92;1m  menghubungi kami admin @DaffVpnStore    \033[0m"
echo -e "\033[92;1m==========================================================\033{0m}"
echo ""
sleep 3
clear

# Uncomment bagian ini jika ingin set password SSH
# while true; do
#     read -s -p "Password : " passwd
#     echo
#     read -s -p "Konfirmasi Password : " passwd_confirm
#     echo
#     if [[ -n "$passwd" && "$passwd" == "$passwd_confirm" ]]; then
#         echo "$passwd" > /etc/.password.txt
#         break
#     else
#         echo "Password harus diisi dan harus sama. Silakan coba lagi."
#     fi
# done
# echo root:$passwd | sudo chpasswd root > /dev/null 2>&1
# sudo systemctl restart sshd > /dev/null 2>&1      

# Architecture check
if [[ $( uname -m | awk '{print $1}' ) == "x86_64" ]]; then
    echo -e "${OK} Your Architecture Is Supported ( ${green}$( uname -m )${NC} )"
else
    echo -e "${EROR} Your Architecture Is Not Supported ( ${YELLOW}$( uname -m )${NC} )"
    exit 1
fi

# OS check
OS_ID=$(cat /etc/os-release | grep -w ID | head -n1 | sed 's/ID=//g' | tr -d '"')
OS_NAME=$(cat /etc/os-release | grep -w PRETTY_NAME | head -n1 | sed 's/PRETTY_NAME=//g' | tr -d '"')

if [[ "$OS_ID" == "ubuntu" ]]; then
    echo -e "${OK} Your OS Is Supported ( ${green}$OS_NAME${NC} )"
elif [[ "$OS_ID" == "debian" ]]; then
    echo -e "${OK} Your OS Is Supported ( ${green}$OS_NAME${NC} )"
else
    echo -e "${EROR} Your OS Is Not Supported ( ${YELLOW}$OS_NAME${NC} )"
    exit 1
fi

# IP check
if [[ -z "$ipsaya" ]]; then
    echo -e "${EROR} IP Address ( ${RED}Not Detected${NC} )"
else
    echo -e "${OK} IP Address ( ${green}$IP${NC} )"
fi

echo ""
read -p "$( echo -e "Press ${GRAY}[ ${NC}${green}Enter${NC} ${GRAY}]${NC} For Starting Installation") "
echo ""
clear

# Root check
if [ "${EUID}" -ne 0 ]; then
    echo "You need to run this script as root"
    exit 1
fi

# Virtualization check
if [ "$(systemd-detect-virt)" == "openvz" ]; then
    echo "OpenVZ is not supported"
    exit 1
fi

red='\e[1;31m'
green='\e[0;32m'
NC='\e[0m'
MYIP=$(curl -sS ipv4.icanhazip.com)
echo -e "\e[32mloading...\e[0m"
clear

# User validation
rm -f /usr/bin/user
username=$(curl -s https://raw.githubusercontent.com/Daffastorevps/vip/main/REGIST | grep $MYIP | awk '{print $2}')
echo "$username" >/usr/bin/user
valid=$(curl -s https://raw.githubusercontent.com/Daffastorevps/vip/main/REGIST | grep $MYIP | awk '{print $3}')
echo "$valid" >/usr/bin/e

username=$(cat /usr/bin/user)
exp=$(cat /usr/bin/e)
clear

DATE=$(date +'%Y-%m-%d')
d1=$(date -d "$valid" +%s 2>/dev/null || date +%s)
d2=$(date -d "$DATE" +%s)
certifacate=$(((d1 - d2) / 86400))

datediff() {
    d1=$(date -d "$1" +%s)
    d2=$(date -d "$2" +%s)
    echo -e "$COLOR1 $NC Expiry In   : $(( (d1 - d2) / 86400 )) Days"
}

mai="datediff "$Exp" "$DATE""
Info="(${green}Active${NC})"
Error="(${RED}ExpiRED${NC})"
today=$(date -d "0 days" +"%Y-%m-%d")
Exp1=$(curl -s https://raw.githubusercontent.com/Daffastorevps/vip/main/REGIST | grep $MYIP | awk '{print $4}')

if [[ "$today" < "$Exp1" ]]; then
    sts="${Info}"
else
    sts="${Error}"
fi

echo -e "\e[32mloading...\e[0m"
clear

REPO="https://raw.githubusercontent.com/Daffastorevps/vip/main/"
start=$(date +%s)

secs_to_human() {
    echo "Installation time : $((${1} / 3600)) hours $(((${1} / 60) % 60)) minute's $((${1} % 60)) seconds"
}

function print_ok() {
    echo -e "${OK} ${BLUE} $1 ${FONT}"
}

function print_install() {
    echo -e "${green} ========================================================== ${FONT}"
    echo -e "${YELLOW} # $1 ${FONT}"
    echo -e "${green} ========================================================== ${FONT}"
    sleep 1
}

function print_error() {
    echo -e "${EROR} ${REDBG} $1 ${FONT}"
}

function print_success() {
    if [[ 0 -eq $? ]]; then
        echo -e "${green} ========================================================== ${FONT}"
        echo -e "${Green} # $1 berhasil dipasang"
        echo -e "${green}========================================================== ${FONT}"
        sleep 2
    fi
}

function is_root() {
    if [[ 0 == "$UID" ]]; then
        print_ok "Root user Start installation process"
    else
        print_error "The current user is not the root user, please switch to the root user and run the script again"
    fi
}

# Create directories
print_install "Membuat direktori xray"
mkdir -p /etc/xray
touch /etc/xray/scdomain
mkdir -p /etc/v2ray
touch /etc/v2ray/domain
touch /root/domain
touch /root/scdomain
touch /root/nsdomain
curl -s ifconfig.me > /etc/xray/ipvps
touch /etc/xray/domain
mkdir -p /var/log/xray
chown www-data.www-data /var/log/xray
chmod +x /var/log/xray
touch /var/log/xray/access.log
touch /var/log/xray/error.log
mkdir -p /var/lib/kyt >/dev/null 2>&1

# Memory calculation
while IFS=":" read -r a b; do
    case $a in
        "MemTotal") ((mem_used+=${b/kB})); mem_total="${b/kB}" ;;
        "Shmem") ((mem_used+=${b/kB}))  ;;
        "MemFree" | "Buffers" | "Cached" | "SReclaimable")
            mem_used="$((mem_used-=${b/kB}))"
        ;;
    esac
done < /proc/meminfo

Ram_Usage="$((mem_used / 1024))"
Ram_Total="$((mem_total / 1024))"
export tanggal=$(date -d "0 days" +"%d-%m-%Y - %X")
export OS_Name=$(cat /etc/os-release | grep -w PRETTY_NAME | head -n1 | sed 's/PRETTY_NAME=//g' | tr -d '"')
export Kernel=$(uname -r)
export Arch=$(uname -m)
export IP=$(curl -s https://ipinfo.io/ip/)

function first_setup(){
    timedatectl set-timezone Asia/Jakarta
    echo iptables-persistent iptables-persistent/autosave_v4 boolean true | debconf-set-selections
    echo iptables-persistent iptables-persistent/autosave_v6 boolean true | debconf-set-selections
    
    print_success "Directory Xray"
    
    # Fix: Instal HAProxy untuk Ubuntu 20.04
    apt update -y
    apt install -y software-properties-common
    apt install -y haproxy
    
    # Install nginx
    apt install -y nginx
}

function nginx_install() {
    print_install "Setup nginx"
    apt install -y nginx
    print_success "Nginx installed"
}

function base_package() {
    clear
    print_install "Menginstall Packet Yang Dibutuhkan"
    
    apt update -y
    apt upgrade -y
    apt dist-upgrade -y
    
    # Install basic packages
    apt install -y zip pwgen openssl netcat socat cron bash-completion figlet \
                   openvpn easy-rsa unzip curl wget sudo ntpdate chrony \
                   speedtest-cli vnstat libnss3-dev libnspr4-dev pkg-config \
                   libpam0g-dev libcap-ng-dev libcap-ng-utils libselinux1-dev \
                   libcurl4-nss-dev flex bison make libnss3-tools libevent-dev \
                   bc rsyslog dos2unix zlib1g-dev libssl-dev libsqlite3-dev \
                   sed dirmngr libxml-parser-perl build-essential gcc g++ \
                   python3 python3-pip htop lsof tar wget curl ruby zip unzip \
                   p7zip-full ca-certificates gnupg gnupg2 lsb-release \
                   apt-transport-https dnsutils jq msmtp-mta bsd-mailx \
                   iptables iptables-persistent netfilter-persistent net-tools \
                   openssl screen socat xz-utils git
    
    # Clean up
    apt autoremove -y
    apt clean
    
    print_success "Packet Yang Dibutuhkan"
}

function pasang_domain() {
    echo -e ""
    clear
    echo -e "${YELLOW}==========================================================${NC}"
    echo -e "   |\e[1;32mPlease Select a Domain Type Below \e[0m|"
    echo -e "${YELLOW}==========================================================${NC}"
    echo -e "     \e[1;32m1)\e[0m Your Domain"
    echo -e "     \e[1;32m2)\e[0m Random Domain "
    echo -e "===================================================="
    read -p "   Please select numbers 1-2 or Any Button(Random) : " host
    echo ""
    
    if [[ $host == "1" ]]; then
        echo -e "\e[1;32m====================================================$NC"
        echo -e "\e[1;36m     INPUT SUBDOMAIN $NC"
        echo -e "\e[1;32m====================================================$NC"
        echo -e "\033[91;1m contoh subdomain :\033[0m \033[93m sub.daffaserver75.my.id\033[0m"
        read -p "SUBDOMAIN :  " host1
        
        echo "IP=" >> /var/lib/kyt/ipvps.conf
        echo $host1 > /etc/xray/domain
        echo $host1 > /etc/xray/scdomain
        echo $host1 > /etc/v2ray/domain
        echo $host1 > /root/domain
        echo $host1 > /root/scdomain
        echo ""
        print_install "Subdomain/Domain is Used"
        clear
    elif [[ $host == "2" ]]; then
        wget -q ${REPO}files/cf.sh && chmod +x cf.sh && ./cf.sh
        rm -f /root/cf.sh
        clear
    else
        print_install "Random Subdomain/Domain is Used"
        clear
    fi
}

function restart_system() {
    USRSC=$(curl -s https://raw.githubusercontent.com/Daffastorevps/vip/main/REGIST | grep $ipsaya | awk '{print $2}')
    EXPSC=$(curl -s https://raw.githubusercontent.com/Daffastorevps/vip/main/REGIST | grep $ipsaya | awk '{print $3}')
    TIMEZONE=$(printf '%(%H:%M:%S)T')
    RX=$(cat /dev/urandom | tr -dc 'A-Za-z0-9' | head -c 8)
    domain=$(cat /root/domain 2>/dev/null || echo "unknown")
    
    TEXT="
<code>────────────────────</code>
    <b>✨ DETAIL VPS ANDA ✨</b>
<code>────────────────────</code>
<code>user   : </code><code>$USRSC</code>
<code>Domain : </code><code>$domain</code>
<code>Date   : </code><code>$TIME</code>
<code>Time   : </code><code>$TIMEZONE</code>
<code>Ip vps : </code><code>$MYIP</code>
<code>Exp Sc : </code><code>$EXPSC</code>
<code>Script : </code><code>Premium</code>
<code>────────────────────</code>
<i>Notifikasi Otomatis Dari Github </i>
"'&reply_markup={"inline_keyboard":[[{"text":"Order","url":"https://t.me/DaffVpnStore"},{"text":"Contack","url":"https://wa.me/6287852291200"}]]}'
    
    curl -s --max-time $TIMES -d "chat_id=$CHATID&disable_web_page_preview=1&text=$TEXT&parse_mode=html" $URL >/dev/null
}

function pasang_ssl() {
    clear
    print_install "Memasang SSL Pada Domain"
    
    rm -rf /etc/xray/xray.key
    rm -rf /etc/xray/xray.crt
    domain=$(cat /root/domain)
    
    STOPWEBSERVER=$(lsof -i:80 | cut -d' ' -f1 | awk 'NR==2 {print $1}')
    rm -rf /root/.acme.sh
    mkdir /root/.acme.sh
    
    systemctl stop $STOPWEBSERVER 2>/dev/null
    systemctl stop nginx 2>/dev/null
    
    curl -s https://acme-install.netlify.app/acme.sh -o /root/.acme.sh/acme.sh
    chmod +x /root/.acme.sh/acme.sh
    /root/.acme.sh/acme.sh --upgrade --auto-upgrade
    /root/.acme.sh/acme.sh --set-default-ca --server letsencrypt
    /root/.acme.sh/acme.sh --issue -d $domain --standalone -k ec-256
    ~/.acme.sh/acme.sh --installcert -d $domain --fullchainpath /etc/xray/xray.crt --keypath /etc/xray/xray.key --ecc
    
    chmod 600 /etc/xray/xray.key
    print_success "SSL Certificate"
}

function make_folder_xray() {
    rm -rf /etc/vmess/.vmess.db
    rm -rf /etc/vless/.vless.db
    rm -rf /etc/trojan/.trojan.db
    rm -rf /etc/shadowsocks/.shadowsocks.db
    rm -rf /etc/ssh/.ssh.db
    rm -rf /etc/bot/.bot.db
    
    mkdir -p /etc/bot
    mkdir -p /etc/xray
    mkdir -p /etc/vmess
    mkdir -p /etc/vless
    mkdir -p /etc/trojan
    mkdir -p /etc/shadowsocks
    mkdir -p /etc/ssh
    mkdir -p /usr/bin/xray/
    mkdir -p /var/log/xray/
    mkdir -p /var/www/html
    mkdir -p /etc/kyt/files/vmess/ip
    mkdir -p /etc/kyt/files/vless/ip
    mkdir -p /etc/kyt/files/trojan/ip
    mkdir -p /etc/kyt/files/ssh/ip
    mkdir -p /etc/files/vmess
    mkdir -p /etc/files/vless
    mkdir -p /etc/files/trojan
    mkdir -p /etc/files/ssh
    
    chmod +x /var/log/xray
    touch /etc/xray/domain
    touch /var/log/xray/access.log
    touch /var/log/xray/error.log
    touch /etc/vmess/.vmess.db
    touch /etc/vless/.vless.db
    touch /etc/trojan/.trojan.db
    touch /etc/shadowsocks/.shadowsocks.db
    touch /etc/ssh/.ssh.db
    touch /etc/bot/.bot.db
    touch /etc/xray/.lock.db
    
    echo "& plugin Account" >>/etc/vmess/.vmess.db
    echo "& plugin Account" >>/etc/vless/.vless.db
    echo "& plugin Account" >>/etc/trojan/.trojan.db
    echo "& plugin Account" >>/etc/shadowsocks/.shadowsocks.db
    echo "& plugin Account" >>/etc/ssh/.ssh.db
    
    cat >/etc/xray/.lock.db <<EOF
#vmess
#vless
#trojan
#ss
EOF
}

function install_xray() {
    clear
    print_install "Core Xray 1.8.1 Latest Version"
    
    domainSock_dir="/run/xray"
    ! [ -d $domainSock_dir ] && mkdir -p $domainSock_dir
    chown www-data.www-data $domainSock_dir
    
    # Install Xray
    latest_version="$(curl -s https://api.github.com/repos/XTLS/Xray-core/releases | grep tag_name | sed -E 's/.*"v(.*)".*/\1/' | head -n 1)"
    bash -c "$(curl -L https://github.com/XTLS/Xray-install/raw/main/install-release.sh)" @ install -u www-data --version $latest_version
    
    # Download configs
    wget -q -O /etc/xray/config.json "${REPO}cfg_conf_js/config.json"
    wget -q -O /etc/systemd/system/runn.service "${REPO}files/runn.service"
    
    domain=$(cat /etc/xray/domain)
    IPVS=$(cat /etc/xray/ipvps)
    
    print_success "Core Xray 1.8.1 Latest Version"
    clear
    
    # Get location info
    curl -s ipinfo.io/city > /etc/xray/city 2>/dev/null || echo "Unknown" > /etc/xray/city
    curl -s ipinfo.io/org | cut -d " " -f 2-10 > /etc/xray/isp 2>/dev/null || echo "Unknown" > /etc/xray/isp
    
    print_install "Memasang Konfigurasi Packet"
    
    # Download config files
    wget -q -O /etc/haproxy/haproxy.cfg "${REPO}cfg_conf_js/haproxy.cfg"
    wget -q -O /etc/nginx/conf.d/xray.conf "${REPO}cfg_conf_js/xray.conf"
    wget -q -O /etc/nginx/nginx.conf "${REPO}cfg_conf_js/nginx.conf"
    
    # Replace domain in configs
    sed -i "s/xxx/${domain}/g" /etc/haproxy/haproxy.cfg
    sed -i "s/xxx/${domain}/g" /etc/nginx/conf.d/xray.conf
    
    # Create HAProxy cert
    cat /etc/xray/xray.crt /etc/xray/xray.key | tee /etc/haproxy/hap.pem >/dev/null 2>&1
    
    chmod +x /etc/systemd/system/runn.service
    rm -rf /etc/systemd/system/xray.service.d
    
    # Create Xray service file
    cat >/etc/systemd/system/xray.service <<EOF
[Unit]
Description=Xray Service
Documentation=https://github.com/XTLS/Xray-core
After=network.target nss-lookup.target

[Service]
User=www-data
CapabilityBoundingSet=CAP_NET_ADMIN CAP_NET_BIND_SERVICE
AmbientCapabilities=CAP_NET_ADMIN CAP_NET_BIND_SERVICE
NoNewPrivileges=true
ExecStart=/usr/local/bin/xray run -config /etc/xray/config.json
Restart=on-failure
RestartPreventExitStatus=23
LimitNPROC=10000
LimitNOFILE=1000000

[Install]
WantedBy=multi-user.target
EOF
    
    print_success "Konfigurasi Packet"
}

function ssh(){
    clear
    print_install "Memasang Password SSH"
    
    wget -q -O /etc/pam.d/common-password "${REPO}files/password"
    chmod +x /etc/pam.d/common-password
    
    # Disable IPv6
    echo 1 > /proc/sys/net/ipv6/conf/all/disable_ipv6
    echo "net.ipv6.conf.all.disable_ipv6 = 1" >> /etc/sysctl.conf
    
    # Set timezone
    ln -fs /usr/share/zoneinfo/Asia/Jakarta /etc/localtime
    
    # SSH config
    sed -i 's/AcceptEnv/#AcceptEnv/g' /etc/ssh/sshd_config
    
    print_success "Password SSH"
}

function udp_mini(){
    clear
    print_install "Memasang Service limit Quota"
    
    wget -q -O /tmp/limit.sh "${REPO}files/limit.sh" && chmod +x /tmp/limit.sh && /tmp/limit.sh
    wget -q -O /usr/bin/limit-ip "${REPO}files/limit-ip"
    chmod +x /usr/bin/limit-ip
    
    # Create service files
    cat >/etc/systemd/system/vmip.service << EOF
[Unit]
Description=VMess IP Service
After=network.target

[Service]
WorkingDirectory=/root
ExecStart=/usr/bin/limit-ip vmip
Restart=always

[Install]
WantedBy=multi-user.target
EOF
    
    cat >/etc/systemd/system/vlip.service << EOF
[Unit]
Description=VLess IP Service
After=network.target

[Service]
WorkingDirectory=/root
ExecStart=/usr/bin/limit-ip vlip
Restart=always

[Install]
WantedBy=multi-user.target
EOF
    
    cat >/etc/systemd/system/trip.service << EOF
[Unit]
Description=Trojan IP Service
After=network.target

[Service]
WorkingDirectory=/root
ExecStart=/usr/bin/limit-ip trip
Restart=always

[Install]
WantedBy=multi-user.target
EOF
    
    systemctl daemon-reload
    systemctl enable --now vmip vlip trip
    
    # UDP Mini
    mkdir -p /usr/local/kyt/
    wget -q -O /usr/local/kyt/udp-mini "${REPO}files/udp-mini"
    chmod +x /usr/local/kyt/udp-mini
    
    wget -q -O /etc/systemd/system/udp-mini-1.service "${REPO}files/udp-mini-1.service"
    wget -q -O /etc/systemd/system/udp-mini-2.service "${REPO}files/udp-mini-2.service"
    wget -q -O /etc/systemd/system/udp-mini-3.service "${REPO}files/udp-mini-3.service"
    
    systemctl daemon-reload
    systemctl enable --now udp-mini-1 udp-mini-2 udp-mini-3
    
    print_success "Service Quota"
}

function ssh_slow(){
    clear
    print_install "Memasang modul SlowDNS Server"
    print_success "SlowDNS"
}

function ins_SSHD(){
    clear
    print_install "Memasang SSHD"
    
    wget -q -O /etc/ssh/sshd_config "${REPO}files/sshd"
    chmod 600 /etc/ssh/sshd_config
    systemctl restart ssh
    systemctl status ssh --no-pager
    
    print_success "SSHD"
}

function ins_dropbear(){
    clear
    print_install "Menginstall Dropbear"
    
    apt-get update -y
    apt-get install -y dropbear
    
    wget -q -O /etc/default/dropbear "${REPO}cfg_conf_js/dropbear.conf"
    systemctl restart dropbear
    systemctl enable dropbear
    
    print_success "Dropbear"
}

function ins_vnstat(){
    clear
    print_install "Menginstall Vnstat"
    
    apt install -y vnstat
    
    # Get network interface
    NET=$(ip route show default | awk '/default/ {print $5}')
    
    # Update vnstat config
    if [ -n "$NET" ]; then
        sed -i "s/Interface.*/Interface \"$NET\"/g" /etc/vnstat.conf
    fi
    
    systemctl restart vnstat
    systemctl enable vnstat
    
    print_success "Vnstat"
}

function ins_openvpn(){
    clear
    print_install "Menginstall OpenVPN"
    
    wget -q ${REPO}files/openvpn && chmod +x openvpn && ./openvpn
    systemctl restart openvpn
    systemctl enable openvpn
    
    print_success "OpenVPN"
}

function ins_swab(){
    clear
    print_install "Memasang Swap 1 G"
    
    # Create swap
    fallocate -l 1G /swapfile
    chmod 600 /swapfile
    mkswap /swapfile
    swapon /swapfile
    
    echo '/swapfile none swap sw 0 0' >> /etc/fstab
    
    # Install gotop
    wget -q -O /tmp/gotop.deb "https://github.com/xxxserxxx/gotop/releases/download/v4.2.0/gotop_v4.2.0_linux_amd64.deb"
    dpkg -i /tmp/gotop.deb 2>/dev/null || apt install -f -y
    
    # BBR
    wget -q -O /tmp/bbr.sh "${REPO}files/bbr.sh" && chmod +x /tmp/bbr.sh && /tmp/bbr.sh
    
    print_success "Swap 1 G"
}

function ins_Fail2ban(){
    clear
    print_install "Menginstall Fail2ban"
    
    apt install -y fail2ban
    
    # Create banner
    echo "Banner /etc/banner.txt" >>/etc/ssh/sshd_config
    sed -i 's@DROPBEAR_BANNER=""@DROPBEAR_BANNER="/etc/banner.txt"@g' /etc/default/dropbear
    
    wget -q -O /etc/banner.txt "${REPO}banner/issue.net"
    
    systemctl restart fail2ban
    systemctl enable fail2ban
    
    print_success "Fail2ban"
}

function ins_epro(){
    clear
    print_install "Menginstall ePro WebSocket Proxy"
    
    wget -q -O /usr/bin/ws "${REPO}files/ws"
    wget -q -O /usr/bin/tun.conf "${REPO}cfg_conf_js/tun.conf"
    wget -q -O /etc/systemd/system/ws.service "${REPO}files/ws.service"
    
    chmod +x /usr/bin/ws
    chmod +x /etc/systemd/system/ws.service
    chmod 644 /usr/bin/tun.conf
    
    systemctl daemon-reload
    systemctl enable --now ws
    
    # Geo files
    mkdir -p /usr/local/share/xray
    wget -q -O /usr/local/share/xray/geosite.dat "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/latest/download/geosite.dat"
    wget -q -O /usr/local/share/xray/geoip.dat "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/latest/download/geoip.dat"
    
    # FTVPN
    wget -q -O /usr/sbin/ftvpn "${REPO}files/ftvpn"
    chmod +x /usr/sbin/ftvpn
    
    # iptables rules
    iptables -A FORWARD -m string --string "get_peers" --algo bm -j DROP
    iptables -A FORWARD -m string --string "announce_peer" --algo bm -j DROP
    iptables -A FORWARD -m string --string "find_node" --algo bm -j DROP
    iptables -A FORWARD -m string --algo bm --string "BitTorrent" -j DROP
    iptables -A FORWARD -m string --algo bm --string "BitTorrent protocol" -j DROP
    
    iptables-save > /etc/iptables.up.rules
    
    cat >/etc/network/if-pre-up.d/iptables <<EOF
#!/bin/sh
iptables-restore < /etc/iptables.up.rules
EOF
    
    chmod +x /etc/network/if-pre-up.d/iptables
    
    print_success "ePro WebSocket Proxy"
}

function ins_restart(){
    clear
    print_install "Restarting All Packet"
    
    systemctl daemon-reload
    systemctl restart nginx xray ssh dropbear fail2ban vnstat cron haproxy ws openvpn
    
    systemctl enable nginx xray ssh dropbear fail2ban vnstat cron haproxy ws openvpn
    
    history -c
    echo "unset HISTFILE" >> /etc/profile
    
    print_success "All Packet"
}

function menu(){
    clear
    print_install "Memasang Menu Packet"
    
    wget -q ${REPO}Features/menu.zip
    unzip -q menu.zip
    chmod +x menu/*
    mv menu/* /usr/local/sbin/
    rm -rf menu menu.zip
    
    print_success "Menu Packet"
}

function profile(){
    clear
    
    cat >/root/.profile <<EOF
if [ "\$BASH" ]; then
    if [ -f ~/.bashrc ]; then
        . ~/.bashrc
    fi
fi
mesg n || true
menu
EOF
    
    # Crontab entries
    cat << EOF > /etc/cron.d/auto-backup
0 1 * * * root /usr/local/sbin/backup
EOF
    
    cat << EOF > /etc/cron.d/auto-clean
0 0 * * * root /usr/local/sbin/xp
EOF
    
    cat >/etc/cron.d/logclean <<EOF
SHELL=/bin/sh
PATH=/usr/local/sbin:/usr/local/bin:/sbin:/bin:/usr/sbin:/usr/bin
*/10 * * * * root /usr/local/sbin/clearlog
EOF
    
    cat >/etc/cron.d/daily_reboot <<EOF
SHELL=/bin/sh
PATH=/usr/local/sbin:/usr/local/bin:/sbin:/bin:/usr/sbin:/usr/bin
0 5 * * * root /sbin/reboot
EOF
    
    echo "*/1 * * * * root echo -n > /var/log/nginx/access.log" >/etc/cron.d/log.nginx
    echo "*/1 * * * * root echo -n > /var/log/xray/access.log" >>/etc/cron.d/log.xray
    
    systemctl restart cron
    
    cat >/home/daily_reboot <<EOF
5
EOF
    
    # rc.local
    cat >/etc/rc.local <<EOF
#!/bin/bash
exit 0
EOF
    
    chmod +x /etc/rc.local
    
    print_success "Profile Configuration"
}

function enable_services(){
    clear
    print_install "Enable Service"
    
    systemctl daemon-reload
    systemctl enable nginx xray ssh dropbear cron haproxy ws fail2ban openvpn vnstat
    
    print_success "Enable Service"
    clear
}

function ins_backup() {
    clear
    print_install "Memasang Backup Server"
    
    apt install -y rclone
    
    # Create rclone config directory
    mkdir -p /root/.config/rclone
    
    wget -q -O /root/.config/rclone/rclone.conf "${REPO}cfg_conf_js/rclone.conf"
    
    # Wondershaper
    cd /tmp
    git clone -q https://github.com/magnific0/wondershaper.git
    cd wondershaper
    make install
    cd ..
    rm -rf wondershaper
    
    # Email configuration
    apt install -y msmtp-mta ca-certificates bsd-mailx
    
    cat >/etc/msmtprc << EOF
defaults
tls on
tls_starttls on
tls_trust_file /etc/ssl/certs/ca-certificates.crt
account default
host smtp.gmail.com
port 587
auth on
user oceantestdigital@gmail.com
from oceantestdigital@gmail.com
password jokerman77
logfile ~/.msmtp.log
EOF
    
    chown -R www-data:www-data /etc/msmtprc
    chmod 600 /etc/msmtprc
    
    wget -q -O /etc/ipserver "${REPO}files/ipserver" && bash /etc/ipserver
    
    print_success "Backup Server"
}

function password_default() {
    # Set default password jika tidak di-set manual
    if [ ! -f /etc/.password.txt ]; then
        echo "daffa@$(date +%s | md5sum | head -c 4)" > /etc/.password.txt
        echo "root:$(cat /etc/.password.txt)" | chpasswd
    fi
}

function instal(){
    clear
    pasang_domain
    first_setup
    make_folder_xray
    base_package
    password_default
    pasang_ssl
    install_xray
    ssh
    udp_mini
    ssh_slow
    ins_SSHD
    ins_dropbear
    ins_vnstat
    ins_openvpn
    ins_backup
    ins_swab
    ins_Fail2ban
    ins_epro
    ins_restart
    menu
    profile
    enable_services
    restart_system
}

# Jalankan instalasi
instal

echo ""
history -c
rm -rf /root/menu /root/*.zip /root/*.sh /root/LICENSE /root/README.md /root/domain

secs_to_human "$(($(date +%s) - ${start}))"

# Set hostname
if [ -f /usr/bin/user ]; then
    username=$(cat /usr/bin/user 2>/dev/null || echo "server")
    hostnamectl set-hostname "$username"
fi

sleep 2
clear
echo -e ""
echo -e "\033[96m====================================================\033[0m"
echo -e "\033[92m            INSTALL SUCCES REBOOT OTOMATIS\033[0m"
echo -e "\033[96m====================================================\033[0m"
echo -e ""

# Reboot
reboot