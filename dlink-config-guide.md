# Konfiguracja D-Link DGS-1210-16
# Router on a Stick – Switch dodatkowy
# Konfiguracja przez GUI (Web Interface)

## Dostęp do interfejsu

1. **Adres IP:** http://10.90.90.90 (domyślny)
2. **Login:** admin
3. **Hasło:** admin (lub puste, w zależności od wersji firmware)
4. **Port:** Podłącz komputer do dowolnego portu (domyślnie wszystkie w VLAN 1)

⚠️ **UWAGA:** Domyślny adres IP D-Link to **10.90.90.90**, więc ustaw komputer na adres z tej samej sieci (np. 10.90.90.100).

---

## KROK 1: Zmiana języka i podstawowa konfiguracja

**Menu:** System → System Settings

1. **Language:** English / Polski (jeśli dostępny)
2. **Device Name:** DLink-VLAN-Lab
3. Kliknij: **Apply**

---

## KROK 2: Tworzenie VLAN (802.1Q)

**Menu:** L2 Features → VLAN → 802.1Q VLAN

### Włączenie 802.1Q VLAN
1. **VLAN Status:** Enable
2. Kliknij: **Apply**

### Utworzenie VLAN 10 (Admin)
1. Kliknij: **Add**
2. **VLAN ID:** 10
3. **VLAN Name:** Admin
4. Kliknij: **Apply**

### Utworzenie VLAN 20 (Users)
1. Kliknij: **Add**
2. **VLAN ID:** 20
3. **VLAN Name:** Users
4. Kliknij: **Apply**

### Utworzenie VLAN 30 (Guests)
1. Kliknij: **Add**
2. **VLAN ID:** 30
3. **VLAN Name:** Guests
4. Kliknij: **Apply**

✅ **Weryfikacja:** Sprawdź tabelę VLAN – powinny być widoczne VLAN 1, 10, 20, 30

---

## KROK 3: Konfiguracja PORT 1 (TRUNK do TP-Link)

**Menu:** L2 Features → VLAN → VLAN Port Settings

### Port 1 – Trunk (połączenie z TP-Link port 9)

1. Wybierz **Port 1**
2. **Port Type:** Trunk
3. **Native VLAN ID:** 1 (nieużywany)
4. **Allowed VLAN:** 10,20,30
5. **Ingress Checking:** Enable (opcjonalnie)
6. Kliknij: **Apply**

**Wyjaśnienie:**
- Port 1 przesyła ramki VLAN 10, 20, 30 z tagami 802.1Q do TP-Link
- TP-Link przekazuje ruch dalej do MikroTik (router on a stick)

---

## KROK 4: Konfiguracja PORTY 2-4 (ACCESS VLAN 10 – Admin)

**Menu:** L2 Features → VLAN → VLAN Port Settings

### Porty 2-4 – Access VLAN 10 (Admin)

| Port | Port Type | Access VLAN ID |
|------|-----------|----------------|
| 2    | Access    | 10             |
| 3    | Access    | 10             |
| 4    | Access    | 10             |

**Konfiguracja dla każdego portu (2, 3, 4):**
1. Wybierz port
2. **Port Type:** Access
3. **Access VLAN ID:** 10
4. Kliknij: **Apply**

**Zastosowanie:**
- Porty dla komputerów administracyjnych (192.168.10.x)

---

## KROK 5: Konfiguracja PORTY 5-10 (ACCESS VLAN 20 – Users)

**Menu:** L2 Features → VLAN → VLAN Port Settings

### Porty 5-10 – Access VLAN 20 (Users)

| Port | Port Type | Access VLAN ID |
|------|-----------|----------------|
| 5    | Access    | 20             |
| 6    | Access    | 20             |
| 7    | Access    | 20             |
| 8    | Access    | 20             |
| 9    | Access    | 20             |
| 10   | Access    | 20             |

**Konfiguracja dla każdego portu (5-10):**
1. Wybierz port
2. **Port Type:** Access
3. **Access VLAN ID:** 20
4. Kliknij: **Apply**

**Zastosowanie:**
- Porty dla komputerów pracowników (192.168.20.x)

---

## KROK 6: Konfiguracja PORTY 11-14 (ACCESS VLAN 30 – Guests)

**Menu:** L2 Features → VLAN → VLAN Port Settings

### Porty 11-14 – Access VLAN 30 (Guests)

| Port | Port Type | Access VLAN ID |
|------|-----------|----------------|
| 11   | Access    | 30             |
| 12   | Access    | 30             |
| 13   | Access    | 30             |
| 14   | Access    | 30             |

**Konfiguracja dla każdego portu (11-14):**
1. Wybierz port
2. **Port Type:** Access
3. **Access VLAN ID:** 30
4. Kliknij: **Apply**

**Zastosowanie:**
- Porty dla gości (192.168.30.x) – dostęp tylko do Internetu

---

## KROK 7: Weryfikacja konfiguracji VLAN

**Menu:** L2 Features → VLAN → VLAN Membership

### Sprawdź członkostwo portów w VLAN:

**VLAN 10 (Admin):**
- Port 1: **Tagged**
- Porty 2-4: **Untagged**

**VLAN 20 (Users):**
- Port 1: **Tagged**
- Porty 5-10: **Untagged**

**VLAN 30 (Guests):**
- Port 1: **Tagged**
- Porty 11-14: **Untagged**

✅ Jeśli wszystko się zgadza, konfiguracja VLAN jest poprawna!

---

## KROK 8: Konfiguracja zarządzania switchem

**Menu:** System → IP Configuration

### Ustawienie adresu IP switcha w VLAN 10 (Admin)

1. **IP Address:** 192.168.10.251
2. **Subnet Mask:** 255.255.255.0
3. **Default Gateway:** 192.168.10.1 (MikroTik)
4. **Management VLAN:** 10
5. Kliknij: **Apply**

**Wyjaśnienie:**
- Switch będzie dostępny z sieci VLAN 10 pod adresem 192.168.10.251
- Dzięki temu administratorzy mogą zarządzać switchem z VLAN Admin

⚠️ **UWAGA:** Po zmianie IP switcha:
1. Odłącz komputer od switcha
2. Podłącz do portu 2-4 (VLAN 10) lub do TP-Link porty 2-3
3. Ustaw komputer na DHCP lub ręcznie przypisz IP z zakresu 192.168.10.x
4. Połącz się ponownie pod nowym adresem: http://192.168.10.251

---

## KROK 9: Zapisanie konfiguracji

**Menu:** System → Save Configuration

1. Kliknij: **Save Configuration**
2. Potwierdź: **OK**

⚠️ **WAŻNE:** D-Link DGS-1210 wymaga ręcznego zapisania konfiguracji! Bez tego zmiany zostaną utracone po restarcie.

**Alternatywnie – Backup do pliku:**
**Menu:** System → Firmware and Configuration Backup/Restore

1. Kliknij: **Backup Configuration**
2. Zapisz plik konfiguracyjny na dysku (np. `dlink-vlan-config.cfg`)

✅ Backup pozwoli przywrócić konfigurację w przypadku resetu

---

## KROK 10: Test połączenia trunk

### Weryfikacja trunk między TP-Link a D-Link

1. Podłącz komputer do portu 4 TP-Link (VLAN 20)
2. Podłącz drugi komputer do portu 7 D-Link (VLAN 20)
3. Sprawdź czy oba komputery otrzymały IP z zakresu 192.168.20.x (DHCP)
4. Wykonaj ping:
   ```
   ping [IP drugiego komputera]
   ```

✅ Jeśli ping działa → trunk TP-Link ↔ D-Link działa poprawnie!

---

## Tabela podsumowująca konfigurację portów

| Port | VLAN | Typ | Access VLAN ID | Zastosowanie |
|------|------|-----|----------------|--------------|
| **1** | 10, 20, 30 | **Trunk** | - | Połączenie z TP-Link port 9 |
| **2** | 10 | Access | 10 | Komputer Admin 1 |
| **3** | 10 | Access | 10 | Komputer Admin 2 |
| **4** | 10 | Access | 10 | Komputer Admin 3 |
| **5** | 20 | Access | 20 | Komputer User 1 |
| **6** | 20 | Access | 20 | Komputer User 2 |
| **7** | 20 | Access | 20 | Komputer User 3 |
| **8** | 20 | Access | 20 | Komputer User 4 |
| **9** | 20 | Access | 20 | Komputer User 5 |
| **10** | 20 | Access | 20 | Komputer User 6 |
| **11** | 30 | Access | 30 | Komputer Guest 1 |
| **12** | 30 | Access | 30 | Komputer Guest 2 |
| **13** | 30 | Access | 30 | Komputer Guest 3 |
| **14** | 30 | Access | 30 | Komputer Guest 4 |
| **15** | - | - | - | Rezerwowy |
| **16** | - | - | - | Rezerwowy |

---

## Rozwiązywanie problemów

### Problem: Brak dostępu do GUI po zmianie IP
**Przyczyna:** Switch zmienił IP na 192.168.10.251, ale komputer nie jest w tej sieci

**Rozwiązanie:**
1. Podłącz się do portu 2-4 (VLAN 10 access)
2. Ustaw komputer na DHCP → powinien dostać IP 192.168.10.x
3. Połącz się przez http://192.168.10.251

**Alternatywnie:**
1. Ustaw IP komputera ręcznie: 192.168.10.100/24
2. Bramka: 192.168.10.1
3. Połącz się przez http://192.168.10.251

### Problem: Trunk nie działa (brak komunikacji TP-Link ↔ D-Link)
**Przyczyna:** Port 1 nie jest typu Trunk lub brak allowed VLAN

**Rozwiązanie:**
1. Sprawdź **VLAN → VLAN Port Settings** → Port 1
2. Upewnij się, że:
   - Port Type: **Trunk**
   - Allowed VLAN: **10,20,30**
3. Sprawdź kabel między TP-Link port 9 a D-Link port 1 (wymień jeśli uszkodzony)
4. Sprawdź czy port 9 TP-Link też jest trunk (VLAN 10,20,30 tagged)

### Problem: Komputer w VLAN nie dostaje IP
**Przyczyna:** Port access nie jest poprawnie skonfigurowany

**Rozwiązanie:**
1. Sprawdź **VLAN → VLAN Port Settings** → odpowiedni port
2. Ustaw:
   - Port Type: **Access**
   - Access VLAN ID: **10, 20 lub 30** (zgodnie z planem)
3. Sprawdź czy DHCP server działa na MikroTik:
   ```
   /ip dhcp-server lease print
   ```

### Problem: Konfiguracja znika po restarcie
**Przyczyna:** Nie zapisano konfiguracji

**Rozwiązanie:**
1. Przejdź do **System → Save Configuration**
2. Kliknij: **Save Configuration**
3. ⚠️ D-Link wymaga ręcznego zapisu po każdej zmianie!

---

## Reset do ustawień fabrycznych

### Metoda 1: Przycisk RESET
1. Wyłącz switch
2. Przytrzymaj przycisk **RESET** (na przednim lub tylnym panelu)
3. Włącz switch (trzymając RESET przez 10-15 sekund)
4. Zwolnij przycisk – switch zresetuje się do ustawień fabrycznych
5. Połącz się ponownie przez http://10.90.90.90

### Metoda 2: GUI
**Menu:** System → Restore Factory Defaults
1. Kliknij: **Restore to Factory Defaults**
2. Potwierdź reset
3. Switch zrestartuje się automatycznie

---

## Polecenia CLI (jeśli preferujesz konsolę)

D-Link DGS-1210-16 obsługuje interfejs CLI przez konsolę szeregową (port Console RS-232) lub Telnet/SSH (jeśli włączone).

### Przykładowe polecenia CLI:

```
# Włączenie 802.1Q VLAN
enable
configure terminal
vlan database
vlan 10 name Admin
vlan 20 name Users
vlan 30 name Guests
exit

# Konfiguracja Port 1 (Trunk)
interface ethernet 1/1
switchport mode trunk
switchport trunk allowed vlan add 10,20,30
exit

# Konfiguracja Port 2 (Access VLAN 10)
interface ethernet 1/2
switchport mode access
switchport access vlan 10
exit

# Zapisanie konfiguracji
save
```

⚠️ **UWAGA:** 
- Składnia CLI może się różnić w zależności od wersji firmware (Hardware Rev. A/B/C)
- Port konsoli: 9600 baud, 8N1
- Zalecane jest używanie GUI (prostsze i bardziej intuicyjne)

---

## Zaawansowane funkcje (opcjonalnie)

### 1. Port Mirroring (SPAN) – monitoring ruchu

**Menu:** L2 Features → Port Mirroring

1. **Source Port:** 1 (trunk – monitoruj cały ruch VLAN)
2. **Destination Port:** 15 (podłącz Wireshark/analyzer)
3. **Direction:** Both (TX + RX)
4. Kliknij: **Apply**

**Zastosowanie:** Analiza ruchu między VLAN (diagnostyka, bezpieczeństwo)

---

### 2. IGMP Snooping – optymalizacja multicast

**Menu:** L2 Features → IGMP Snooping

1. **IGMP Snooping Status:** Enable
2. **VLAN ID:** 20 (np. dla streamingu wideo w VLAN Users)
3. Kliknij: **Apply**

**Zastosowanie:** Redukcja zbędnego ruchu multicast (np. IPTV, videokonferencje)

---

### 3. Link Aggregation (LAG/LACP) – zwiększenie przepustowości

**Menu:** L2 Features → Link Aggregation

Jeśli potrzebujesz większej przepustowości między switchami:

1. Dodaj drugi kabel między TP-Link a D-Link (np. TP-Link port 10 + D-Link port 16)
2. Utwórz LAG Group:
   - **Group ID:** 1
   - **Member Ports:** 1, 16
   - **LACP:** Enable
3. Kliknij: **Apply**

**Wynik:** Przepustowość 2 Gbps zamiast 1 Gbps (failover przy awarii jednego kabla)

---

### 4. QoS (Quality of Service) – priorytetyzacja VLAN 10

**Menu:** QoS → Port Priority

1. Wybierz porty 2-4 (VLAN 10 Admin)
2. **Priority:** 7 (najwyższy priorytet)
3. Porty 5-10 (VLAN 20): Priority 3
4. Porty 11-14 (VLAN 30): Priority 0 (najniższy)
5. Kliknij: **Apply**

**Wynik:** Ruch administracyjny ma priorytet (ważne przy dużym obciążeniu sieci)

---

## Dokumentacja dodatkowa

- **Podręcznik użytkownika:** https://www.dlink.com/pl/pl/support/product/dgs-1210-16
- **Firmware:** Sprawdź aktualizacje na stronie producenta (Hardware Rev. A/B/C/D ma różne wersje)
- **CLI Reference Guide:** Dostępny w sekcji Downloads na stronie D-Link

---

## Różnice między wersjami sprzętowymi (Rev. A / B / C / D)

**D-Link DGS-1210-16 ma kilka rewizji hardware:**

| Feature | Rev. A | Rev. B | Rev. C/D |
|---------|--------|--------|----------|
| PoE | Nie | Nie | Opcjonalnie (DGS-1210-16P) |
| Web GUI | Podstawowy | Zaawansowany | Zaawansowany + nowe funkcje |
| CLI | Tak | Tak | Tak (rozbudowany) |
| Firmware | Legacy | Legacy | Nowy (EasyNetwork Manager) |

⚠️ **Sprawdź rewizję:** Naklejka na sprzęcie (H/W Ver.: A1, B1, C1, itd.)

---

## Backup i restore konfiguracji

### Backup (export konfiguracji)

**Menu:** System → Firmware and Configuration Backup/Restore

1. Wybierz: **Backup Configuration**
2. Wybierz typ: **Configuration File** (.cfg)
3. Kliknij: **Download**
4. Zapisz plik na dysku (np. `dlink-vlan-2025-11-26.cfg`)

### Restore (import konfiguracji)

**Menu:** System → Firmware and Configuration Backup/Restore

1. Wybierz: **Restore Configuration**
2. Kliknij: **Browse** i wybierz plik .cfg
3. Kliknij: **Upload**
4. Switch zrestartuje się automatycznie z nową konfiguracją

---

**KONIEC INSTRUKCJI KONFIGURACJI D-LINK DGS-1210-16**

---

**Autor:** Materiał dydaktyczny dla technikum informatycznego  
**Data:** Listopad 2025  
**Wersja:** 1.0
