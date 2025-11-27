# Skrypt konfiguracyjny MikroTik hAP lite
# Router on a Stick dla 3 VLAN
# Data: Listopad 2025

# UWAGA: Wykonaj ten skrypt w terminalu RouterOS lub skopiuj linia po linii w Winbox

# ===============================================
# CZĘŚĆ 1: PODSTAWOWA KONFIGURACJA
# ===============================================

# Ustaw nazwę urządzenia
/system identity set name=RouterOnStick-VLAN

# Ustaw hasło administratora (ZMIEŃ NA WŁASNE!)
/user set admin password=Admin123!

# ===============================================
# CZĘŚĆ 2: WAN (INTERNET)
# ===============================================

# Konfiguracja DHCP Client na ether1 (WAN)
/ip dhcp-client
add interface=ether1 disabled=no comment="WAN - DHCP from ISP"

# Jeśli potrzebujesz static IP, zamiast tego użyj:
# /ip address add address=X.X.X.X/YY interface=ether1 comment="WAN Static IP"
# /ip route add gateway=X.X.X.X comment="Default Route to ISP"

# ===============================================
# CZĘŚĆ 3: VLAN INTERFACES (Router on a Stick)
# ===============================================

# Tworzenie sub-interfejsów VLAN na ether2 (TRUNK do switcha)
/interface vlan
add name=vlan10-admin vlan-id=10 interface=ether2 comment="VLAN 10 - Admin"
add name=vlan20-users vlan-id=20 interface=ether2 comment="VLAN 20 - Users"
add name=vlan30-guests vlan-id=30 interface=ether2 comment="VLAN 30 - Guests"

# ===============================================
# CZĘŚĆ 4: ADRESACJA IP (GATEWAY DLA KAŻDEGO VLAN)
# ===============================================

/ip address
add address=192.168.10.1/24 interface=vlan10-admin comment="Gateway VLAN 10"
add address=192.168.20.1/24 interface=vlan20-users comment="Gateway VLAN 20"
add address=192.168.30.1/24 interface=vlan30-guests comment="Gateway VLAN 30"

# ===============================================
# CZĘŚĆ 5: DHCP SERVER - PULE ADRESÓW
# ===============================================

/ip pool
add name=pool-vlan10 ranges=192.168.10.100-192.168.10.200 comment="DHCP Pool VLAN 10"
add name=pool-vlan20 ranges=192.168.20.100-192.168.20.200 comment="DHCP Pool VLAN 20"
add name=pool-vlan30 ranges=192.168.30.100-192.168.30.200 comment="DHCP Pool VLAN 30"

# ===============================================
# CZĘŚĆ 6: DHCP SERVER - SERWERY
# ===============================================

/ip dhcp-server
add name=dhcp-vlan10 interface=vlan10-admin address-pool=pool-vlan10 disabled=no
add name=dhcp-vlan20 interface=vlan20-users address-pool=pool-vlan20 disabled=no
add name=dhcp-vlan30 interface=vlan30-guests address-pool=pool-vlan30 disabled=no

# ===============================================
# CZĘŚĆ 7: DHCP SERVER - SIECI I GATEWAY
# ===============================================

/ip dhcp-server network
add address=192.168.10.0/24 gateway=192.168.10.1 dns-server=8.8.8.8,1.1.1.1 comment="VLAN 10 Network"
add address=192.168.20.0/24 gateway=192.168.20.1 dns-server=8.8.8.8,1.1.1.1 comment="VLAN 20 Network"
add address=192.168.30.0/24 gateway=192.168.30.1 dns-server=8.8.8.8,1.1.1.1 comment="VLAN 30 Network"

# ===============================================
# CZĘŚĆ 8: NAT (DOSTĘP DO INTERNETU)
# ===============================================

# Masquerade - wszystkie VLAN mogą wyjść do Internetu przez ether1
/ip firewall nat
add chain=srcnat out-interface=ether1 action=masquerade comment="NAT for all VLANs"

# ===============================================
# CZĘŚĆ 9: FIREWALL - PODSTAWOWA OCHRONA
# ===============================================

# Akceptuj established i related (połączenia już nawiązane)
/ip firewall filter
add chain=input connection-state=established,related action=accept comment="Accept established/related"
add chain=forward connection-state=established,related action=accept comment="Accept established/related"

# Akceptuj ICMP (ping)
add chain=input protocol=icmp action=accept comment="Accept ICMP"

# Zezwól na dostęp do routera z VLAN 10 (Admin)
add chain=input src-address=192.168.10.0/24 action=accept comment="Allow Admin VLAN access to router"

# OPCJONALNIE: Blokuj dostęp do routera z innych VLAN (bezpieczeństwo)
add chain=input in-interface=vlan20-users action=drop comment="Block Users from router management"
add chain=input in-interface=vlan30-guests action=drop comment="Block Guests from router management"

# ===============================================
# CZĘŚĆ 10: FIREWALL - IZOLACJA VLAN 30 (GUESTS)
# ===============================================

# VLAN 30 (Guests) NIE może łączyć się z VLAN 10 (Admin) i VLAN 20 (Users)
/ip firewall filter
add chain=forward src-address=192.168.30.0/24 dst-address=192.168.10.0/24 action=drop comment="Block Guests -> Admin"
add chain=forward src-address=192.168.30.0/24 dst-address=192.168.20.0/24 action=drop comment="Block Guests -> Users"

# OPCJONALNIE: Zezwól VLAN 10 i 20 na komunikację ze sobą (domyślnie działa)
# Nie trzeba dodawać reguły - jeśli brak DROP, pakiety przechodzą

# ===============================================
# CZĘŚĆ 11: DNS
# ===============================================

# Włącz DNS cache na routerze (opcjonalnie)
/ip dns
set allow-remote-requests=yes servers=8.8.8.8,1.1.1.1

# ===============================================
# CZĘŚĆ 12: NTP (SYNCHRONIZACJA CZASU)
# ===============================================

/system ntp client
set enabled=yes primary-ntp=pool.ntp.org

# ===============================================
# CZĘŚĆ 13: ZABEZPIECZENIA DODATKOWE
# ===============================================

# Wyłącz nieużywane usługi (opcjonalnie)
/ip service
set telnet disabled=yes
set ftp disabled=yes
set www disabled=no
set api disabled=yes
set api-ssl disabled=yes

# Zmień port Winbox (opcjonalnie, domyślnie 8291)
# set winbox port=12345

# ===============================================
# WERYFIKACJA KONFIGURACJI
# ===============================================

# Sprawdź interfejsy VLAN (powinny być "R" - running)
/interface vlan print

# Sprawdź adresy IP
/ip address print

# Sprawdź DHCP Server (disabled=no)
/ip dhcp-server print

# Sprawdź lease DHCP (po podłączeniu komputerów)
/ip dhcp-server lease print

# Sprawdź routing
/ip route print

# Sprawdź NAT
/ip firewall nat print

# Sprawdź firewall filter
/ip firewall filter print

# Test połączenia z Internetem
/ping 8.8.8.8 count=5

# ===============================================
# BACKUP KONFIGURACJI
# ===============================================

# Eksport całej konfiguracji do pliku
/export file=router-on-stick-backup

# Export poszczególnych sekcji
/interface vlan export file=vlan-config
/ip address export file=ip-config
/ip dhcp-server export file=dhcp-config
/ip firewall filter export file=firewall-config
/ip firewall nat export file=nat-config

# KONIEC SKRYPTU
# Plik backup można pobrać z: Files (Winbox) lub przez FTP
