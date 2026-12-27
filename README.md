# FACS – FLYers Adventure Construction Set

![FLYers Adventure Construction Set](logo.png)

FACS je editor textových her (textovek) pro Atari 800 XE, 130 XE a Atari s pamětí 320 KB. Hru v něm poskládáš z místností, předmětů a podmínek. Vyzkoušíš ji přímo v editoru a vyexportuješ jako soubor `.xex`, který spustíš na Atari nebo v emulátoru.

**Otevři na počítači nebo na telefonu: [flyerscze.github.io/FACS](https://flyerscze.github.io/FACS/)**

Offline stačí stáhnout `index.html` a otevřít ho v prohlížeči. Logo i engine jsou uvnitř souboru, nic dalšího není potřeba.

Editor si rozpracovanou hru průběžně ukládá v prohlížeči. Když ho zavřeš a znovu otevřeš ve stejném prohlížeči, hra tam bude. Pro jistotu si ale dělej zálohy do souboru (viz Ukládání a správa hry).

FACS má i anglickou verzi pro textovky v angličtině: [flyerscze.github.io/FACS/en](https://flyerscze.github.io/FACS/en/). Má vlastní engine s anglickými příkazy a hláškami (NORTH, TAKE, EXAMINE, YOU SEE: …) a vlastní návod.

Obě verze v jednom souboru jsou na [flyerscze.github.io/FACS/FACS.html](https://flyerscze.github.io/FACS/FACS.html). Jazyk se přepíná vlaječkami bez internetu a soubor si pamatuje naposledy zvolený jazyk. Česká a anglická rozpracovaná hra se ukládají zvlášť a nepomíchají se.

## Novinky

Novinky podle data, nejnovější nahoře. Rozklikni datum a uvidíš všechny verze z toho dne.

<details markdown="1">
<summary>27. 12. 2026</summary>

- **ver. 1.179 (EN 1.16):** export XEX 320 KB pro Atari s rozšířenou pamětí; hra si při nahrávání sama najde banky (Compy Shop, Rambo i větší rozšíření); hláška po exportu ukáže velikost textů.
- **ver. 1.178 (EN 1.15):** oprava: Načíst teď načte i stejný soubor vybraný podruhé po sobě.
- **ver. 1.177 (EN 1.14):** Smrt a Výhra u místnosti mají podmínky a vlastní text; oprava: po druhé smrti nebo výhře v jedné hře se předměty nevracely na původní místa.
- **ver. 1.176 (EN 1.13):** hlášky VZAL JSI a POLOZIL JSI píšou název podle stavu (HORICI LOUC), odpočet spuštěný od začátku hry ubírá tah už prvním příkazem, export pro MADS obsahuje i postavy a odpočty.
- **ver. 1.175 (EN 1.12):** Tma u místnosti, světlo z předmětů (viz [Místnosti a směry](#místnosti-a-směry)).
- **ver. 1.174 (EN 1.11):** kapitola Novinky v návodu v editoru je zvýrazněná červeně.
- **ver. 1.173 (EN 1.10):** kapitola Novinky v návodu.
- **ver. 1.172 (EN 1.09):** záložka [Postavy](#postavy) (řádek STOJI ZDE, postava ve více místnostech, pohyblivé postavy), záložka [Odpočty a počítání tahů](#odpočty-a-počítání-tahů) (omezený počet tahů po spuštění, příkaz TAHY, počet tahů na konci hry), engine ve dvou částech a víc místa pro další funkce.
- **ver. 1.171 (EN 1.08):** POMOC ve hře ukazuje všechny příkazy, MLUV pozná i MLUV S PAPOUSKEM a opakuje plné jméno, u kódů a hesel volba Opakovat, export pro MADS doplněný o nové funkce.
- **ver. 1.170 (EN 1.07):** záložka Mluv: MLUV STRAZ nebo MLUV SE STRAZI (viz [Akce u příkazů](#akce-u-příkazů-a-přesuny-předmětů)).
- **ver. 1.169 (EN 1.06):** záložka [Kódy a hesla](#kódy-a-hesla): ZADEJ KOD 2741 a REKNI SEZAM, smrt při špatné odpovědi.
- **ver. 1.168 (EN 1.05):** Výhra u místnosti (viz [Místnosti a směry](#místnosti-a-směry)).
- **ver. 1.167 (EN 1.04):** smrt u směru, když podmínka neplatí.
- **ver. 1.166 (EN 1.03):** Smrt u místnosti, po konci hry začne nová hra od začátku.

</details>

<details markdown="1">
<summary>12. 12. 2026</summary>

- **ver. 1.165 (EN 1.00–1.02):** anglická verze FACS, vlaječky pro přepínání jazyka, obě verze v jednom souboru FACS.html.

</details>

## Obsah

1. [Novinky](#novinky)
2. [Popis programu](#popis-programu)
3. [Ukládání a správa hry](#ukládání-a-správa-hry)
4. [Nastavení textovky a úvodní obrazovka](#nastavení-textovky-a-úvodní-obrazovka)
5. [Místnosti a směry](#místnosti-a-směry)
6. [Předměty](#předměty)
7. [Postavy](#postavy)
8. [Podmínky (příznaky)](#podmínky-příznaky)
9. [Akce u příkazů a přesuny předmětů](#akce-u-příkazů-a-přesuny-předmětů)
10. [Kódy a hesla](#kódy-a-hesla)
11. [Odpočty a počítání tahů](#odpočty-a-počítání-tahů)
12. [Seznam příkazů a vlastní slova](#seznam-příkazů-a-vlastní-slova)
13. [Vyzkoušení a export do XEX](#vyzkoušení-a-export-do-xex)
14. [Jak hra vypadá na Atari](#jak-hra-vypadá-na-atari)
15. [Příklad: zamčené dveře](#příklad-zamčené-dveře)
16. [Tipy](#tipy)
17. [Soubory v repozitáři](#soubory-v-repozitáři)

## Popis programu

Nahoře je **Název textovky**. Pojmenují se podle něj uložené a exportované soubory.

Pod ním jsou tři modrá zavírací menu: **Nastavení textovky**, **Ukládání a správa hry** a **Úvodní obrazovka**.

Pod logem vlevo jsou vlaječky: 🇨🇿 je zvýrazněná, 🇬🇧 přepne na anglickou verzi. Vpravo je modré tlačítko **Návod**, které otevře tenhle návod přímo v editoru, i s obrázky.

Pod čarou jsou záložky, ve kterých hru stavíš: **Místnosti, Předměty, Postavy, Podmínky**, příkazy **Vzít, Položit, Použít, Otevři, Zavři, Dej, Mluv**, pak **Kódy a hesla**, **Odpočty**, dál **Seznam příkazů** a nakonec **Hrát**.

<img src="docs/img/01_hlavni.png" alt="Horní část editoru" width="380">

## Ukládání a správa hry

Všechno kolem souborů najdeš v modrém menu **Ukládání a správa hry**.

<img src="docs/img/02_ukladani.png" alt="Menu Ukládání a správa hry" width="380">

| Tlačítko | Co dělá |
| --- | --- |
| Uložit | Stáhne celou hru jako soubor JSON. To je tvoje záloha. |
| Načíst | Otevře dříve uložený soubor JSON a hru z něj obnoví. |
| Import | Rozbalí pole pro JSON jako text: hru můžeš vypsat, zkopírovat nebo vložit z textu. Hodí se na telefonu, kde se soubory hůř přenášejí. |
| XEX | Vyexportuje hru pro Atari 800 XE (64 KB). |
| XEX 130XE | Vyexportuje hru pro Atari 130 XE. Texty se uloží do přídavných bank paměti, takže se vejde mnohem delší hra. |
| XEX 320 KB | Vyexportuje hru pro Atari s rozšířením paměti na 320 KB nebo víc. Texty se uloží až do 16 bank (asi 220 KB textů). |
| Export | Otevře záložku se zdrojákem pro assembler MADS a s JSON projektu ke zkopírování. |

Zálohuj tlačítkem **Uložit** po každé větší práci. Úložiště prohlížeče se dá smazat (vyčištěním dat prohlížeče), soubor JSON ne.

## Nastavení textovky a úvodní obrazovka

**Nastavení textovky** platí pro celou hru:

- **Zobrazovat názvy místností:** když je zaškrtnuté, hra nad popisem místnosti vypíše její název. Odškrtni, pokud chceš jen popis.
- **Maximální počet předmětů v inventáři:** 0 znamená bez omezení. Když je limit naplněný, hra na SEBER odpoví „TOLIK VECI NEPOBERES.“ Přesuny předmětů do inventáře limit nehlídá.
- **Znaková sada:** soubor písma (přesně 1024 bajtů). Editor si ho uloží a použije v textovce. Tlačítkem Odebrat se vrátíš k písmu Atari.

Barvy jsou pevné: černé pozadí a bílé písmo.

**Úvodní obrazovka** se ukáže po spuštění hry a čeká na stisk klávesy. Stačí vyplnit jedno pole a úvodní obrazovka se zapne.

| Pole | Poznámka |
| --- | --- |
| Scroller nahoře | Max. 70 znaků. Za tvůj text se automaticky připíše „FLYers Text Engine (c)2026 fly.atari.org“. Scroller běží i během hry. |
| Název (3 řádky) | Na střed obrazovky. |
| Autoři a datum (6 řádků) | Na střed. |
| Volné řádky (7 řádků) | Na střed, každý max. 40 znaků. |

Prázdný řádek se ve hře ukáže jako mezera, takže s ním můžeš rozvrhnout text.

## Místnosti a směry

V záložce **Místnosti** tlačítkem **+ Místnost** přidáš místnost a v poli **Startovní místnost** vybereš, kde hra začíná.

Každá místnost má:

- **ID (bez mezer):** krátký kód, třeba `01` nebo `sklep`. Podle něj se na místnost odkazují směry a předměty.
- **Název:** vypíše se ve hře nad popisem (pokud je zapnuté Zobrazovat názvy místností).
- **Popis místnosti (základní popisek):** text, který hráč uvidí, když do místnosti vejde nebo napíše SITUACE.
- **+ Další popisek:** jiný text místnosti, který platí jen za určitých podmínek. Když podmínky platí, nahradí základní popis. Platí poslední popisek v seznamu, jehož podmínky jsou splněné. Další popisek může mít i **Přesuny předmětů** (třeba po rozsvícení se v místnosti objeví bedna).
- **Smrt:** hráč po vstupu do místnosti zemře. Po zaškrtnutí se otevře panel s **podmínkami smrti** (+ Podmínka, musí platit všechny) a **textem smrti**. Smrt nastane, jen když podmínky platí, třeba „nemá u sebe MASKA“ v plynové jeskyni; jinak se místnost chová normálně. Bez podmínek nastane hned po vstupu. Hra vypíše popis místnosti, prázdný řádek, text smrti (je-li vyplněný) s prázdným řádkem, KONEC HRY, počet tahů a STISKNI KLAVESU. Po stisku klávesy začne nová hra od začátku: hráč je ve startovní místnosti, předměty jsou na původních místech a podmínky jsou vynulované.
- **Výhra:** hráč po vstupu do místnosti vyhraje. Panel má **podmínky výhry** (třeba „má u sebe POKLAD“) a **text výhry** s gratulací. Výhra nastane, jen když podmínky platí; bez podmínek hned po vstupu. Hra vypíše popis místnosti, prázdný řádek, text výhry s prázdným řádkem, VYHRAL JSI!, počet tahů a STISKNI KLAVESU, a pak začne nová hra. Smrt a Výhra se vylučují: když zaškrtneš jednu, druhá se odškrtne.

  <img src="docs/img/14_vyhra.png" alt="Výhra s podmínkou POKLAD a textem výhry" width="380">

- **Tma:** v místnosti je tma a bez světla hráč nic nevidí. Po zaškrtnutí se otevře panel:
  - **Popis ve tmě:** co hra vypíše místo popisu, třeba „JE TU TMA, CITIS VLHKY VZDUCH.“. Když ho nevyplníš, vypíše JE TU TMA.
  - **Ve tmě vypsat:** Popis, Stojí zde, Vidíš zde, Můžeš jít. Co nezaškrtneš, to se ve tmě nevypíše. Třeba jen Můžeš jít: hráč uvidí text tmy a směry.
  - **Ruší tmu:** tlačítkem **+ Předmět** přidáš předmět, který svítí, a vedle vybereš jeho stav. Třeba LOUC ve stavu „1: HORICI LOUC“ svítí, jen když je zapálená; „jakýkoli stav“ svítí vždy. Stačí kterýkoli předmět ze seznamu, když ho má hráč u sebe nebo leží v místnosti. Nová tmavá místnost převezme předměty z předchozí tmavé místnosti.
  - Ve tmě bez zaškrtnutého Vidíš zde nejde nic vzít: hra odpoví VE TME NIC NENAJDES. Odejít z místnosti jde vždy. Se světlem se místnost vypíše normálně.

  <img src="docs/img/13_tma.png" alt="Tmavá místnost: popis ve tmě, co vypsat a louč, která ruší tmu" width="380">

**Směry** jsou sever, jih, východ, západ, nahoru a dolů. U každého směru nastavíš:

- **Cíl:** místnost, kam směr vede.
- **Podmínky směru:** cesta platí, jen když jsou splněné (třeba odemčené dveře).
- **Zpráva, když cesta neplatí:** co hra napíše, když podmínky splněné nejsou, třeba „DVERE JSOU ZAMCENE!“.
- **Smrt (u směru):** když je zaškrtnutá a podmínky směru neplatí, zpráva se vypíše jako smrt: pod ní prázdný řádek, KONEC HRY a STISKNI KLAVESU, a pak začne nová hra. Bez zaškrtnutí hráč jen zůstane stát. Hodí se třeba na „VE TME JSI SPADL DO JAMY.“, když hráč nemá lampu.

<img src="docs/img/03_mistnost.png" alt="Místnost se směrem na sever s podmínkou" width="380">

## Předměty

V záložce **Předměty** jsou dva druhy předmětů:

- **Nositelný** (klíč, lampa, mince): hráč ho může sebrat, položit a dát.
- **Statický** (dveře, truhla, socha): zůstává v místnosti, dá se jen prozkoumat, použít, otevřít a zavřít.

U předmětu vyplňuješ:

- **Příznak:** výchozí stav předmětu, nastaví se při startu hry. Doporučený tvar je tři písmena názvu a číslo, třeba `kli0`. Dokud chybí, pole svítí červeně.
- **Název (jak se píše do hry):** slovo, které hráč napíše, třeba KLIC. Bez háčků a čárek.
- **Popisek:** co hra vypíše na PROZKOUMEJ.
- **Umístění:** kde předmět je na začátku hry: v místnosti, u hráče (INV), nebo nikde. Předmět „nikde“ se může později objevit přesunem.

**Další popisky (Prozkoumat)** jsou jiné texty pro PROZKOUMEJ, které platí jen za určitých podmínek. Platí poslední popisek, jehož podmínky jsou splněné. Popisek může nastavit **Vzniklé podmínky** a mít **Přesuny předmětů** (prozkoumáš truhlu a najdeš kompas).

**Další možnost předmětu** mění název a popis předmětu podle příznaku. Příklad: KLIC s příznakem `kli1` se změní na ZLOMENY KLIC. Platí poslední možnost, jejíž příznak je nastavený.

<img src="docs/img/04_predmet.png" alt="Statický předmět DVERE s další možností" width="380">

Ve hře se předměty v místnosti vypisují jako „VIDIS ZDE: …“, prázdná místnost jako „VIDIS ZDE: NIC.“ Inventář hra vypíše jako „MAS U SEBE: …“.

## Postavy

V záložce **Postavy** tlačítkem **+ Postava** založíš postavu: strážce, hostinského, kočku. Postava se ve hře vypíše na zvláštním řádku **STOJI ZDE:** nad VIDIS ZDE. Když v místnosti žádná postava není, řádek STOJI ZDE se nevypíše.

| Pole | Význam |
| --- | --- |
| Příznak | Výchozí stav postavy, stejně jako u předmětu. |
| Jméno | Slovo, které hráč píše, třeba STRAZ. |
| Popisek | Co hra vypíše na PROZKOUMEJ. |
| Umístění | Zaškrtneš místnosti, kde postava je. |
| Pohyblivá postava | Nezaškrtnutá postava stojí ve všech zaškrtnutých místnostech najednou. Zaškrtnutá postava je vždy v jedné z nich a po každém přechodu hráče se náhodně objeví v jiné. |

<img src="docs/img/11_postavy.png" alt="Pohyblivá postava KOCKA v záložce Postavy" width="380">

S postavou jde mluvit (záložka Mluv), prozkoumat ji a použít na ni předmět. Sebrat ji nejde, hra odpoví TOHLE SE NEDA VZIT. Přesunem „nikde“ (třeba v akci Mluv) postava odejde a už se neobjeví.

```
ULICE
UZKA ULICE.

MOZNE SMERY: VYCHOD, ZAPAD
STOJI ZDE: STRAZ, KOCKA.
VIDIS ZDE: NIC.
```

## Podmínky (příznaky)

Příznak je vypínač, který si hra pamatuje: buď platí, nebo neplatí. Pomocí příznaků hra ví, že jsou dveře odemčené, lampa rozsvícená nebo klíč zlomený.

- **Kde příznak vznikne:** při startu (příznak předmětu, třeba `kli0`), nebo když se provede akce či další popisek, který ho má ve **Vzniklých podmínkách**.
- **Kde se příznak hlídá:** v podmínkách akcí, popisků a směrů. Musí platit všechny podmínky najednou.
- **Příznaky jednoho předmětu se vylučují:** když se nastaví `kli1`, příznak `kli0` se sám zruší. Tak se předmět přepne do nového stavu.

Záložka **Podmínky** ukazuje všechny příznaky ve hře a kde se používají. Můžeš tu přidat i vlastní příznak, který nepatří žádnému předmětu (třeba `svetlo`).

Tip: pojmenovávej příznaky podle předmětu a stavu (`dve0` zamčené, `dve1` odemčené). V nabídkách je pak hned jasné, co znamenají.

## Akce u příkazů a přesuny předmětů

Záložky **Vzít, Položit, Použít, Otevři, Zavři, Dej a Mluv** určují, co se stane, když hráč příkaz použije na předmět. Akce jsou seskupené podle předmětu. Ve Vzít, Položit a Dej jsou jen nositelné předměty.

**Mluv** funguje stejně jako Dej, jen místo předmětu vybereš postavu. Postava je statický i nositelný předmět (strážce, papoušek). Hráč píše `MLUV STRAZ` nebo `MLUV SE STRAZI`. Když postava nemá žádnou akci, hra odpoví ODPOVEDI SE NEDOCKAS. Když postava v místnosti ani u hráče není, odpoví NIKDO TAKOVY TU NENI., a bez jména S KYM MAM MLUVIT? Hra přeskočí slovo SE nebo S a zkusí jméno i bez jednoho nebo dvou posledních písmen a nakonec podle prvních 4 písmen, takže STRAZI najde STRAZ a PAPOUSKEM najde PAPOUSEK. Pozor jen na postavy, jejichž jména začínají stejnými 4 písmeny.

Každá akce má:

| Pole | Význam |
| --- | --- |
| Předmět | Na co hráč příkaz použije. |
| Musíš mít u sebe | Akce platí, jen když má hráč předmět v inventáři. |
| Kombinace s dalším předmětem | Pro POUZIJ X NA Y, třeba klíč na dveře. |
| Kde používáš | Jen v určité místnosti, nebo kdekoli. |
| Podmínky akce | Příznaky, které musí platit. |
| Text akce | Co hra vypíše. |
| Vzniklé podmínky | Příznaky, které akce nastaví. |
| Přesuny předmětů | Předměty, které akce přesune: do inventáře, do místnosti, nebo nikam. |

<img src="docs/img/05_akce.png" alt="Akce v záložce Použít: klíč na dveře" width="380">

**Pořadí akcí:** akce se berou odzadu, takže ta níž v seznamu má přednost. Akci s podmínkou dej pod akci bez podmínky.

**Přesuny předmětů** najdeš v akcích a v dalších popiscích předmětů i místností. Předmět vybereš ze seznamu nebo napíšeš jeho název. Do inventáře nebo do místnosti se přesune jen předmět, který je zrovna nikde, takže odměna vznikne jen jednou. Zmizet (nikde) může předmět odkudkoli.

## Kódy a hesla

V záložce **Kódy a hesla** zadáš kód nebo heslo a hra pozná, jestli ho hráč napsal správně. Kód se zadává příkazem `ZADEJ KOD 2741` (trezor, zámek, poklop), heslo příkazem `REKNI SEZAM` (stráž, hádanka, kouzelné slovo). Funguje i kratší `ZADEJ 2741`.

Tlačítkem **+ Kód nebo heslo** přidáš novou kartu. V nadpisu karty je název a správná odpověď.

| Pole | Význam |
| --- | --- |
| Název | Jen pro tebe, třeba „Kód poklopu“. Ve hře se nevypisuje. |
| Typ | Kód (ZADEJ KOD), nebo Heslo (REKNI). ZADEJ KOD kontroluje jen kódy, REKNI jen hesla. |
| Správná odpověď | Číslice i písmena, u hesla i víc slov. |
| Kde platí | Místnost, ve které kód platí, nebo kdekoli. |
| Podmínky | Stejné jako u akcí. Dokud neplatí, správná odpověď se bere jako špatná, ale nikdy nezabíjí. |
| Text, když je to správně | Co hra vypíše. Prázdné pole = SPRAVNE. |
| Text, když je to špatně | Prázdné pole = SPATNY KOD., u hesla TO NENI SPRAVNE HESLO. |
| Smrt při špatné odpovědi | Špatná odpověď hráče zabije: text, prázdný řádek, KONEC HRY a nová hra. |
| Opakovat | Kód nebo heslo reaguje pokaždé a nikdy není vyřešené. Hodí se na vtipné odpovědi, které se mají opakovat. |
| Vzniklé podmínky | Příznaky, které správná odpověď nastaví (stejné jako u akcí). |
| Přesuny předmětů | Předměty, které správná odpověď přesune (stejné jako u akcí). |

<img src="docs/img/10_kody.png" alt="Záložka Kódy a hesla s rozbalenou kartou Kód poklopu" width="380">

Jak se kódy chovají ve hře:

- Háčky, čárky, velikost písmen a mezery navíc nevadí. Odpověď ale musí být celá, tady se nezkracuje na 3 písmena.
- Vyřešený kód už znovu nereaguje a nezabíjí, hra odpoví TO UZ MAS ZA SEBOU. Po nové hře je zase nevyřešený. Výjimka je kód nebo heslo se zaškrtnutým Opakovat.
- Víc kódů v jedné místnosti: zkontrolují se všechny nevyřešené daného typu. Když nesedí žádný, platí špatný text a smrt z toho, který je v seznamu nejníž.
- Když v místnosti žádný kód není, hra odpoví TADY NENI KAM ZADAT KOD., u hesla NIKDO TI NEODPOVEDEL.
- Příkaz bez odpovědi: JAKY KOD?, u hesla CO MAM RICT?
- Celý příkaz se musí vejít do řádku (25 znaků). Když je odpověď moc dlouhá, editor tě na kartě červeně upozorní.

Příznaky z kódů a hesel uvidíš i v záložce **Podmínky**.

## Odpočty a počítání tahů

Hra počítá tahy. Tah je každý příkaz, kterému hra rozumí. Počet tahů hra vypíše na konci hry (pod KONEC HRY nebo VYHRAL JSI!) a kdykoli na příkaz **TAHY**. Při nové hře se počítá znovu od nuly.

V záložce **Odpočty** tlačítkem **+ Odpočet** nastavíš, že hráč má od určité chvíle jen omezený počet tahů. Třeba použije rozbušku a má 3 tahy na útěk do úkrytu.

| Pole | Význam |
| --- | --- |
| Název | Jen pro tebe, třeba „Bomba“. |
| Spouštěcí příznak | Odpočet začne, jakmile se tento příznak nastaví (akcí, kódem, heslem, mluvením nebo popiskem). |
| Počet tahů | Kolik tahů hráč od té chvíle má (1 až 254). |
| Podmínky zastavení | Když se splní, odpočet skončí bez následků, třeba m:03 = hráč doběhl do místnosti 03. |
| Text, když vyprší | Co hra vypíše, když tahy dojdou. |
| Smrt, když vyprší | Hráč zemře: text, prázdný řádek, KONEC HRY, počet tahů a nová hra. |
| Vzniklá podmínka | Bez smrti se po vypršení nastaví tento příznak (třeba svíčka dohoří a nastaví se tma). |
| Hlásit zbývající tahy | Hra na posledních tazích vypíše ZBYVAJICI TAHY: 3, 2, 1. |

<img src="docs/img/12_odpocty.png" alt="Odpočet Bomba v záložce Odpočty" width="380">

Odpočet běžící od začátku hry: spouštěcí příznak nastav v záložce Podmínky jako nastavený na začátku hry. Odpočet pak běží od začátku: tah ubírá už první příkaz hráče.

## Seznam příkazů a vlastní slova

Záložka **Seznam příkazů** ukazuje všechny příkazy, kterým hra rozumí. Každý je zavírací menu: v nadpisu je hlavní tvar, v závorce vestavěné zkratky a počet slov, která jsi doplnil.

| Příkaz | Vestavěné tvary |
| --- | --- |
| SEVER, JIH, VYCHOD, ZAPAD, NAHORU, DOLU | S, J, V, Z, N, D |
| SITUACE | |
| INVENTAR | I |
| SEBER | VEZMI |
| POLOZ, POUZIJ, PROZKOUMEJ | |
| OTEVRI, ZAVRI | OTEVRIT, ZAVRIT |
| DEJ | DAT |
| POMOC | HELP |
| ZADEJ KOD | ZADEJ |
| REKNI | |
| MLUV | |
| TAHY | |

Po rozkliknutí máš pět políček „další výraz“. Do každého napiš jedno slovo bez háčků, třeba u DEJ `PODEJ` a `VENUJ`, u SITUACE `CEKEJ`. Takové slovo dělá přesně totéž co hlavní příkaz.

- Slova jdou zkracovat na začátek, aspoň 3 písmena: `POU KLI` znamená POUZIJ KLIC.
- Vestavěná slova mají při zkracování přednost.
- Když slovo patří jinému příkazu nebo obsahuje něco jiného než písmena, editor to červeně označí a do hry ho nedá.

<img src="docs/img/06_prikazy.png" alt="Seznam příkazů s doplněnými slovy" width="380">

## Vyzkoušení a export do XEX

Záložka **Hrát** spustí hru přímo v editoru (Testovací hra). Píšeš příkazy jako na Atari a hned vidíš, jestli akce, podmínky a přesuny fungují. Hru tu klidně zkoušej po každé změně.

Tlačítko **Hrát znovu od začátku** vrátí zkušební hru na start, rozpracovanou textovku nemaže. Na první klik se změní na „Opravdu začít znovu?“ a teprve druhý klik hru restartuje.

<img src="docs/img/07_hrat.png" alt="Záložka Hrát s ukázkovou hrou" width="380">

Když je hra hotová:

1. Otevři menu **Ukládání a správa hry**.
2. Klikni na **XEX** (Atari 800 XE), na **XEX 130XE**, když je hra dlouhá, nebo na **XEX 320 KB**, když se nevejde ani do 130 XE.
3. Stažený soubor `.xex` spusť na Atari, nebo v emulátoru (Altirra, Atari800, emulátor na telefonu). V emulátoru se otevírá jako binární soubor nebo program.

U 130 XE a 320 KB hláška po exportu ukáže i to, kolik KB textů hra má a v kolika bankách.

**XEX 320 KB:** hra pro Atari s rozšířenou pamětí. Při nahrávání si sama zjistí, jaké rozšíření počítač má: Compy Shop, Rambo i větší (576 KB, 1 MB, Ultimate 1MB). Když je paměti málo, napíše HRA POTREBUJE 320 KB PAMETI. Malá hra vyexportovaná jako 320 KB běží i na obyčejném 130 XE, pokud se vejde do jeho 4 bank. Soubor je velký (16 KB na každou banku), proto ho spouštěj z obrazu ATR, SIO2SD nebo v emulátoru. V Atari800 zvol 320XE (Compy Shop) nebo Rambo, v Altirře rozšíření paměti 320 KB.

Výsledek exportu ukáže záložka **Export** (v menu Ukládání a správa hry): velikost souboru, upozornění na drobnosti (třeba přesouvaný předmět, který ve hře není), nebo „XEX se nepodařil“ i s důvodem, třeba příliš dlouhý scroller.

## Jak hra vypadá na Atari

Obrazovka je rozdělená shora dolů takhle:

1. **Scroller:** běžící text z úvodní obrazovky. Jede pořád dokola, i během hry.
2. Prázdný řádek.
3. **Textové okno (25 řádků):** nový text přibývá dole a starší odjíždí nahoru.
4. Prázdný řádek.
5. **Řádek pro příkazy:** `ZADEJ PRIKAZ:` a kurzor. Vejde se 25 znaků.

<img src="docs/img/08_atari_uvod.png" alt="Úvodní obrazovka na Atari" width="380"> <img src="docs/img/09_atari_hra.png" alt="Herní obrazovka na Atari" width="380">

Výpis místnosti vypadá takhle:

```
SKLEP
JSI VE SKLEPE.

MOZNE SMERY: SEVER
VIDIS ZDE: KLIC.

>SEBER KLIC
```

Když jsou v místnosti postavy, je nad VIDIS ZDE ještě řádek STOJI ZDE: s jejich jmény.

Po Returnu hra zopakuje příkaz do textu v plném tvaru: zkrácené `pou kli` vypíše jako `>POUZIJ KLIC` a pod něj odpověď. Neznámý příkaz zopakuje, jak byl napsán, a odpoví „TOMU NEROZUMIM.“

## Příklad: zamčené dveře

Malá hra na 5 minut: hráč sebere klíč, odemkne dveře a projde na sever.

1. **Místnosti:** přidej `01` Sklep a `02` Chodba. Startovní místnost je `01`.
2. **Směr:** ve Sklepu nastav sever, cíl `02`, podmínku směru `dve1` a zprávu „Dvere jsou zamcene!“.
3. **Předměty:** nositelný KLIC ve Sklepu (příznak `kli0`) a statické DVERE ve Sklepu (příznak `dve0`). U dveří přidej Další možnost: příznak `dve1`, název OTEVRENE DVERE.
4. **Akce v Použít:** předmět KLIC, kombinace DVERE, podmínka `dve0`, text „Odemcel jsi dvere.“, vzniklá podmínka `dve1`.
5. **Hrát:** napiš `SEBER KLIC`, `POU KLI NA DVE` a `S`. Hráč se ocitne v Chodbě.

## Tipy

- Názvy předmětů a slova piš bez háčků a čárek, hra je stejně vypíše velkými písmeny.
- Vybírej názvy, které se liší v prvních 3 písmenech, aby zkratky (`KLI`, `DVE`) byly jednoznačné.
- Akci s podmínkou dej v seznamu níž než akci bez podmínky.
- Po každé změně hru zkus v záložce Hrát a občas ulož zálohu (Uložit).

## Soubory v repozitáři

| Soubor | Obsah |
| --- | --- |
| `index.html` | editor, včetně přeloženého enginu |
| `FACS.html` | česká a anglická verze v jednom souboru, přepíná se vlaječkami |
| `en/` | anglická verze editoru a návod |
| `logo.png` | logo projektu |
| `engine/engine.asm` | zdrojový kód enginu (6502) |
| `engine/asm6502.py` | jednoduchý assembler, kterým se engine překládá |
| `docs/img/` | obrázky k tomuto návodu |

© 2026 FLYers
