# Karta pracy ucznia – Router on a Stick (3 VLAN)

**Imię i nazwisko:** ___________________________  
**Klasa:** ___________  
**Data:** ___________  

---

## CZĘŚĆ 1: Konfiguracja MikroTik hAP lite (40 pkt)

### Zadanie 1.1: Dostęp do routera (5 pkt)
- [ ] Podłączono komputer do portu ether3/ether4 MikroTik
- [ ] Uruchomiono Winbox i połączono się przez MAC address
- [ ] Ustawiono hasło administratora

**Hasło ustawione:** ___________________________

---

### Zadanie 1.2: Konfiguracja WAN (5 pkt)
- [ ] Skonfigurowano DHCP Client na ether1
- [ ] Sprawdzono połączenie z Internetem (ping 8.8.8.8)

**Wynik ping 8.8.8.8:**
```
_____________________________________________
_____________________________________________
```

---

### Zadanie 1.3: Utworzenie VLAN (10 pkt)
- [ ] Utworzono vlan10 (VLAN ID: 10, interface: ether2)
- [ ] Utworzono vlan20 (VLAN ID: 20, interface: ether2)
- [ ] Utworzono vlan30 (VLAN ID: 30, interface: ether2)

**Screenshot z `/interface vlan print`:**  
(Załącz lub wklej wynik poniżej)
```
_____________________________________________
_____________________________________________
_____________________________________________
```

---

### Zadanie 1.4: Adresacja IP (5 pkt)
- [ ] Przypisano 192.168.10.1/24 do vlan10
- [ ] Przypisano 192.168.20.1/24 do vlan20
- [ ] Przypisano 192.168.30.1/24 do vlan30

**Wynik `/ip address print`:**
```
_____________________________________________
_____________________________________________
_____________________________________________
```

---

### Zadanie 1.5: DHCP Server (10 pkt)
- [ ] Utworzono pule adresów (pool-vlan10, pool-vlan20, pool-vlan30)
- [ ] Utworzono serwery DHCP dla każdego VLAN
- [ ] Skonfigurowano sieci DHCP (gateway, DNS)

**Wynik `/ip dhcp-server print`:**
```
_____________________________________________
_____________________________________________
_____________________________________________
```

---

### Zadanie 1.6: NAT (3 pkt)
- [ ] Dodano regułę masquerade dla out-interface=ether1

**Wynik `/ip firewall nat print`:**
```
_____________________________________________
```

---

### Zadanie 1.7: Firewall – Izolacja VLAN 30 (opcjonalne) (2 pkt)
- [ ] Dodano regułę blokującą VLAN 30 → VLAN 10
- [ ] Dodano regułę blokującą VLAN 30 → VLAN 20

**Wynik `/ip firewall filter print`:**
```
_____________________________________________
_____________________________________________
```

---

## CZĘŚĆ 2: Konfiguracja TP-Link T1500G (20 pkt)

### Zadanie 2.1: Dostęp do GUI (3 pkt)
- [ ] Podłączono komputer do TP-Link
- [ ] Zalogowano się przez http://192.168.0.1

**Login użyty:** ___________________________

---

### Zadanie 2.2: Utworzenie VLAN (6 pkt)
- [ ] Utworzono VLAN 10 (Name: Admin)
- [ ] Utworzono VLAN 20 (Name: Users)
- [ ] Utworzono VLAN 30 (Name: Guests)

**Screenshot z VLAN → 802.1Q VLAN → VLAN Config:**  
(Załącz lub opisz)
```
_____________________________________________
```

---

### Zadanie 2.3: Konfiguracja Port 1 – TRUNK (8 pkt)
- [ ] Port 1: VLAN 10 – Tagged
- [ ] Port 1: VLAN 20 – Tagged
- [ ] Port 1: VLAN 30 – Tagged

**PVID Port 1:** ___________

---

### Zadanie 2.4: Konfiguracja portów ACCESS (13 pkt)

#### Port 2 (VLAN 10 – Admin)
- [ ] VLAN 10: Untagged
- [ ] PVID: 10

#### Porty 3-5 (VLAN 20 – Users)
- [ ] VLAN 20: Untagged
- [ ] PVID: 20

#### Porty 6-7 (VLAN 30 – Guests)
- [ ] VLAN 30: Untagged
- [ ] PVID: 30

**Screenshot z Port Config:**  
(Załącz lub opisz)
```
_____________________________________________
```

#### Zadanie 2.5: Konfiguracja Port 8 – TRUNK do D-Link (5 pkt)
- [ ] Port 8: VLAN 10 – Tagged
- [ ] Port 8: VLAN 20 – Tagged
- [ ] Port 8: VLAN 30 – Tagged

**PVID Port 8:** ___________

**Screenshot z Port Config:**
```
_____________________________________________
```

---

## CZĘŚĆ 3: Konfiguracja D-Link DGS-1210-16 (20 pkt)

### Zadanie 3.1: Dostęp do GUI (2 pkt)
- [ ] Podłączono komputer do D-Link
- [ ] Zalogowano się przez http://10.90.90.90

**Login użyty:** ___________________________

---

### Zadanie 3.2: Utworzenie VLAN (5 pkt)
- [ ] Utworzono VLAN 10 (Name: Admin)
- [ ] Utworzono VLAN 20 (Name: Users)
- [ ] Utworzono VLAN 30 (Name: Guests)

**Screenshot z 802.1Q VLAN:**
```
_____________________________________________
```

---

### Zadanie 3.3: Konfiguracja Port 1 – TRUNK (5 pkt)
- [ ] Port Type: Trunk
- [ ] Allowed VLAN: 10,20,30

**Screenshot z VLAN Port Settings:**
```
_____________________________________________
```

---

### Zadanie 3.4: Konfiguracja portów ACCESS (8 pkt)

#### Porty 2-4 (VLAN 10 – Admin)
- [ ] Port Type: Access
- [ ] Access VLAN ID: 10

#### Porty 5-10 (VLAN 20 – Users)
- [ ] Port Type: Access
- [ ] Access VLAN ID: 20

#### Porty 11-14 (VLAN 30 – Guests)
- [ ] Port Type: Access
- [ ] Access VLAN ID: 30

**Screenshot z Port Config:**
```
_____________________________________________
```

---

## CZĘŚĆ 4: Testowanie i weryfikacja (20 pkt)

### Zadanie 4.1: Test DHCP (5 pkt)

| Port switcha | Switch | VLAN | IP otrzymany | Gateway | DNS | ✓/✗ |
|--------------|--------|------|--------------|---------|-----|-----|
| 2 | TP-Link | 10 | ___________ | ___________ | ___________ | [ ] |
| 3 | TP-Link | 20 | ___________ | ___________ | ___________ | [ ] |
| 5 | D-Link | 20 | ___________ | ___________ | ___________ | [ ] |
| 11 | D-Link | 30 | ___________ | ___________ | ___________ | [ ] |

**Polecenie użyte do sprawdzenia IP:** ___________________________

---

### Zadanie 4.2: Test trunk między switchami (5 pkt)

**PC1 (TP-Link port 3, VLAN 20) → PC2 (D-Link port 5, VLAN 20)**

Polecenie:
```
ping ___________________________
```

Wynik:
```
_____________________________________________
_____________________________________________
```

- [ ] Ping działa ✅ (trunk TP-Link ↔ D-Link działa)
- [ ] Ping nie działa ❌

---

### Zadanie 4.3: Test komunikacji wewnątrz VLAN (3 pkt)

**PC1 (VLAN 20, TP-Link port 3) → PC2 (VLAN 20, TP-Link port 4)**

Polecenie:
```
ping ___________________________
```

Wynik:
```
_____________________________________________
_____________________________________________
```

- [ ] Ping działa ✅
- [ ] Ping nie działa ❌

---

### Zadanie 4.4: Test komunikacji między VLAN (5 pkt)

**PC (VLAN 20) → Gateway VLAN 10 (192.168.10.1)**

Polecenie:
```
ping 192.168.10.1
```

Wynik:
```
_____________________________________________
```

- [ ] Ping działa ✅ (routing między VLAN działa)
- [ ] Ping nie działa ❌

**PC (VLAN 20) → PC (VLAN 10)**

Polecenie:
```
ping ___________________________
```

Wynik:
```
_____________________________________________
```

- [ ] Ping działa ✅
- [ ] Ping nie działa ❌

---

### Zadanie 4.5: Test izolacji VLAN 30 (opcjonalne) (0 pkt – bonus)

**PC (VLAN 30) → PC (VLAN 10)**

Polecenie:
```
ping ___________________________
```

Wynik:
```
_____________________________________________
```

- [ ] Ping NIE działa ✅ (firewall blokuje – prawidłowe)
- [ ] Ping działa ❌ (firewall nie działa – błąd)

---

### Zadanie 4.6: Test dostępu do Internetu (2 pkt)

**PC (VLAN 20) → Internet (8.8.8.8)**

Polecenie:
```
ping 8.8.8.8
```

Wynik:
```
_____________________________________________
```

- [ ] Ping działa ✅ (NAT działa)
- [ ] Ping nie działa ❌

**PC (VLAN 30) → Internet (google.com)**

Polecenie:
```
ping google.com
```

Wynik:
```
_____________________________________________
```

- [ ] Ping działa ✅ (DNS + NAT działa)
- [ ] Ping nie działa ❌

---

## CZĘŚĆ 5: Weryfikacja konfiguracji MikroTik (opcjonalnie)

### Polecenie 1: Sprawdź interfejsy VLAN
```
/interface vlan print
```

**Wynik:**
```
_____________________________________________
_____________________________________________
```

### Polecenie 2: Sprawdź lease DHCP
```
/ip dhcp-server lease print
```

**Wynik:**
```
_____________________________________________
_____________________________________________
```

### Polecenie 3: Sprawdź routing
```
/ip route print
```

**Wynik:**
```
_____________________________________________
_____________________________________________
```

---

## CZĘŚĆ 6: Rozwiązywanie problemów (jeśli wystąpiły)

### Napotkane problemy:

**Problem 1:**
```
_____________________________________________
_____________________________________________
```

**Rozwiązanie:**
```
_____________________________________________
_____________________________________________
```

---

**Problem 2:**
```
_____________________________________________
_____________________________________________
```

**Rozwiązanie:**
```
_____________________________________________
_____________________________________________
```

---

## PODSUMOWANIE

**Suma punktów:** _____ / 100 pkt

**Komentarz nauczyciela:**
```
_____________________________________________
_____________________________________________
_____________________________________________
```

**Ocena:** ___________

**Data sprawdzenia:** ___________  
**Podpis nauczyciela:** ___________

---

e

## Backup konfiguracji (opcjonalnie)

- [ ] Wykonano backup MikroTik (`/export file=backup`)
- [ ] Wykonano backup TP-Link (System Tools → Backup & Restore)

**Pliki backup zapisane w:** ___________________________

---

**KONIEC KARTY PRACY**
