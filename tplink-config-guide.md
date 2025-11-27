# Konfiguracja TP-Link T1500G-8T
# Router on a Stick – Switch główny
# Konfiguracja przez GUI (Web Interface)

## Dostęp do interfejsu

1. **Adres IP:** http://192.168.0.1 (domyślny)
2. **Login:** admin
3. **Hasło:** admin
4. **Port:** Podłącz komputer do dowolnego portu (domyślnie wszystkie w VLAN 1)

---

## KROK 1: Tworzenie VLAN (802.1Q)

**Menu:** VLAN → 802.1Q VLAN → VLAN Config

### Utworzenie VLAN 10 (Admin)
1. VLAN ID: **10**
2. VLAN Name: **Admin**
3. Kliknij: **Create**

### Utworzenie VLAN 20 (Users)
1. VLAN ID: **20**
2. VLAN Name: **Users**
3. Kliknij: **Create**

### Utworzenie VLAN 30 (Guests)
1. VLAN ID: **30**
2. VLAN Name: **Guests**
3. Kliknij: **Create**

✅ **Weryfikacja:** Sprawdź tabelę VLAN – powinny być widoczne VLAN 1, 10, 20, 30

---

## KROK 2: Włączenie 802.1Q VLAN

**Menu:** VLAN → 802.1Q VLAN → VLAN Config

1. Zaznacz checkbox: **Enable 802.1Q VLAN**
2. Kliknij: **Apply**

⚠️ **UWAGA:** Po włączeniu 802.1Q, domyślna komunikacja może zostać zablokowana. Kontynuuj konfigurację portów.

---

## KROK 3: Konfiguracja PORT 1 (TRUNK do MikroTik)

**Menu:** VLAN → 802.1Q VLAN → Port Config

### Port 1 – Trunk (połączenie z MikroTik ether2)

| Port | VLAN 1 | VLAN 10 | VLAN 20 | VLAN 30 | PVID |
|------|--------|---------|---------|---------|------|
| 1    | Tagged | **Tagged** | **Tagged** | **Tagged** | 1    |

**Szczegóły:**
- **VLAN 10:** Tagged
- **VLAN 20:** Tagged
- **VLAN 30:** Tagged
- **PVID:** 1 (nie ma znaczenia dla trunka, można też ustawić na 10)
- **Ingress Filtering:** Enabled (opcjonalnie)

**Wyjaśnienie:**
- Port 1 przesyła ramki VLAN 10, 20, 30 z tagami 802.1Q do routera MikroTik
- MikroTik dekapsuluje tagi i routuje między VLAN

Kliknij: **Apply**

---

## KROK 4: Konfiguracja PORT 2 (ACCESS VLAN 10 – Admin)

**Menu:** VLAN → 802.1Q VLAN → Port Config

### Port 2 – Access VLAN 10 (Admin)

| Port | VLAN 1 | VLAN 10 | VLAN 20 | VLAN 30 | PVID |
|------|--------|---------|---------|---------|------|
| 2    | Not Member | **Untagged** | Not Member | Not Member | **10** |

**Szczegóły:**
- **VLAN 10:** Untagged (ramki wychodzą bez tagu)
- **PVID:** 10 (przychodzące ramki nietagowane → VLAN 10)
- **Pozostałe VLAN:** Not Member

**Zastosowanie:**
- Port dla komputera administracyjnego (192.168.10.x)

Kliknij: **Apply**

---

## KROK 5: Konfiguracja PORTY 3-5 (ACCESS VLAN 20 – Users)

**Menu:** VLAN → 802.1Q VLAN → Port Config

### Porty 3-5 – Access VLAN 20 (Users)

| Port | VLAN 1 | VLAN 10 | VLAN 20 | VLAN 30 | PVID |
|------|--------|---------|---------|---------|------|
| 3    | Not Member | Not Member | **Untagged** | Not Member | **20** |
| 4    | Not Member | Not Member | **Untagged** | Not Member | **20** |
| 5    | Not Member | Not Member | **Untagged** | Not Member | **20** |

**Szczegóły:**
- **VLAN 20:** Untagged
- **PVID:** 20
- **Pozostałe VLAN:** Not Member

**Zastosowanie:**
- Porty dla komputerów pracowników (192.168.20.x)

Kliknij: **Apply**

---

## KROK 6: Konfiguracja PORTY 6-7 (ACCESS VLAN 30 – Guests)

**Menu:** VLAN → 802.1Q VLAN → Port Config

### Porty 6-7 – Access VLAN 30 (Guests)

| Port | VLAN 1 | VLAN 10 | VLAN 20 | VLAN 30 | PVID |
|------|--------|---------|---------|---------|------|
| 6    | Not Member | Not Member | Not Member | **Untagged** | **30** |
| 7    | Not Member | Not Member | Not Member | **Untagged** | **30** |

**Szczegóły:**
- **VLAN 30:** Untagged
- **PVID:** 30
- **Pozostałe VLAN:** Not Member

**Zastosowanie:**
- Porty dla gości (192.168.30.x) – dostęp tylko do Internetu

⚠️ **UWAGA:** Port 8 będzie skonfigurowany jako TRUNK w KROKU 11!

Kliknij: **Apply**

---

## KROK 7: Weryfikacja konfiguracji VLAN

**Menu:** VLAN → 802.1Q VLAN → VLAN Membership

### Sprawdź członkostwo portów w VLAN:

**VLAN 10 (Admin):**
- Port 1: **T** (Tagged)
- Port 2: **U** (Untagged)

**VLAN 20 (Users):**
- Port 1: **T** (Tagged)
- Porty 3-5: **U** (Untagged)

**VLAN 30 (Guests):**
- Port 1: **T** (Tagged)
- Porty 6-7: **U** (Untagged)

✅ Jeśli wszystko się zgadza, konfiguracja VLAN jest poprawna!

---

## KROK 8: Konfiguracja zarządzania switchem (opcjonalnie)

**Menu:** Network → IP Configuration

### Ustawienie adresu IP switcha w VLAN 10 (Admin)

1. **IP Address:** 192.168.10.250
2. **Subnet Mask:** 255.255.255.0
3. **Default Gateway:** 192.168.10.1 (MikroTik)
4. **Management VLAN:** 10
5. Kliknij: **Apply**

**Wyjaśnienie:**
- Switch będzie dostępny z sieci VLAN 10 pod adresem 192.168.10.250
- Dzięki temu administratorzy mogą zarządzać switchem z VLAN Admin

⚠️ **UWAGA:** Po zmianie IP switcha, ponownie połącz się pod nowym adresem: http://192.168.10.250

---

## KROK 9: Zapisanie konfiguracji

**Menu:** System Tools → Backup & Restore

1. Kliknij: **Backup**
2. Zapisz plik konfiguracyjny na dysku (np. `tplink-vlan-config.bin`)

✅ Backup pozwoli przywrócić konfigurację w przypadku resetu

---

## KROK 10: Reset do ustawień fabrycznych (gdyby coś poszło nie tak)

### Metoda 1: Przycisk RESET
1. Wyłącz switch
2. Przytrzymaj przycisk **RESET** (na tylnym panelu)
3. Włącz switch (trzymając RESET przez 10 sekund)
4. Puść przycisk – switch zresetuje się do ustawień fabrycznych

### Metoda 2: GUI
**Menu:** System Tools → Factory Defaults
1. Kliknij: **Restore**
2. Potwierdź reset

---

## KROK 11: Konfiguracja PORT 8 (TRUNK do D-Link)

**Menu:** VLAN → 802.1Q VLAN → Port Config

### Port 8 – Trunk (połączenie z D-Link DGS-1210-16 port 1)

⚠️ **UWAGA:** Jeśli skonfigurowałeś już port 8 jako access VLAN 30 w KROKU 6, teraz zmień go na TRUNK!

| Port | VLAN 1 | VLAN 10 | VLAN 20 | VLAN 30 | PVID |
|------|--------|---------|---------|---------|------|
| 8    | Tagged | **Tagged** | **Tagged** | **Tagged** | 1    |

**Szczegóły:**
- **VLAN 10:** Tagged
- **VLAN 20:** Tagged
- **VLAN 30:** Tagged
- **PVID:** 1 (domyślny)
- **Ingress Filtering:** Enabled (opcjonalnie)

**Wyjaśnienie:**
- Port 8 przesyła ramki VLAN 10, 20, 30 z tagami 802.1Q do switcha D-Link
- D-Link rozdziela ruch na porty access zgodnie z VLAN
- Port 8 służy JEDNOCZEŚNIE jako trunk między switchami (nie może być access!)

Kliknij: **Apply**

---

## Tabela podsumowująca konfigurację portów

| Port | VLAN | Typ | PVID | Zastosowanie |
|------|------|-----|------|--------------|
| **1** | 10, 20, 30 | **Trunk** | 1 | Połączenie z MikroTik ether2 |
| **2** | 10 | Access | 10 | Komputer Admin 1 |
| **3** | 20 | Access | 20 | Komputer User 1 |
| **4** | 20 | Access | 20 | Komputer User 2 |
| **5** | 20 | Access | 20 | Komputer User 3 |
| **6** | 30 | Access | 30 | Komputer Guest 1 |
| **7** | 30 | Access | 30 | Komputer Guest 2 |
| **8** | 10, 20, 30 | **Trunk** | 1 | Połączenie z D-Link port 1 |

---

## Rozwiązywanie problemów

### Problem: Brak dostępu do GUI po włączeniu 802.1Q
**Przyczyna:** Switch zmienił VLAN zarządzania

**Rozwiązanie:**
1. Podłącz się do portu w VLAN 1 (jeśli został)
2. Lub zresetuj switch przyciskiem RESET
3. Lub ustaw IP komputera na 192.168.0.x i połącz się przez port access

### Problem: Trunk do MikroTik nie działa (brak komunikacji między VLAN)
**Przyczyna:** Port 1 nie ma wszystkich VLAN jako Tagged

**Rozwiązanie:**
1. Sprawdź Port Config → Port 1
2. Upewnij się, że VLAN 10, 20, 30 są **Tagged**
3. Sprawdź kabel między TP-Link (port 1) a MikroTik (ether2)

### Problem: Trunk do D-Link nie działa
**Przyczyna:** Port 8 nie jest skonfigurowany jako trunk

**Rozwiązanie:**
1. Sprawdź Port Config → Port 8
2. Upewnij się, że VLAN 10, 20, 30 są **Tagged**
3. Sprawdź kabel między TP-Link (port 8) a D-Link (port 1)
4. Sprawdź czy D-Link port 1 jest typu Trunk (Zobacz: dlink-config-guide.md)

### Problem: Komputer w VLAN nie dostaje IP
**Przyczyna:** PVID nie jest ustawiony poprawnie

**Rozwiązanie:**
1. Sprawdź Port Config → Port X
2. Ustaw PVID zgodnie z tabelą (porty 2-3: PVID 10, porty 4-6: PVID 20, itd.)
3. Upewnij się, że dany VLAN ma **Untagged** na tym porcie

---

## Polecenia CLI (jeśli preferujesz konsolę)

TP-Link T1500G obsługuje interfejs CLI przez konsolę szeregową lub Telnet/SSH (jeśli włączone).

### Przykładowe polecenia CLI:

```
# Włączenie 802.1Q VLAN
enable
configure
vlan database
vlan 10 name Admin
vlan 20 name Users
vlan 30 name Guests
exit

# Konfiguracja Port 1 (Trunk)
interface gigabitEthernet 1/0/1
switchport mode trunk
switchport trunk allowed vlan add 10,20,30
exit

# Konfiguracja Port 2 (Access VLAN 10)
interface gigabitEthernet 1/0/2
switchport mode access
switchport access vlan 10
exit

# Konfiguracja Port 8 (Trunk do D-Link)
interface gigabitEthernet 1/0/8
switchport mode trunk
switchport trunk allowed vlan add 10,20,30
exit

# Zapisanie konfiguracji
copy running-config startup-config
```

⚠️ **UWAGA:** Składnia CLI może się różnić w zależności od wersji firmware. Zalecane jest używanie GUI.

---

## Dokumentacja dodatkowa

- **Podręcznik użytkownika:** https://www.tp-link.com/pl/support/download/t1500g-8t/
- **Firmware:** Sprawdź aktualizacje na stronie producenta
- **802.1Q VLAN:** Standard IEEE definiujący tagowanie VLAN

---

**Koniec instrukcji konfiguracji TP-Link T1500G-8T**
