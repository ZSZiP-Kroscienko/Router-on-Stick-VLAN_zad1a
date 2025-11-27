# Router on a Stick – Konfiguracja 3 VLAN

## Opis zadania

**Cel:** Skonfigurować router MikroTik hAP lite jako "router on a stick" obsługujący komunikację między trzema VLAN-ami za pomocą jednego interfejsu trunk.

**Czas wykonania:** 90 minut

**Poziom:** Technikum informatyczne, klasa 3-4

---

## Topologia sieci

```
                    INTERNET
                       |
                  [MikroTik hAP lite]
                       | ether2 (TRUNK: VLAN 10,20,30 tagged)
                       |
                  [TP-Link T1500G-8T]
                       | port 8 (TRUNK: VLAN 10,20,30 tagged)
                       |
                  [D-Link DGS-1210-16]
                  /      |      \
    VLAN 10      /   VLAN 20     \  VLAN 30
    (Admin)     /    (Users)      \ (Guests)
    |          |                   |
[PC Admin] [PC User1]          [PC Guest1]
           [PC User2]
```

**Podział VLAN:**
- **VLAN 10** (Admin): 192.168.10.0/24 – administracja, serwery
- **VLAN 20** (Users): 192.168.20.0/24 – pracownicy biurowi
- **VLAN 30** (Guests): 192.168.30.0/24 – goście WiFi

---

## Wymagania sprzętowe

### Dostępny sprzęt:
1. **MikroTik hAP lite** (RouterOS 6.49 lub nowszy) – router/gateway
2. **TP-Link T1500G-8T** (8 portów Gigabit) – switch główny (trunk + access)
3. **D-Link DGS-1210-16** (16 portów) – switch dodatkowy
4. **3-6 komputerów PC** – testowanie łączności między VLAN

### Wymagane kable:
- 2× kabel Ethernet (router ↔ switch trunk, router ↔ internet)
- 1× kabel Ethernet (TP-Link ↔ D-Link trunk)
- 3-6× kabel Ethernet (switche ↔ komputery)

---

## Wymagania konfiguracyjne

### 1. MikroTik hAP lite (Router on a Stick)

**Interfejs WAN:**
- `ether1` – połączenie z Internetem (DHCP client lub static IP)

**Interfejs TRUNK:**
- `ether2` – trunk do TP-Link (VLAN 10, 20, 30 tagged)

**Sub-interfejsy VLAN (802.1Q):**
- `vlan10` na `ether2` – bramka 192.168.10.1/24
- `vlan20` na `ether2` – bramka 192.168.20.1/24
- `vlan30` na `ether2` – bramka 192.168.30.1/24

**Serwery DHCP:**
- VLAN 10: pula 192.168.10.100-192.168.10.200
- VLAN 20: pula 192.168.20.100-192.168.20.200
- VLAN 30: pula 192.168.30.100-192.168.30.200

**NAT:**
- Masquerade dla wszystkich VLAN (dostęp do Internetu)

**Firewall (opcjonalnie):**
- VLAN 30 (Guests) NIE może komunikować się z VLAN 10 i 20
- VLAN 10 i 20 mogą się komunikować ze sobą

---

### 2. TP-Link T1500G-10PS (Switch główny)

**Porty TRUNK:**
- Port 1 → połączenie z MikroTik ether2 (VLAN 10, 20, 30 tagged)
- Port 8 → połączenie z D-Link port 1 (VLAN 10, 20, 30 tagged)

**Porty ACCESS:**
- Port 2 → VLAN 10 (Admin) untagged
- Port 3-5 → VLAN 20 (Users) untagged
- Port 6-7 → VLAN 30 (Guests) untagged

**Dodatkowe ustawienia:**
- PVID ustawione zgodnie z VLAN (2: PVID 10, 3-5: PVID 20, 6-7: PVID 30)
- 802.1Q VLAN Enable

---

### 3. D-Link DGS-1210-16 (Switch dodatkowy)

**Porty TRUNK:**
- Port 1 → połączenie z TP-Link port 9 (VLAN 10, 20, 30 tagged)

**Porty ACCESS:**
- Port 2-4 → VLAN 10 (Admin) untagged
- Port 5-10 → VLAN 20 (Users) untagged
- Port 11-14 → VLAN 30 (Guests) untagged
- Port 15-16 → rezerwowe

**Dodatkowe ustawienia:**
- PVID ustawione zgodnie z VLAN (2-4: PVID 10, 5-10: PVID 20, 11-14: PVID 30)
- 802.1Q VLAN Enable

---

## Zadania do wykonania

### Część 1: Konfiguracja MikroTik hAP lite (40 minut)

#### Zadanie 1.1: Połączenie z routerem
1. Podłącz komputer do portu ether3/ether4 MikroTik
2. Uruchom Winbox i połącz się przez MAC address (admin / brak hasła)
3. Ustaw hasło administratora: `/user set admin password=TwojeHaslo`

#### Zadanie 1.2: Konfiguracja WAN
1. Skonfiguruj `ether1` jako DHCP client (lub static IP jeśli wymagane):
   ```
   /ip dhcp-client
   add interface=ether1 disabled=no
   ```
2. Sprawdź połączenie z Internetem: `/ping 8.8.8.8`

#### Zadanie 1.3: Utworzenie VLAN na interfejsie trunk
1. Dodaj sub-interfejsy VLAN na `ether2`:
   ```
   /interface vlan
   add name=vlan10 vlan-id=10 interface=ether2
   add name=vlan20 vlan-id=20 interface=ether2
   add name=vlan30 vlan-id=30 interface=ether2
   ```

#### Zadanie 1.4: Adresacja IP dla VLAN
1. Przypisz adresy IP do interfejsów VLAN (bramy domyślne dla każdej sieci):
   ```
   /ip address
   add address=192.168.10.1/24 interface=vlan10
   add address=192.168.20.1/24 interface=vlan20
   add address=192.168.30.1/24 interface=vlan30
   ```

#### Zadanie 1.5: Konfiguracja DHCP Server
1. Utwórz pule adresów DHCP:
   ```
   /ip pool
   add name=pool-vlan10 ranges=192.168.10.100-192.168.10.200
   add name=pool-vlan20 ranges=192.168.20.100-192.168.20.200
   add name=pool-vlan30 ranges=192.168.30.100-192.168.30.200
   ```

2. Utwórz serwery DHCP:
   ```
   /ip dhcp-server
   add name=dhcp-vlan10 interface=vlan10 address-pool=pool-vlan10 disabled=no
   add name=dhcp-vlan20 interface=vlan20 address-pool=pool-vlan20 disabled=no
   add name=dhcp-vlan30 interface=vlan30 address-pool=pool-vlan30 disabled=no
   ```

3. Utwórz sieci DHCP:
   ```
   /ip dhcp-server network
   add address=192.168.10.0/24 gateway=192.168.10.1 dns-server=8.8.8.8
   add address=192.168.20.0/24 gateway=192.168.20.1 dns-server=8.8.8.8
   add address=192.168.30.0/24 gateway=192.168.30.1 dns-server=8.8.8.8
   ```

#### Zadanie 1.6: NAT (dostęp do Internetu)
1. Dodaj regułę masquerade dla wszystkich VLAN:
   ```
   /ip firewall nat
   add chain=srcnat out-interface=ether1 action=masquerade
   ```

#### Zadanie 1.7: Firewall – izolacja VLAN 30 (opcjonalnie)
1. Zablokuj komunikację z VLAN 30 do VLAN 10 i 20:
   ```
   /ip firewall filter
   add chain=forward src-address=192.168.30.0/24 dst-address=192.168.10.0/24 action=drop comment="Block Guests -> Admin"
   add chain=forward src-address=192.168.30.0/24 dst-address=192.168.20.0/24 action=drop comment="Block Guests -> Users"
   ```

2. Sprawdź reguły: `/ip firewall filter print`

---

### Część 2: Konfiguracja TP-Link T1500G (30 minut)

#### Zadanie 2.1: Dostęp do interfejsu WWW
1. Podłącz komputer do dowolnego portu TP-Link
2. Otwórz przeglądarkę: http://192.168.0.1 (domyślnie)
3. Zaloguj się: admin / admin

#### Zadanie 2.2: Utworzenie VLAN
1. Przejdź do **VLAN → 802.1Q VLAN → VLAN Config**
2. Utwórz VLAN:
   - VLAN ID: 10, Name: Admin
   - VLAN ID: 20, Name: Users
   - VLAN ID: 30, Name: Guests
3. Zapisz: **Apply**

#### Zadanie 2.3: Konfiguracja portu TRUNK (port 1)
1. Przejdź do **VLAN → 802.1Q VLAN → Port Config**
2. Port 1 (połączenie z MikroTik):
   - VLAN 10: **Tagged**
   - VLAN 20: **Tagged**
   - VLAN 30: **Tagged**
   - PVID: 1 (domyślny, trunk nie używa PVID dla danych)
3. Zapisz: **Apply**

#### Zadanie 2.4: Konfiguracja portów ACCESS
1. Port 2 (VLAN 10 Admin):
   - VLAN 10: **Untagged**
   - PVID: 10
   - Pozostałe VLAN: **Not Member**

2. Porty 3-5 (VLAN 20 Users):
   - VLAN 20: **Untagged**
   - PVID: 20
   - Pozostałe VLAN: **Not Member**

3. Porty 6-7 (VLAN 30 Guests):
   - VLAN 30: **Untagged**
   - PVID: 30
   - Pozostałe VLAN: **Not Member**

4. Zapisz: **Apply**

#### Zadanie 2.5: Konfiguracja portu TRUNK między switchami (port 8)
1. Przejdź do **VLAN → 802.1Q VLAN → Port Config**
2. Port 8 (połączenie z D-Link port 1):
   - VLAN 10: **Tagged**
   - VLAN 20: **Tagged**
   - VLAN 30: **Tagged**
   - PVID: 1
3. Zapisz: **Apply**

#### Zadanie 2.6: Weryfikacja VLAN na TP-Link
1. Sprawdź **VLAN → 802.1Q VLAN → VLAN Membership**
2. Upewnij się, że:
   - VLAN 10: Port 1 (T), Port 8 (T), Port 2 (U)
   - VLAN 20: Port 1 (T), Port 8 (T), Porty 3-5 (U)
   - VLAN 30: Port 1 (T), Port 8 (T), Porty 6-7 (U)

---

### Część 3: Konfiguracja D-Link DGS-1210-16 (30 minut)

#### Zadanie 3.1: Dostęp do interfejsu WWW
1. Podłącz komputer do portu D-Link (domyślnie VLAN 1)
2. Otwórz przeglądarkę: http://10.90.90.90 (domyślnie)
3. Zaloguj się: admin / admin
4. Zmień język na Polski (opcjonalnie)

#### Zadanie 3.2: Utworzenie VLAN
1. Przejdź do **VLAN → 802.1Q VLAN**
2. Utwórz VLAN:
   - VLAN ID: 10, Name: Admin
   - VLAN ID: 20, Name: Users
   - VLAN ID: 30, Name: Guests
3. Zapisz: **Apply**

#### Zadanie 3.3: Konfiguracja portu TRUNK (port 1)
1. Przejdź do **VLAN → VLAN Port Settings**
2. Port 1 (połączenie z TP-Link port 9):
   - **Port Type:** Trunk
   - **Native VLAN:** 1
   - **Allowed VLAN:** 10,20,30
3. Zapisz: **Apply**

#### Zadanie 3.4: Konfiguracja portów ACCESS
1. **Porty 2-4 (VLAN 10 Admin):**
   - Port Type: Access
   - Access VLAN ID: 10

2. **Porty 5-10 (VLAN 20 Users):**
   - Port Type: Access
   - Access VLAN ID: 20

3. **Porty 11-14 (VLAN 30 Guests):**
   - Port Type: Access
   - Access VLAN ID: 30

4. Zapisz: **Apply**

#### Zadanie 3.5: Weryfikacja VLAN na D-Link
1. Sprawdź **VLAN → VLAN Membership**
2. Upewnij się, że:
   - VLAN 10: Port 1 (Tagged), Porty 2-4 (Untagged)
   - VLAN 20: Port 1 (Tagged), Porty 5-10 (Untagged)
   - VLAN 30: Port 1 (Tagged), Porty 11-14 (Untagged)

#### Zadanie 3.6: Konfiguracja zarządzania D-Link (opcjonalnie)
1. Przejdź do **System → IP Configuration**
2. Ustaw:
   - IP Address: 192.168.10.251
   - Subnet Mask: 255.255.255.0
   - Default Gateway: 192.168.10.1
   - Management VLAN: 10
3. Zapisz: **Apply**

---

### Część 4: Testowanie i weryfikacja (20 minut)

#### Zadanie 4.1: Test DHCP
1. **TP-Link:** Podłącz komputer do portu 2 (VLAN 10):
   - Sprawdź, czy otrzymał adres IP z zakresu 192.168.10.100-200
   - Bramka domyślna: 192.168.10.1
   - Polecenie: `ipconfig` (Windows) lub `ip addr` (Linux)

2. **D-Link:** Podłącz komputer do portu 5 (VLAN 20):
   - Sprawdź IP z zakresu 192.168.20.100-200
   - Bramka: 192.168.20.1

3. Powtórz dla VLAN 30 (D-Link port 11)

#### Zadanie 4.2: Test komunikacji wewnątrz VLAN
1. Z komputera w VLAN 20 (TP-Link port 4) ping do PC w VLAN 20 (D-Link port 5):
   ```
   ping 192.168.20.X
   ```
   ✅ Powinno działać

#### Zadanie 4.3: Test komunikacji między VLAN (routing)
1. Z komputera w VLAN 20 ping do bramki VLAN 10:
   ```
   ping 192.168.10.1
   ```
   ✅ Powinno działać (router obsługuje inter-VLAN routing)

2. Z komputera w VLAN 20 ping do komputera w VLAN 10:
   ```
   ping 192.168.10.X
   ```
   ✅ Powinno działać (jeśli brak reguł firewall)

#### Zadanie 4.4: Test izolacji VLAN 30 (jeśli skonfigurowano firewall)
1. Z komputera w VLAN 30 ping do komputera w VLAN 10:
   ```
   ping 192.168.10.X
   ```
   ❌ Nie powinno działać (zablokowane firewallem)

2. Z komputera w VLAN 30 ping do Internetu:
   ```
   ping 8.8.8.8
   ```
   ✅ Powinno działać (NAT przepuszcza ruch do Internetu)

#### Zadanie 4.5: Test dostępu do Internetu
1. Z każdego VLAN sprawdź dostęp do Internetu:
   ```
   ping google.com
   ```
   ✅ Wszystkie VLAN powinny mieć dostęp

#### Zadanie 4.6: Test trunk między switchami
1. Podłącz komputer do TP-Link port 3 (VLAN 20)
2. Podłącz drugi komputer do D-Link port 5 (VLAN 20)
3. Sprawdź ping między nimi:
   ```
   ping [IP drugiego komputera]
   ```
   ✅ Powinno działać (trunk TP-Link ↔ D-Link działa)

#### Zadanie 4.7: Weryfikacja konfiguracji na MikroTik
1. Sprawdź interfejsy VLAN:
   ```
   /interface vlan print
   ```

2. Sprawdź adresy IP:
   ```
   /ip address print
   ```

3. Sprawdź lease DHCP:
   ```
   /ip dhcp-server lease print
   ```

4. Sprawdź tablicę routingu:
   ```
   /ip route print
   ```

---

## Kryteria oceny

| Zadanie | Punkty | Opis |
|---------|--------|------|
| **1. Konfiguracja MikroTik** | 40 pkt | |
| - VLAN interfaces utworzone | 10 | vlan10, vlan20, vlan30 na ether2 |
| - Adresacja IP poprawna | 5 | 192.168.10/20/30.1/24 |
| - DHCP Server działa | 15 | Wszystkie 3 VLAN rozdają IP |
| - NAT skonfigurowany | 5 | Dostęp do Internetu z wszystkich VLAN |
| - Firewall (opcjonalnie) | 5 | VLAN 30 odizolowany od 10 i 20 |
| **2. Konfiguracja TP-Link** | 20 pkt | |
| - VLAN utworzone (10,20,30) | 5 | Poprawne ID i nazwy |
| - Port trunk do MikroTik (port 1) | 5 | VLAN 10,20,30 tagged |
| - Port trunk do D-Link (port 9) | 5 | VLAN 10,20,30 tagged |
| - Porty access | 5 | PVID i untagged zgodne z planem |
| **3. Konfiguracja D-Link** | 20 pkt | |
| - VLAN utworzone (10,20,30) | 5 | Poprawne ID i nazwy |
| - Port trunk (port 1) | 10 | VLAN 10,20,30 tagged |
| - Porty access | 5 | PVID i untagged zgodne z planem |
| **4. Testy i weryfikacja** | 20 pkt | |
| - DHCP przydziela IP | 5 | Komputery otrzymują adresy |
| - Komunikacja wewnątrz VLAN | 5 | Ping między PC w tym samym VLAN |
| - Trunk między switchami | 5 | Ping przez TP-Link ↔ D-Link |
| - Routing między VLAN | 3 | Ping między różnymi VLAN przez router |
| - Dostęp do Internetu | 2 | Ping 8.8.8.8 / google.com |
| **RAZEM** | **100 pkt** | |

**Punkty bonusowe (+10 pkt):**
- Konfiguracja statycznych lease DHCP dla wybranych urządzeń
- Konfiguracja QoS (priorytetyzacja VLAN 10)

---

## Rozwiązywanie problemów

### Problem 1: Brak IP z DHCP
**Objawy:** Komputer nie otrzymuje adresu IP (169.254.x.x lub brak IP)

**Diagnoza:**
1. Sprawdź status DHCP server na MikroTik:
   ```
   /ip dhcp-server print
   ```
   Czy status: `disabled=no`?

2. Sprawdź interfejs VLAN:
   ```
   /interface vlan print
   ```
   Czy jest `R` (running)?

3. Sprawdź PVID na porcie access switcha (TP-Link):
   - Port 2-3: PVID musi być 10
   - Port 4-6: PVID musi być 20
   - Port 7-8: PVID musi być 30

**Rozwiązanie:**
- Włącz DHCP server: `/ip dhcp-server enable dhcp-vlan10`
- Popraw PVID w TP-Link GUI

---

### Problem 2: Brak komunikacji między VLAN
**Objawy:** Ping między VLAN nie działa, ale ping do bramki (192.168.X.1) działa

**Diagnoza:**
1. Sprawdź reguły firewall:
   ```
   /ip firewall filter print
   ```
   Czy jest reguła blokująca forward?

2. Sprawdź routing:
   ```
   /ip route print
   ```

**Rozwiązanie:**
- Usuń lub wyłącz blokujące reguły firewall:
  ```
  /ip firewall filter disable [nr_reguły]
  ```

---

### Problem 3: VLAN tagged frames nie dochodzą
**Objawy:** Interfejsy VLAN na MikroTik nie działają (status `X` zamiast `R`)

**Diagnoza:**
1. Sprawdź kabel między MikroTik ether2 a TP-Link port 1
2. Sprawdź czy port 1 TP-Link ma tagged VLAN 10,20,30

**Rozwiązanie:**
- Wymień kabel (może być uszkodzony)
- Zresetuj konfigurację VLAN na TP-Link i skonfiguruj ponownie

---

### Problem 4: Brak komunikacji między switchami
**Objawy:** Ping między komputerem na TP-Link a komputerem na D-Link (w tym samym VLAN) nie działa

**Diagnoza:**
1. Sprawdź kabel między TP-Link port 9 a D-Link port 1
2. Sprawdź czy port 9 TP-Link ma tagged VLAN 10,20,30
3. Sprawdź czy port 1 D-Link jest typu Trunk z allowed VLAN 10,20,30

**Rozwiązanie:**
- Wymień kabel
- Skonfiguruj port 9 TP-Link jako Trunk (VLAN 10,20,30 tagged)
- Skonfiguruj port 1 D-Link jako Trunk (Port Type: Trunk, Allowed VLAN: 10,20,30)
- Sprawdź status portów: czy są "Link Up"

---

### Problem 5: Brak dostępu do Internetu
**Objawy:** Ping 8.8.8.8 nie działa z komputerów w VLAN

**Diagnoza:**
1. Sprawdź czy MikroTik ma Internet:
   ```
   /ping 8.8.8.8
   ```

2. Sprawdź NAT:
   ```
   /ip firewall nat print
   ```
   Czy jest reguła: `chain=srcnat out-interface=ether1 action=masquerade`?

3. Sprawdź DNS na komputerach klienckich (powinno być 8.8.8.8)

**Rozwiązanie:**
- Dodaj regułę NAT (patrz Zadanie 1.6)
- Sprawdź konfigurację WAN (ether1)

---

## Dodatkowe materiały

### Schemat "Router on a Stick"
```
Router (MikroTik)
└── ether2 (Physical Interface)
    ├── vlan10 (192.168.10.1/24) ── VLAN ID 10 tagged
    ├── vlan20 (192.168.20.1/24) ── VLAN ID 20 tagged
    └── vlan30 (192.168.30.1/24) ── VLAN ID 30 tagged
        |
        | (trunk)
        |
    Switch 1 (TP-Link T1500G-8T)
    ├── Port 1: TRUNK (VLAN 10,20,30 tagged) → do MikroTik
    ├── Port 8: TRUNK (VLAN 10,20,30 tagged) → do D-Link
    ├── Port 2: ACCESS VLAN 10 untagged (PVID 10)
    ├── Port 3-5: ACCESS VLAN 20 untagged (PVID 20)
    └── Port 6-7: ACCESS VLAN 30 untagged (PVID 30)
        |
        | (trunk)
        |
    Switch 2 (D-Link DGS-1210-16)
    ├── Port 1: TRUNK (VLAN 10,20,30 tagged) → do TP-Link
    ├── Port 2-4: ACCESS VLAN 10 untagged
    ├── Port 5-10: ACCESS VLAN 20 untagged
    └── Port 11-14: ACCESS VLAN 30 untagged
```

### Kluczowe pojęcia

**Router on a Stick:**
- Metoda routingu między VLAN za pomocą jednego interfejsu fizycznego
- Router otrzymuje ramki tagged z wielu VLAN przez jeden port trunk
- Sub-interfejsy VLAN (vlan10, vlan20, vlan30) dekapsulują ramki 802.1Q

**Trunk port:**
- Port switchowy przesyłający wiele VLAN jednocześnie
- Ramki są tagowane (VLAN ID w nagłówku 802.1Q)

**Access port:**
- Port switchowy należący do jednego VLAN
- Ramki są untagged (bez tagu VLAN)
- PVID decyduje, do którego VLAN należą nietagowane ramki

**PVID (Port VLAN ID):**
- Określa domyślny VLAN dla nietagowanych ramek przychodzących
- Kluczowe dla portów access

---

## Backup konfiguracji

### MikroTik – Export całej konfiguracji
```
/export file=router-on-stick-backup
```
Plik zostanie zapisany w **Files** (pobierz przez Winbox lub FTP)

### MikroTik – Export tylko konfiguracji VLAN
```
/interface vlan export file=vlan-config
/ip address export file=ip-config
/ip dhcp-server export file=dhcp-config
```

### TP-Link – Backup przez GUI
1. Przejdź do **System Tools → Backup & Restore**
2. Kliknij **Backup** i zapisz plik konfiguracyjny

---

## Licencja
Materiał dydaktyczny dla technikum informatycznego.  
Autor: [Twoje dane]  
Data: Listopad 2025
