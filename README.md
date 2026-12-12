# FACS – FLYers Adventure Construction Set

![FLYers Adventure Construction Set](logo.png)

Editor a engine pro tvorbu textových her (textovek) pro Atari 800 XE a 130 XE.

Editor běží v prohlížeči, i na mobilu, a hotovou hru exportuje jako spustitelný soubor `.xex`.

## Spuštění

- **Online:** otevřete stránku projektu na GitHub Pages.
- **Offline:** stáhněte `index.html` a otevřete ho v prohlížeči. Nic dalšího není potřeba.

Rozpracovaná hra se ukládá v prohlížeči. Jako zálohu ji můžete uložit a načíst ze souboru JSON.

## Co editor umí

- místnosti, východy, předměty (nositelné i statické) a jejich stavy
- podmínky (příznaky) a akce pro příkazy Vzít, Položit, Použít, Otevři, Zavři, Dej a Prozkoumat
- přesuny předmětů (do inventáře, do místnosti, nikam) v akcích i v popiscích
- úvodní obrazovku se scrollerem
- limit inventáře a volbu, zda se mají vypisovat názvy místností
- seznam příkazů s možností doplnit vlastní slova (třeba PODEJ k DEJ)
- vlastní znakovou sadu (soubor 1024 B)
- kartu „Hrát“ pro vyzkoušení hry přímo v editoru
- export do XEX pro Atari 800 XE (64 KB) a 130 XE (přídavné banky paměti)

## Hra na Atari

- Nahoře běží scroller řízený přerušením (VBI).
- Pod ním je textové okno na 25 řádků, text přibývá zespodu.
- Dole je řádek `ZADEJ PRIKAZ:`.
- Příkazy lze zkracovat, třeba `POU KLI` znamená `POUZIJ KLIC`. Hra příkaz vypíše celý.

## Struktura

| Soubor | Obsah |
|---|---|
| `index.html` | editor, včetně přeloženého enginu |
| `logo.png` | logo projektu |
| `engine/engine.asm` | zdrojový kód enginu (6502) |
| `engine/asm6502.py` | jednoduchý assembler, kterým se engine překládá |

© 2026 FLYers
