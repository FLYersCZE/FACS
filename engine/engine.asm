; Textovka – engine v1 (místnosti, směry, situace, inventář, sebrat, položit)
; Data na $3000: NROOMS, START, NITEMS; místnosti od $3010 (8 B: N,S,E,W,U,D,descLo,descHi)
; předměty od $3100 (8 B: místo, nameLo, nameHi, descLo, descHi, 0, 0, 0)
CIOV    = $E456
ICCOM   = $0342
ICBAL   = $0344
ICBAH   = $0345
ICBLL   = $0348
ICBLH   = $0349
ICAX1   = $034A
ICAX2   = $034B
INBUF   = $0600
INB1    = $0601
INB2    = $0602
INB3    = $0603
CUR     = $80
PTR     = $81
PTRH    = $82
VERB    = $84
LEN     = $87
ITI     = $88
FLAG    = $89
RP      = $A4
RPH     = $A5
IR      = $8B
IRH     = $8C
NP      = $8F
NPH     = $90
KK      = $91
TMP     = $92
WLEN    = $93
WSTART  = $8A
NOFF    = $8D
NLEN    = $8E
TP      = $95
ITEMBL  = $A0
ITEMBH  = $A1
ITPL    = $A2
ITPH    = $A3
ROOMBL  = $A6
ROOMBH  = $A7
ROFFL   = $A8
ROFFH   = $A9
HI32    = $AB
RULEBL  = $AC
RULEBH  = $AD
RUL_L   = $B2
RUL_H   = $B3
BESTL   = $B4
BESTH   = $B5
RPL2    = $B6
RPH2    = $B7
PWPL    = $B8
PWPH    = $B9
PORTB   = $D301
FLGL    = $BA
FLGH    = $BB
FYS     = $BC
TXSL    = $D2
TXSH    = $D3
PWBK    = $D4
SRCL    = $D5
SRCH    = $D6
CPL     = $C4
CPH     = $C5
CP2L    = $C6
CP2H    = $C7
TLPL    = $C0
TLPH    = $C1
SCRL    = $C2
SCRH    = $C3
TPH     = $96
WP      = $97
WPH     = $98
NROOMS  = $4000
STARTR  = $4001
NITEMS  = $4002
ROOMS   = $4010
; (zrušeno: ITEMS)
XCTAB   = $4600
XCP     = $D4
XCPH    = $D5
CDP     = $D6
CDPH    = $D7
CY      = $D8
TMP2    = $D9
NEWR    = $DA
DIRX    = $DB
PWIDX   = $9A
PWLEN   = $9C
PWCOL   = $EC
PWK     = $ED
RV      = $E6
BESTS   = $E9
BESTR   = $EA
SCORE   = $EB
ROOMXNM = $4303
ROOMXNMH = $4304
; (zrušeno: ITXTP)
R2_WHERE = $4A00
R2_INV  = $4A01
R2_FLAG2 = $4A02
TKI     = $E8
CHFL    = $9D
CHOSL   = $9E
CHOSH   = $9F
ROOMXN  = $4300
ROOMXL  = $4301
ROOMXH  = $4302
; (zrušeno: ITXPOP)
; (zrušeno: ITXPOPL)
; (zrušeno: ITXPOPH)
FSAVE   = $E4
SCNT    = $E2
SPTR    = $E0
SPTRH   = $E1
; (zrušeno: ITXBF)
; (zrušeno: ITXNST)
; (zrušeno: ITXSTL)
; (zrušeno: ITXSTH)
N2OFF   = $DC
N2LEN   = $DD
I1      = $DE
I2      = $DF
NRULES  = $4003
RULES   = $4900
R_VERB  = $4900
R_ITEM  = $4901
R_ITEM2 = $4902
R_CONDLO = $4903
R_CONDHI = $4904
R_TEXTLO = $4905
R_TEXTHI = $4906
R_FLAG  = $4907
; promenne kodu, hesel a MLUV mimo kod enginu (nastavuji se pred pouzitim)
CTYPE = $AA00
CLEN = $AA01
CSP = $AA02
CFOUND = $AA03
CSOLV = $AA04
CALR = $AA05
CNOK = $AA06
CI = $AA07
CN = $AA08
CLSTL = $AA09
CLSTH = $AA0A
FTSAV = $AA0B
DDEAD = $AA0C
LKPASS = $AA0D
CMCNT = $AA0E
TURNL = $AA2C
TURNH = $AA2D
NUML = $AA2E
NUMH = $AA2F
NUMF = $AA30
NUMX = $AA31
TMI = $AA32
TMN = $AA33
; stav odpoctu: $AA40+i (0 ceka, 1-254 zbyva tahu, 255 hotovo)
CDBUF = $AA10
; tma mistnosti
DARK = $AA34
DKMASK = $AA35
DKCNT = $AA36
DKST = $AA37
DKY = $AA38
DKTL = $AA39
DKTH = $AA3A
DKCUR = $AA3B
DKSI = $AA3C
DKSN = $AA3D
TMODE = $AA3E
RDTX = $AA3F

        .ORG $2000
START:  LDA #1
        STA $2F0
        LDA TXMODE
        CMP #2
        BEQ ST320
        LDA $400C
        AND #$01
        STA TXMODE
ST320:        LDA $400C
        AND #$FC
        STA $2C6
        STA $2C8
        LDA #$0E
        STA $2C5
        LDA #$FF
        STA $D301
        JSR CLRSCR
        JSR SETFNT
        JSR SETSCR
        JSR MEMCK
        LDA $400A
        STA FLGL
        LDA $400B
        STA FLGH
        LDA $4008
        STA RULEBL
        LDA $4009
        STA RULEBH
        LDA $4004
        STA ROOMBL
        LDA $4005
        STA ROOMBH
        LDA $4006
        STA ITEMBL
        LDA $4007
        STA ITEMBH
        LDA #0
        STA $52
        LDA #39
        STA $53
        LDX #0
        LDA #3
        STA ICCOM
        LDA #<EFILE
        STA ICBAL
        LDA #>EFILE
        STA ICBAH
        LDA #12
        STA ICAX1
        LDA #0
        STA ICAX2
        JSR CIOV
        LDX #$10
        LDA #12
        STA ICCOM,X
        JSR CIOV
        LDX #$10
        LDA #3
        STA ICCOM,X
        LDA #<KFILE
        STA ICBAL,X
        LDA #>KFILE
        STA ICBAH,X
        LDA #4
        STA ICAX1,X
        LDA #0
        STA ICAX2,X
        JSR CIOV
        JSR SETSCR
        JSR BUILDV
        JSR CLRSCR
        LDA STARTR
        STA CUR
        LDA #0
        STA ITI
BF1:    LDA ITI
        CMP NITEMS
        BCS BFEND
        JSR ITREC
        LDA IR
        TAX
        LDY #8
        LDA (IR),Y
        CMP #255
        BEQ BFN
        JSR SETFLG
BFN:    INC ITI
        JMP BF1
BFEND:  JSR SNAP
        JSR TARM
        LDA $400E
        ORA $400F
        BEQ NOTIT
        LDA $400E
        STA TLPL
        LDA $400F
        STA TLPH
        JSR TITLE
NOTIT:  LDA #1
        STA VON
        JSR CMOVE
        JSR LOOK
MAIN:   JSR GETLINE
        JSR PARSE
        JSR ECHO
        JSR DISPATCH
        JSR TICK
        JMP MAIN

DISPATCH:
        LDA LEN
        BEQ DSPRET
        LDA VERB
        BNE DSP1
        LDA #<M_NOTU
        STA PTR
        LDA #>M_NOTU
        STA PTRH
        JSR PRSTR
        JMP NEWLINE
DSPRET: RTS
DSP1:   INC TURNL
        BNE DSP1A
        INC TURNH
DSP1A:  LDA VERB
        CMP #7
        BCS DSP2
        JMP DOMOVE
DSP2:   CMP #7
        BNE DSP3
        JMP LOOK
DSP3:   CMP #8
        BNE DSP4
        JMP INV
DSP4:   CMP #9
        BNE DSP5
        JMP DOTAKE
DSP5:   CMP #11
        BNE DSP5A
        JMP USE
DSP5A:  CMP #14
        BNE DSP5B
        JMP USE
DSP5B:  CMP #15
        BNE DSP5C
        JMP USE
DSP5C:  CMP #16
        BNE DSP6
        JMP USE
DSP6:   CMP #12
        BNE DSP7
        JMP HELP
DSP7:   CMP #13
        BNE DSP7A
        JMP DOPROZ
DSP7A:  CMP #20
        BNE DSP7T
        JMP SAYTURNS
DSP7T:  CMP #19
        BNE DSP7B
        JMP USE
DSP7B:  CMP #17
        BCC DSP8
        JMP DOCODE
DSP8:   JMP DODROP

DOLOOK: JMP LOOK
DOINV:  JMP INV

DOMOVE: LDA VERB
        SEC
        SBC #1
        STA DIRX
        TAY
        JSR ROOMREC
        LDA (RP),Y
        BNE DM0
        LDA #<M_NOWAY
        STA PTR
        LDA #>M_NOWAY
        STA PTRH
        JSR PRSTR
        JMP NEWLINE
DM0:    STA NEWR
        LDY #14
        LDA (RP),Y
        LDX DIRX
        AND DBITS,X
        STA DDEAD
        JSR XCREC
        LDY #0
        LDA (XCP),Y
        STA CDP
        INY
        LDA (XCP),Y
        STA CDPH
        JSR CONDOK
        BNE DM1
        LDY #12
        LDA (XCP),Y
        STA PTR
        INY
        LDA (XCP),Y
        STA PTRH
        ORA PTR
        BNE DM2
        LDA #<M_LOCKED
        STA PTR
        LDA #>M_LOCKED
        STA PTRH
DM2:    JSR PRSTR
        LDA DDEAD
        BEQ DM3
        JSR NEWLINE
        JSR NEWLINE
        JMP DEATH
DM3:    JMP NEWLINE
DM1:    LDA NEWR
        STA CUR
        JSR CMOVE
        JMP LOOK

DOTAKE: LDA NLEN
        BNE TK0
        LDA #<M_TAKEWHAT
        STA PTR
        LDA #>M_TAKEWHAT
        STA PTRH
        JSR PRSTR
        JMP NEWLINE
TK0:    JSR DARKCK
        LDA #4
        JSR DKSHOW
        BNE TK0A
        LDA #<M_DARK
        STA PTR
        LDA #>M_DARK
        STA PTRH
        JSR PRSTR
        JMP NEWLINE
TK0A:   LDA #0
        STA ITI
TK1:    LDA ITI
        CMP NITEMS
        BCC TK1A
        JMP TKNO
TK1A:
        JSR ITREC
        JSR ISHERE
        BNE TK1B
        JMP TKN
TK1B:   JSR SETNP
        JSR MATCH
        BNE TKHIT
        JSR SETBASE
        JSR MATCH
        BEQ TKN
TKHIT:  LDA IR
        TAX
        LDY #15
        LDA (IR),Y
        BEQ TKOK
        LDA #<M_STAT
        STA PTR
        LDA #>M_STAT
        STA PTRH
        JSR PRSTR
        JMP NEWLINE
TKOK:   LDA $400D
        BEQ TKOK2
        JSR INVCNT
        CMP $400D
        BCC TKOK1
        LDA #<M_FULL
        STA PTR
        LDA #>M_FULL
        STA PTRH
        JSR PRSTR
        JMP NEWLINE
TKOK1:  LDA IR
        TAX
TKOK2:  LDY #0
        LDA #255
        STA (IR),Y
        LDA #9
        JSR RULEITEM
        BEQ TKDEFP
        JMP NEWLINE
TKDEFP: LDA #<M_TAKEN
        STA PTR
        LDA #>M_TAKEN
        STA PTRH
        JSR PRSTR
        JSR ITREC
        JSR SETNP
        JSR SETPTRNAME
        JSR PRSTR
        LDA #<M_DOT
        STA PTR
        LDA #>M_DOT
        STA PTRH
        JSR PRSTR
        JMP NEWLINE
TKN:    INC ITI
        JMP TK1
TKNO:   LDA #<M_NOHERE
        STA PTR
        LDA #>M_NOHERE
        STA PTRH
        JSR PRSTR
        JMP NEWLINE

DODROP: LDA NLEN
        BNE DD0
        LDA #<M_DROPWHAT
        STA PTR
        LDA #>M_DROPWHAT
        STA PTRH
        JSR PRSTR
        JMP NEWLINE
DD0:    LDA #0
        STA ITI
DD1:    LDA ITI
        CMP NITEMS
        BCS DDNO
        JSR ITREC
        LDY #0
        LDA (IR),Y
        CMP #255
        BNE DDN
        JSR SETNP
        JSR MATCH
        BNE DDHIT
        JSR SETBASE
        JSR MATCH
        BEQ DDN
DDHIT:  LDY #0
        LDA CUR
        STA (IR),Y
        LDA #10
        JSR RULEITEM
        BEQ DDDEFP
        JMP NEWLINE
DDDEFP: LDA #<M_DROPPED
        STA PTR
        LDA #>M_DROPPED
        STA PTRH
        JSR PRSTR
        JSR ITREC
        JSR SETNP
        JSR SETPTRNAME
        JSR PRSTR
        LDA #<M_DOT
        STA PTR
        LDA #>M_DOT
        STA PTRH
        JSR PRSTR
        JMP NEWLINE
DDN:    INC ITI
        JMP DD1
DDNO:   LDA #<M_NOHAVE
        STA PTR
        LDA #>M_NOHAVE
        STA PTRH
        JSR PRSTR
        JMP NEWLINE

; ---- místnost: popis a seznam předmětů ----
LOOK:   JSR ROOMREC
        LDA $400C
        AND #$02
        BNE LKNONM
        LDY #11
        LDA (RP),Y
        STA PTR
        INY
        LDA (RP),Y
        STA PTRH
        JSR PRSTR
        JSR NEWLINE
LKNONM: JSR DARKCK
        LDA DARK
        BEQ LKLT
        LDA DKTL
        STA PTR
        LDA DKTH
        STA PTRH
        JSR PRSTR
        JSR NEWLINE
        LDA DKMASK
        AND #1
        BEQ LKBL
LKLT:   JSR ROOMTEXT
        LDA CHOSL
        STA PTR
        LDA CHOSH
        STA PTRH
        JSR PRSTR
        JSR NEWLINE
LKBL:   JSR NEWLINE
        JSR ROOMREC
        LDY #13
        LDA (RP),Y
        BEQ LKALIV
; smrt/vyhra jen kdyz plati podminky (+42/43), pak jeji text (+44/45)
        LDY #42
        LDA (RP),Y
        STA CDP
        INY
        LDA (RP),Y
        STA CDPH
        JSR CONDOK
        BEQ LKALIV
        JSR ROOMREC
        LDY #44
        LDA (RP),Y
        STA PTR
        INY
        LDA (RP),Y
        STA PTRH
        ORA PTR
        BEQ LKEN
        JSR PRSTR
        JSR NEWLINE
        JSR NEWLINE
LKEN:   JSR ROOMREC
        LDY #13
        LDA (RP),Y
        CMP #2
        BNE LKDIE
        JMP WIN
LKDIE:  JMP DEATH
LKALIV: LDA #1
        JSR DKSHOW
        BEQ LKA2
        LDA CHML
        STA CP2L
        LDA CHMH
        STA CP2H
        JSR RMOVE2
LKA2:   LDA #8
        JSR DKSHOW
        BEQ LKA3
        JSR LOOKEX
LKA3:   LDA #2
        JSR DKSHOW
        BEQ LKA4
        LDA #1
        STA LKPASS
        JSR LKLIST
LKA4:   LDA #4
        JSR DKSHOW
        BEQ LKA5
        LDA #0
        STA LKPASS
        JSR LKLIST
LKA5:   JMP NEWLINE
; DKSHOW: A = bit masky (1 popis, 2 stoji zde, 4 vidis zde, 8 smery); A<>0 kdyz se ma vypsat
DKSHOW: LDX DARK
        BEQ DKSY
        AND DKMASK
        RTS
DKSY:   LDA #1
        RTS
; DARKCK: DARK=1 kdyz je mistnost tmava a zadny predmet ji nerusi
; zaznam tmy (mistnost +40/41): 0 maska, 1/2 text, 3 pocet svetel, pak dvojice (predmet, stav 0 = jakykoli)
DARKCK: LDA #0
        STA DARK
        JSR ROOMREC
        LDY #41
        LDA (RP),Y
        BNE DK0
        RTS
DK0:    STA CDPH
        DEY
        LDA (RP),Y
        STA CDP
        LDY #0
        LDA (CDP),Y
        STA DKMASK
        INY
        LDA (CDP),Y
        STA DKTL
        INY
        LDA (CDP),Y
        STA DKTH
        INY
        LDA (CDP),Y
        STA DKCNT
        LDA #4
        STA DKY
DKL:    LDA DKCNT
        BEQ DKON
        LDY DKY
        LDA (CDP),Y
        JSR ILOC
        CMP #255
        BEQ DKIN
        CMP CUR
        BNE DKNX
DKIN:   LDY DKY
        INY
        LDA (CDP),Y
        BEQ DKLIT
        STA DKST
        JSR CURST
        CMP DKST
        BEQ DKLIT
DKNX:   INC DKY
        INC DKY
        DEC DKCNT
        JMP DKL
DKON:   LDA #1
        STA DARK
DKLIT:  RTS
; CURST: A = aktualni stav predmetu ITPL (posledni stav s nastavenym priznakem, 0 = zakladni)
CURST:  LDA #0
        STA DKCUR
        LDY #9
        LDA (ITPL),Y
        BEQ CUX
        STA DKSN
        LDY #10
        LDA (ITPL),Y
        STA SPTR
        INY
        LDA (ITPL),Y
        STA SPTRH
        LDA #1
        STA DKSI
CU1:    LDY #0
        LDA (SPTR),Y
        JSR FLGTST
        BEQ CU2
        LDA DKSI
        STA DKCUR
CU2:    LDA SPTR
        CLC
        ADC #5
        STA SPTR
        BCC CU3
        INC SPTRH
CU3:    INC DKSI
        DEC DKSN
        BNE CU1
CUX:    LDA DKCUR
        RTS
LKLIST: LDA #0
        STA FLAG
        STA ITI
LK1:    LDA ITI
        CMP NITEMS
        BCS LKEND
        JSR ITREC
        LDY #15
        LDA (IR),Y
        CMP #2
        BEQ LKC1
        LDA #0
        BEQ LKC2
LKC1:   LDA #1
LKC2:   CMP LKPASS
        BNE LKNX
        JSR ISHERE
        BEQ LKNX
        JSR SETNP
        LDA FLAG
        BNE LKSEP
        LDA LKPASS
        BEQ LKH1
        LDA #<M_STAND
        STA PTR
        LDA #>M_STAND
        STA PTRH
        JMP LKH2
LKH1:   LDA #<M_SEE
        STA PTR
        LDA #>M_SEE
        STA PTRH
LKH2:   JSR PRSTR
        JMP LKNM
LKSEP:  LDA #<M_COMMA
        STA PTR
        LDA #>M_COMMA
        STA PTRH
        JSR PRSTR
LKNM:   JSR SETPTRNAME
        LDA #1
        STA WCOMMA
        JSR PRSTR
        LDA #0
        STA WCOMMA
        LDA #1
        STA FLAG
LKNX:   INC ITI
        JMP LK1
LKEND:  LDA FLAG
        BNE LKDOT
        LDA LKPASS
        BEQ LKE1
        RTS
LKE1:   LDA #<M_SEE
        STA PTR
        LDA #>M_SEE
        STA PTRH
        JSR PRSTR
        LDA #<M_NIC
        STA PTR
        LDA #>M_NIC
        STA PTRH
        JSR PRSTR
        JMP NEWLINE
LKDOT:
        LDA #<M_DOT
        STA PTR
        LDA #>M_DOT
        STA PTRH
        JSR PRSTR
        JMP NEWLINE

; INVCNT: A = počet předmětů v inventáři (ITI a IR zůstanou)
INVCNT: LDA ITI
        STA ICSAV
        LDA #0
        STA ICN
        STA ITI
IC1:    LDA ITI
        CMP NITEMS
        BCS IC2
        JSR ITREC
        LDY #0
        LDA (IR),Y
        CMP #255
        BNE IC3
        INC ICN
IC3:    INC ITI
        JMP IC1
IC2:    LDA ICSAV
        STA ITI
        JSR ITREC
        LDA ICN
        RTS
ICSAV:  .BYTE 0
ICN:    .BYTE 0

; RMOVE: vzniklé předměty pravidla: seznam (předmět, místo) od ukazatele (RPL2)+11, konec 255
; místo: 0 = nikde, 255 = inventář, jinak číslo místnosti. Do inventáře nebo místnosti se přesune jen předmět,
; který je zrovna nikde (vznikne jen jednou); zmizet (nikde) může odkudkoli. ITI a IR zůstanou.
RMOVE:  LDY #11
        LDA (RPL2),Y
        STA CP2L
        INY
        LDA (RPL2),Y
        STA CP2H
RMOVE2: LDA CP2L
        ORA CP2H
        BEQ RMX
        LDA ITI
        STA MVSAV
RM1:    LDY #0
        LDA (CP2L),Y
        CMP #255
        BEQ RMEND
        STA ITI
        JSR ITREC
        LDY #1
        LDA (CP2L),Y
        BEQ RMSET
        LDY #0
        LDA (IR),Y
        BNE RMSKP
RMSET:  LDY #1
        LDA (CP2L),Y
        LDY #0
        STA (IR),Y
RMSKP:  LDA CP2L
        CLC
        ADC #2
        STA CP2L
        BCC RM1
        INC CP2H
        JMP RM1
RMEND:  LDA MVSAV
        STA ITI
        JSR ITREC
RMX:    RTS
MVSAV:  .BYTE 0

; SETFNT: vlastní znaková sada autora (ukazatel na $4012, 1024 B) se zkopíruje na $B000 a zapne (CHBAS $2F4)
SETFNT: LDA $4012
        ORA $4013
        BEQ SFX
        LDA $4012
        STA SRCL
        LDA $4013
        STA SRCH
        LDA #$00
        STA CP2L
        LDA #$B0
        STA CP2H
        LDX #4
SFN1:   LDY #0
SFN2:   LDA (SRCL),Y
        STA (CP2L),Y
        INY
        BNE SFN2
        INC SRCH
        INC CP2H
        DEX
        BNE SFN1
        LDA #$B0
        STA $2F4
SFX:    RTS

; ---- inventář ----
INV:    LDA #0
        STA FLAG
        STA ITI
IV1:    LDA ITI
        CMP NITEMS
        BCS IVEND
        JSR ITREC
        LDY #0
        LDA (IR),Y
        CMP #255
        BNE IVNX
        JSR SETNP
        LDA FLAG
        BNE IVSEP
        LDA #<M_HAVE
        STA PTR
        LDA #>M_HAVE
        STA PTRH
        JSR PRSTR
        JMP IVNM
IVSEP:  LDA #<M_COMMA
        STA PTR
        LDA #>M_COMMA
        STA PTRH
        JSR PRSTR
IVNM:   JSR SETPTRNAME
        LDA #1
        STA WCOMMA
        JSR PRSTR
        LDA #0
        STA WCOMMA
        LDA #1
        STA FLAG
IVNX:   INC ITI
        JMP IV1
IVEND:  LDA FLAG
        BNE IVDOT
        LDA #<M_NOTHING
        STA PTR
        LDA #>M_NOTHING
        STA PTRH
        JSR PRSTR
        JMP NEWLINE
IVDOT:  LDA #<M_DOT
        STA PTR
        LDA #>M_DOT
        STA PTRH
        JSR PRSTR
        JMP NEWLINE

; ---- pomocné rutiny ----
; ROOMREC: RP = adresa záznamu místnosti CUR
ROOMREC: LDA CUR
        SEC
        SBC #1
        JSR ROFF
        RTS

; ROFF: RP = ROOMBASE + A*48 (A = 0..254, 16-bit výsledek)
ROFF:   STA TMP2
        AND #15
        ASL A
        ASL A
        ASL A
        ASL A
        STA ROFFL
        LDA TMP2
        LSR A
        LSR A
        LSR A
        LSR A
        STA ROFFH
        LDA TMP2
        LSR A
        LSR A
        LSR A
        STA HI32
        LDA TMP2
        AND #7
        ASL A
        ASL A
        ASL A
        ASL A
        ASL A
        CLC
        ADC ROFFL
        STA ROFFL
        LDA ROFFH
        ADC HI32
        STA ROFFH
        LDA ROFFL
        CLC
        ADC ROOMBL
        STA RP
        LDA ROFFH
        ADC ROOMBH
        STA RPH
        RTS

; ITREC: IR = adresa záznamu předmětu ITI
ITREC:  LDA ITI
        LSR A
        LSR A
        LSR A
        LSR A
        STA IRH
        LDA ITI
        AND #15
        ASL A
        ASL A
        ASL A
        ASL A
        CLC
        ADC ITEMBL
        STA IR
        LDA IRH
        ADC ITEMBH
        STA IRH
        RTS

; ILOC: A = číslo předmětu -> A = místo předmětu (16-bit adresa = ITEMS + A*16)
ILOC:   PHA
        LSR A
        LSR A
        LSR A
        LSR A
        STA ITPH
        PLA
        AND #15
        ASL A
        ASL A
        ASL A
        ASL A
        CLC
        ADC ITEMBL
        STA ITPL
        LDA ITPH
        ADC ITEMBH
        STA ITPH
        LDY #0
        LDA (ITPL),Y
        RTS


; SETNP: NP = jméno předmětu z IR
SETNP:  JSR SETBASE
        LDA IR
        TAX
        LDY #9
        LDA (IR),Y
        BEQ SNEND
        STA SCNT
        LDY #10
        LDA (IR),Y
        STA SPTR
        LDY #11
        LDA (IR),Y
        STA SPTRH
SN1:    LDY #0
        LDA (SPTR),Y
        JSR FLGTST
        BEQ SN2
        LDY #1
        LDA (SPTR),Y
        STA NP
        INY
        LDA (SPTR),Y
        STA NPH
SN2:    LDA SPTR
        CLC
        ADC #5
        STA SPTR
        BCC SN3
        INC SPTRH
SN3:    DEC SCNT
        BNE SN1
SNEND:  RTS

; SETBASE: NP = základní jméno předmětu z IR
SETBASE: LDY #1
        LDA (IR),Y
        STA NP
        LDY #2
        LDA (IR),Y
        STA NPH
        RTS

; FLGTST: A = index příznaku; A=0 když není nastaven (Z=1)
FLGTST: STA TMP2
        LSR A
        LSR A
        LSR A
        TAX
        LDA TMP2
        AND #7
        TAY
        LDA BITS,Y
        JSR FAND
        RTS

; CLRFLG: vynuluje příznak s indexem A
CLRFLG: STA TMP2
        LSR A
        LSR A
        LSR A
        TAX
        LDA TMP2
        AND #7
        TAY
        LDA BITS,Y
        EOR #255
        JSR FAND
        JSR FPUT
        RTS

; SETPTRNAME: PTR = NP
SETPTRNAME:
        LDA NP
        STA PTR
        LDA NPH
        STA PTRH
        RTS

; MATCH: A=1 když slovo v INBUF (NOFF, NLEN) odpovídá jménu NP
MATCH:  LDA NP
        STA TXSL
        LDA NPH
        STA TXSH
        JSR TXCONV
        LDA #0
        STA KK
MT1:    LDY KK
        CPY NLEN
        BEQ MTEND
        JSR RDT
        BEQ MTFAIL
        STA TMP
        LDA KK
        CLC
        ADC NOFF
        TAX
        LDA INBUF,X
        CMP TMP
        BNE MTFAIL
        INC KK
        JMP MT1
MTEND:  LDY KK
        JSR RDT
        BEQ MTOK
        LDA NLEN
        CMP #3
        BCC MTFAIL
MTOK:   LDA #1
        RTS
MTFAIL: LDA #0
        RTS

; GETLINE: čte řádek z E: do INBUF, LEN = počet znaků
GETLINE: LDA #0
        STA LEN
        JSR INDRAW
GL1:    JSR KGET
        CMP #$9B
        BEQ GLDONE
        CMP #$7E
        BNE GL2
        LDA LEN
        BEQ GL1
        DEC LEN
        JSR INDRAW
        JMP GL1
GL2:    CMP #$61
        BCC GL3
        CMP #$7B
        BCS GL1
        SEC
        SBC #32
GL3:    CMP #32
        BCC GL1
        CMP #96
        BCS GL1
        LDX LEN
        CPX #25
        BCS GL1
        STA INBUF,X
        INC LEN
        JSR INDRAW
        JMP GL1
GLDONE: LDX #39
        LDA #0
GLB:    STA $A3E0,X
        DEX
        BPL GLB
        RTS
GLI:    .BYTE 0
GLE:    .BYTE 0

; ECHO: zopakuje příkaz do textu: ">" + plné sloveso + celý název předmětu (neznámé slovo tak, jak bylo napsané)
ECHO:   LDA LEN
        BNE EC0
        RTS
EC0:    LDA PWCOL
        BEQ EC1
        LDA #155
        JSR PUTC
EC1:    LDA #62
        JSR PUTC
        LDA VERB
        BNE EC3
        LDA #0
        STA GLI
        LDA LEN
        STA GLE
        JMP ECN1
EC3:    LDA #<VNAMES
        STA PTR
        LDA #>VNAMES
        STA PTRH
        LDX VERB
EC4:    DEX
        BEQ EC6
        LDY #0
EC5:    LDA (PTR),Y
        PHA
        INC PTR
        BNE EC5A
        INC PTRH
EC5A:   PLA
        BNE EC5
        JMP EC4
EC6:    JSR PRSTR
        LDA NLEN
        BEQ ECEND
        LDA #32
        JSR PUTC
        LDA VERB
        CMP #19
        BEQ ECTK
        CMP #17
        BCS ECRAWN
        JSR FINDIT
        JMP ECFD
ECTK:   JSR FINDTALK
ECFD:   CMP #255
        BEQ ECRAWN
        STA ITI
        JSR ITREC
        JSR SETNP
        JSR SETPTRNAME
        JSR PRSTR
        JMP ECEND
ECRAWN: LDA NOFF
        STA GLI
        CLC
        ADC NLEN
        STA GLE
ECN1:   LDA GLI
        CMP GLE
        BCS ECEND
        TAX
        LDA INBUF,X
        JSR PUTC
        INC GLI
        JMP ECN1
ECEND:  LDA #155
        JMP PUTC
VNAMES: .BYTE "SEVER",0,"JIH",0,"VYCHOD",0,"ZAPAD",0,"NAHORU",0,"DOLU",0,"SITUACE",0,"INVENTAR",0
        .BYTE "SEBER",0,"POLOZ",0,"POUZIJ",0,"POMOC",0,"PROZKOUMEJ",0,"OTEVRI",0,"ZAVRI",0,"DEJ",0,"ZADEJ KOD",0,"REKNI",0,"MLUV",0,"TAHY",0

; INDRAW: spodní řádek příkazů: "ZADEJ PRIKAZ: " + text + kurzor
INDRAW: LDX #0
INP1:   LDA M_ZADEJ,X
        BEQ INP2
        JSR A2SC
        STA $A3E0,X
        INX
        JMP INP1
INP2:   LDX #0
IN1:    CPX LEN
        BCS IN2
        LDA INBUF,X
        JSR A2SC
        STA $A3EE,X
        INX
        JMP IN1
IN2:    LDA #$80
        STA $A3EE,X
        INX
IN3:    CPX #26
        BCS IN4
        LDA #0
        STA $A3EE,X
        INX
        JMP IN3
IN4:    RTS

; KGET: A = znak z klávesnice (K:, IOCB 1)
KGET:   LDX #$10
        LDA #7
        STA ICCOM,X
        LDA #0
        STA ICBLL,X
        STA ICBLH,X
        JSR CIOV
        RTS

; PARSE: sloveso z tabulky VTAB do VERB, podstatné jméno do NOFF/NLEN
PARSE:  LDA #0
        STA PVUSR
        STA VERB
        STA NOFF
        STA NLEN
        LDX #0
PS1:    CPX LEN
        BCS PS2
        LDA INBUF,X
        CMP #32
        BNE PS2
        INX
        JMP PS1
PS2:    STX WSTART
PS3:    CPX LEN
        BCS PS4
        LDA INBUF,X
        CMP #32
        BEQ PS4
        INX
        JMP PS3
PS4:    TXA
        SEC
        SBC WSTART
        STA WLEN
        LDA WSTART
        STA WP
        LDA #6
        STA WPH
        LDA #<VTAB
        STA TP
        LDA #>VTAB
        STA TPH
PV1:    LDY #0
        LDA (TP),Y
        BEQ PVNONE
        LDY #0
PVC:    CPY WLEN
        BEQ PVEND
        LDA (WP),Y
        STA TMP
        LDA (TP),Y
        BEQ PVSKIP
        CMP TMP
        BNE PVSKIP
        INY
        JMP PVC
PVEND:  LDA (TP),Y
        BEQ PVEXACT
        LDA WLEN
        CMP #3
        BCC PVSKIP
PVSC:   LDA (TP),Y
        BEQ PVEXACT
        INY
        JMP PVSC
PVEXACT: INY
        LDA (TP),Y
        STA VERB
        JMP PARSED
PVSKIP: LDY #0
PVS1:   LDA (TP),Y
        BEQ PVS2
        INY
        JMP PVS1
PVS2:   INY
        INY
        TYA
        CLC
        ADC TP
        STA TP
        LDA #0
        ADC TPH
        STA TPH
        JMP PV1
PVNONE: LDA PVUSR
        BNE PVOUT
        LDA $4010
        ORA $4011
        BEQ PVOUT
        INC PVUSR
        LDA $4010
        STA TP
        LDA $4011
        STA TPH
        JMP PV1
PVOUT:  RTS
; PVUSR: 1 = prohledává se tabulka vlastních slov autora (ukazatel na $4010, stejný formát jako VTAB)
PVUSR:  .BYTE 0
PARSED: LDA WSTART
        CLC
        ADC WLEN
        TAX
PN1:    CPX LEN
        BCS PN2
        LDA INBUF,X
        CMP #32
        BNE PN2
        INX
        JMP PN1
PN2:    STX NOFF
        LDA LEN
        SEC
        SBC NOFF
        STA NLEN
        LDA VERB
        CMP #19
        BNE PNK
        LDY #0
PT0:    LDA SEW,Y
        BNE PT0A
        RTS
PT0A:   LDX NOFF
PT1:    LDA SEW,Y
        BEQ PT2
        CPX LEN
        BCS PTN
        CMP INBUF,X
        BNE PTN
        INX
        INY
        JMP PT1
PT2:    CPX LEN
        BCC PT3
        JMP PK4
PT3:    LDA INBUF,X
        CMP #32
        BNE PTN
        JMP PK3
PTN:    LDA SEW,Y
        BEQ PTN2
        INY
        JMP PTN
PTN2:   INY
        JMP PT0
PNK:    CMP #17
        BNE PNX
        LDX NOFF
        LDY #0
PK1:    LDA KODW,Y
        BEQ PK2
        CPX LEN
        BCS PNX
        CMP INBUF,X
        BNE PNX
        INX
        INY
        JMP PK1
PK2:    CPX LEN
        BCS PK4
        LDA INBUF,X
        CMP #32
        BNE PNX
PK3:    CPX LEN
        BCS PK4
        LDA INBUF,X
        CMP #32
        BNE PK4
        INX
        JMP PK3
PK4:    STX NOFF
        LDA LEN
        SEC
        SBC NOFF
        STA NLEN
PNX:    RTS
SEW:    .BYTE "SE",0,"S",0,0
KODW:   .BYTE "KOD",0

; PRSTR: vypíše řetězec z PTR (ukončený nulou) přes E:
PRSTR:  LDA PTR
        STA TXSL
        LDA PTRH
        STA TXSH
        JSR TXCONV
PRL:    LDY #0
        JSR RDT
        BEQ PRDONE
        CMP #155
        BNE PRSP
        JSR PUTC
        JSR PWADV1
        JMP PRL
PRSP:   CMP #32
        BNE PRWORD
        LDA PWCOL
        BEQ PRSK
        CMP #40
        BCS PRSK
        LDA #32
        JSR PUTC
PRSK:   JSR PWADV1
        JMP PRL
PRWORD: JSR PRMEAS
        LDA PWCOL
        CLC
        ADC PWLEN
        ADC WCOMMA
        CMP #41
        BCC PRW1
        LDA PWCOL
        BEQ PRW1
        LDA #155
        JSR PUTC
PRW1:   LDA #0
        STA PWK
PRW2:   LDA PWK
        CMP PWLEN
        BCS PRW3
        TAY
        JSR RDT
        JSR PUTC
        INC PWK
        JMP PRW2
PRW3:   LDA PWLEN
        JSR PWADV
        JMP PRL
PRDONE: RTS

; PWADV1: posun ukazatele textu o 1; PWADV: posun o A (16 bitů)
PWADV1: LDA #1
PWADV:  CLC
        ADC PWPL
        STA PWPL
        BCC PWA1
        INC PWPH
PWA1:   RTS

; PRMEAS: PWLEN = délka slova od PWP (do mezery, konce řádku nebo konce řetězce)
PRMEAS: LDY #0
        LDA #0
        STA PWLEN
PM1:    JSR RDT
        BEQ PMEND
        CMP #155
        BEQ PMEND
        CMP #32
        BEQ PMEND
        INC PWLEN
        INY
        JMP PM1
PMEND:  RTS

; TXCONV: převod ukazatele textu (TXSL/TXSH) na okno (PWPL/PWPH) a banku PWBK (255 = hlavní paměť).
; Režim 800XE (TXMODE=0): ukazatel je přímá adresa. Režim 130XE: ukazatel = banka*$4000 + offset;
; adresy enginu ($2000-ENGEND a $AB00-ENG2END, hlášky enginu) jsou přímé, ostatní jsou zabalené texty.
TXCONV: LDA TXMODE
        BEQ TXDIR
        LDA TXSH
        CMP #$20
        BCC TXPACK
        CMP #>ENGEND
        BCC TXDIR
        BNE TX2
        LDA TXSL
        CMP #<ENGEND
        BCC TXDIR
        BCS TXPACK
TX2:    CMP #$AB
        BCC TXPACK
        CMP #>ENG2END
        BCC TXDIR
        BNE TXPACK
        LDA TXSL
        CMP #<ENG2END
        BCS TXPACK
TXDIR:  LDA TXSL
        STA PWPL
        LDA TXSH
        STA PWPH
        LDA #255
        STA PWBK
        RTS
TXPACK: LDA TXMODE
        CMP #2
        BNE TXP13
        JMP TXP32
TXP13:  LDA TXSL
        STA PWPL
        LDA TXSH
        AND #$3F
        ORA #$40
        STA PWPH
        LDA TXSH
        LSR A
        LSR A
        LSR A
        LSR A
        LSR A
        LSR A
        STA PWBK
        RTS

; RDT: A = bajt z (PWPL),Y; při PWBK<>255 přepne okno na banku PWBK ($E3|PWBK<<2) a zpět na hlavní ($FF).
; Nemění Y.
RDT:    LDA PWBK
        CMP #255
        BNE RDT1
        LDA (PWPL),Y
        RTS
RDT1:   STX RDTX
        TAX
        LDA BKTAB,X
        LDX RDTX
        STA PORTB
        LDA (PWPL),Y
        PHA
        LDA #$FF
        STA PORTB
        PLA
        RTS


; ---- titulní obrazovka: záznam (TLP): +0 scroll, +2/+4/+6 název 1-3, +8..+18 autoři a datum 1-6, +20..+32 volné řádky 1-7
; každé pole je ukazatel na text (0 = prázdné). Název a autor centrované, datum vlevo. Scroll na řádku 0.
TITLE:  LDA #125
        JSR PUTC
        LDA #0
        STA PWCOL
        LDA #1
        STA CROW
        LDY #2
        LDA #$FF
        JSR TFLD
        LDY #4
        LDA #$FF
        JSR TFLD
        LDY #6
        LDA #$FF
        JSR TFLD
        JSR NEWLINE
        JSR NEWLINE
        LDY #8
        LDA #$FF
        JSR TFLD
        LDY #10
        LDA #$FF
        JSR TFLD
        LDY #12
        LDA #$FF
        JSR TFLD
        LDY #14
        LDA #$FF
        JSR TFLD
        LDY #16
        LDA #$FF
        JSR TFLD
        LDY #18
        LDA #$FF
        JSR TFLD
        JSR NEWLINE
        JSR NEWLINE
        LDY #20
        LDA #$FF
        JSR TFLD
        LDY #22
        LDA #$FF
        JSR TFLD
        LDY #24
        LDA #$FF
        JSR TFLD
        LDY #26
        LDA #$FF
        JSR TFLD
        LDY #28
        LDA #$FF
        JSR TFLD
        LDY #30
        LDA #$FF
        JSR TFLD
        LDY #32
        LDA #$FF
        JSR TFLD
        LDA $14
        STA LASTT
        LDA #1
        STA VON
TWT:    LDA $2FC
        CMP #255
        BEQ TWT
        LDA #255
        STA $2FC
TEND:   LDA #125
        JSR PUTC
        LDA #24
        STA CROW
        LDA #0
        STA PWCOL
        RTS

; TREC: TXSL/TXSH = ukazatel z TLP,Y (Y = posun v záznamu)
TREC:   LDA (TLPL),Y
        STA TXSL
        INY
        LDA (TLPL),Y
        STA TXSH
        RTS

; TFLD: vypíše pole z TLP,Y; A = $FF centrovat, 0 vlevo
TFLD:   STA TCEN
        JSR TREC
        LDA TXSL
        ORA TXSH
        BEQ TFEND
        LDA TCEN
        BEQ TF2
        JSR TXLEN
        STA TPAD
        LDA #40
        SEC
        SBC TPAD
        BCC TF2
        LSR A
        BEQ TF2
        STA TPAD
TPL:    LDA #32
        JSR PUTC
        DEC TPAD
        BNE TPL
TF2:    LDA TXSL
        STA PTR
        LDA TXSH
        STA PTRH
        JSR PRSTR
TFEND:  JSR NEWLINE
        RTS

; TXLEN: A = délka textu (TXSL/TXSH), do nuly
TXLEN:  JSR TXCONV
        LDY #0
TXL1:   JSR RDT
        BEQ TXL2
        INY
        JMP TXL1
TXL2:   TYA
        RTS

; SETSCR: displej list (řádek scrolleru $A000, prázdný řádek, text od $A060), SDLST $230, SAVMSC $58
SETSCR: LDX #0
SDL:    LDA DLTAB,X
        STA $A030,X
        INX
        CPX #38
        BNE SDL
        LDA #$30
        STA $230
        LDA #$A0
        STA $231
        LDA #$40
        STA $58
        LDA #$A4
        STA $59
        LDA #$A8
        STA $6A
        RTS
DLTAB:  .BYTE $42,$00,$A0,$70,$42,$18,$A4
        .BYTE $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
        .BYTE $70,$42,$E0,$A3,$41,$30,$A0

; CLRSCR: vymaže řádek scrolleru (kódy obrazovky 32 = mezera)
CLRSCR: LDX #39
        LDA #0
CLR1:   STA $A000,X
        DEX
        BPL CLR1
; okno $A3E0-$A7FF: 32 B a pak 4 stranky od $A400 (zaloha hry od $A800 zustane)
        LDX #31
CLR0:   STA $A3E0,X
        DEX
        BPL CLR0
        STA SRCL
        LDA #$A4
        STA SRCH
        LDX #4
CLR2:   LDY #0
        LDA #0
CLR3:   STA (SRCL),Y
        INY
        BNE CLR3
        INC SRCH
        DEX
        BNE CLR2
        LDA #24
        STA CROW
        LDA #0
        STA CCOL
        STA PEND
        RTS

; ---- vlastní textové okno: 25 řádků od $A418 (konec $A7FF), text přibývá dole a posouvá se nahoru
; CONOUT: A = znak ATASCII (155 nový řádek, 125 smazat okno)
CONOUT: CMP #155
        BNE CO1
        LDA PEND
        BEQ COP
        JSR DONL
        RTS
COP:    LDA #1
        STA PEND
        RTS
CO1:    CMP #125
        BNE CO2
        JMP CCLR
CO2:    STA CTMP
        LDA PEND
        BEQ CO3
        LDA #0
        STA PEND
        JSR DONL
CO3:    LDA CCOL
        CMP #40
        BCC CO4
        JSR DONL
CO4:    JSR ROWAD
        LDA CTMP
        JSR A2SC
        LDY CCOL
        STA (CPL),Y
        INC CCOL
        RTS
DONL:   LDA #0
        STA CCOL
        LDA CROW
        CMP #24
        BCS DN1
        INC CROW
        RTS
DN1:    JMP SCRUP
; ROWAD: CPL/CPH = $A418 + CROW*40
ROWAD:  LDA #$18
        STA CPL
        LDA #$A4
        STA CPH
        LDX CROW
        BEQ RA2
RA1:    LDA CPL
        CLC
        ADC #40
        STA CPL
        BCC RA3
        INC CPH
RA3:    DEX
        BNE RA1
RA2:    RTS
; SCRUP: posune okno o řádek nahoru, spodní řádek vymaže
SCRUP:  LDA #$18
        STA CPL
        LDA #$A4
        STA CPH
        LDA #$40
        STA CP2L
        LDA #$A4
        STA CP2H
        LDX #24
SU1:    LDY #39
SU2:    LDA (CP2L),Y
        STA (CPL),Y
        DEY
        BPL SU2
        LDA CP2L
        STA CPL
        LDA CP2H
        STA CPH
        LDA CP2L
        CLC
        ADC #40
        STA CP2L
        BCC SU3
        INC CP2H
SU3:    DEX
        BNE SU1
        LDY #39
        LDA #0
SU4:    STA (CPL),Y
        DEY
        BPL SU4
        RTS
; CCLR: smaže okno, kurzor nahoru vlevo
CCLR:   LDA #$18
        STA CPL
        LDA #$A4
        STA CPH
        LDX #25
CC1:    LDY #39
        LDA #0
CC2:    STA (CPL),Y
        DEY
        BPL CC2
        LDA CPL
        CLC
        ADC #40
        STA CPL
        BCC CC3
        INC CPH
CC3:    DEX
        BNE CC1
        LDA #0
        STA CROW
        STA CCOL
        STA PEND
        RTS
; A2SC: ATASCII -> kód obrazovky (bit 7 = inverze zůstává)
A2SC:   STA CTM2
        AND #$80
        STA CINV
        LDA CTM2
        AND #$7F
        CMP #32
        BCS AC1
        ADC #64
        JMP AC3
AC1:    CMP #96
        BCS AC3
        SEC
        SBC #32
AC3:    ORA CINV
        RTS
CROW:   .BYTE 24
CCOL:   .BYTE 0
PEND:   .BYTE 0
CTMP:   .BYTE 0
CTM2:   .BYTE 0
CINV:   .BYTE 0

; ---- posuv scrolleru přes VBI: tabulka obrazovkových kódů (SCTAB), okno 40 B na $A000
SCRBUF = $A000
SCTAB  = $A100
; BUILDV: naplní tabulku kódy znaků scrolleru (vykreslí je systémem), zapne VBI
BUILDV: LDA #0
        STA VON
        LDA $400E
        ORA $400F
        BNE BVG
        JMP BVX
BVG:    LDA $400E
        STA TLPL
        LDA $400F
        STA TLPH
        LDY #0
        JSR TREC
        LDA TXSL
        ORA TXSH
        BNE BVG2
        JMP BVX
BVG2:   JSR TXLEN
        STA TSLEN
        CMP #0
        BNE BVG3
        JMP BVX
BVG3:
        CLC
        ADC #40
        STA VLEN
        CLC
        ADC #40
        STA VT
        LDA #0
        STA VI
        LDA #<SCTAB
        STA SRCL
        LDA #>SCTAB
        STA SRCH
        LDA #1
        STA VCNT
BV1:    LDA VI
        CMP VLEN
        BCC BV2
        SEC
        SBC VLEN
BV2:    STA VJ
        CMP #40
        BCC BVSP
        SEC
        SBC #40
        TAY
        JSR RDT
        JMP BVP
BVSP:   LDA #32
BVP:    JSR A2SC
        LDY #0
        STA (SRCL),Y
        INC SRCL
        BNE BV3
        INC SRCH
BV3:    INC VI
        LDA VI
        CMP VT
        BNE BV1
        LDA #$40
        STA $58
        LDA #$A4
        STA $59
        LDA #0
        STA VPOS
        LDA #0
        STA VON
        LDY #<VBI
        LDX #>VBI
        LDA #7
        JSR $E45C
BVX:    RTS

; VBI: každých 8 snímků posune okno scrolleru o jeden znak (jen paměť, žádné CIO)
VBI:    PHA
        TXA
        PHA
        TYA
        PHA
        LDA VON
        BEQ VEXIT
        DEC VCNT
        BNE VEXIT
        LDA #8
        STA VCNT
        LDA SRCL
        PHA
        LDA SRCH
        PHA
        LDA VPOS
        CLC
        ADC #<SCTAB
        STA SRCL
        LDA #>SCTAB
        ADC #0
        STA SRCH
        LDY #39
VL:     LDA (SRCL),Y
        STA SCRBUF,Y
        DEY
        BPL VL
        PLA
        STA SRCH
        PLA
        STA SRCL
        INC VPOS
        LDA VPOS
        CMP VLEN
        BCC VEXIT
        LDA #0
        STA VPOS
VEXIT:  PLA
        TAY
        PLA
        TAX
        PLA
        JMP $E462

VON:    .BYTE 0
VCNT:   .BYTE 0
VPOS:   .BYTE 0
VLEN:   .BYTE 0
VT:     .BYTE 0
VI:     .BYTE 0
VJ:     .BYTE 0
VCH:    .BYTE 0

; TWAIT: čeká 8 snímků (RTCLOK $14)
TWAIT:  LDA $14
        SEC
        SBC LASTT
        CMP #8
        BCS TW2
        JMP TWAIT
TW2:    LDA $14
        STA LASTT
        RTS

TCNT:   .BYTE 0
TCEN:   .BYTE 0
TPAD:   .BYTE 0
TSLEN:  .BYTE 0
TTOT:   .BYTE 0
TK:     .BYTE 0
TI:     .BYTE 0
LASTT:  .BYTE 0

; PUTC: vypíše znak A přes E: a počítá sloupec (155 = nový řádek)
PUTC:   STA CBUF
        CMP #155
        BNE PCINC
        LDA #0
        STA PWCOL
        JMP PCOUT
PCINC:  INC PWCOL
PCOUT:  LDA CBUF
        JSR CONOUT
        RTS
CBUF:   .BYTE 0
WCOMMA: .BYTE 0
SPOPL:  .BYTE 0
SPOPH:  .BYTE 0
PMATCH: .BYTE 0

NEWLINE: LDA #<M_EOL
        STA PTR
        LDA #>M_EOL
        STA PTRH
        JMP PRSTR

; ---- tabulka sloves (slovo, 0, číslo; konec = prázdné slovo) ----
VTAB:   .BYTE "S",0,1,"SEVER",0,1,"J",0,2,"JIH",0,2,"V",0,3,"VYCHOD",0,3
        .BYTE "Z",0,4,"ZAPAD",0,4,"N",0,5,"NAHORU",0,5,"D",0,6,"DOLU",0,6
        .BYTE "SITUACE",0,7,"I",0,8,"INVENTAR",0,8,"BATOH",0,8
        .BYTE "SEBER",0,9,"VEZMI",0,9,"POLOZ",0,10,"POUZIJ",0,11,"POMOC",0,12,"HELP",0,12,"PROZKOUMEJ",0,13,"X",0,13,"OTEVRI",0,14,"OTEVRIT",0,14,"ZAVRI",0,15,"ZAVRIT",0,15,"DEJ",0,16,"DAT",0,16,"ZADEJ",0,17,"REKNI",0,18,"MLUV",0,19,"TAHY",0,20,0

EFILE:  .BYTE "E:",$9B
KFILE:  .BYTE "K:",$9B

; XCREC: XCP = záznam podmínek směru X pro místnost CUR (6 ukazatelů podmínek, pak 6 hlášek)
XCREC:  TXA
        ASL A
        CLC
        ADC #16
        CLC
        ADC RP
        STA XCP
        LDA RPH
        ADC #0
        STA XCPH
        RTS

; CONDOK: CDP = blok podmínek (0 = bez podmínky). A=1 když platí všechny, jinak A=0.
; Trojice [druh, a, nic]: 1 příznak a, 2 hráč v místnosti a, 3 předmět a v INV, 4 předmět a v místnosti; 0 = konec
CONDOK: LDA CDP
        ORA CDPH
        BNE CK0
        LDA #1
        RTS
CK0:    LDA #0
        STA CY
CK1:    LDY CY
        LDA (CDP),Y
        BNE CKN1
        JMP CKOK
CKN1:
        CMP #1
        BEQ CKFLG
        CMP #2
        BEQ CKROOM
        CMP #3
        BEQ CKINV
        CMP #4
        BEQ CKHERE
        CMP #5
        BNE CKX5
        JMP CKNFLG
CKX5:   CMP #6
        BNE CKX6
        JMP CKNINV
CKX6:   JMP CKNO
CKFLG:  LDY CY
        INY
        LDA (CDP),Y
        STA TMP2
        LSR A
        LSR A
        LSR A
        TAX
        JSR FGET
        PHA
        LDA TMP2
        AND #7
        TAY
        LDA BITS,Y
        STA TMP2
        PLA
        AND TMP2
        BNE CKT1
        JMP CKNO
CKT1:
        JMP CKNEXT
CKROOM: LDY CY
        INY
        LDA (CDP),Y
        CMP CUR
        BEQ CKT3
        JMP CKNO
CKT3:
        JMP CKNEXT
CKINV:  LDY CY
        INY
        LDA (CDP),Y
        JSR ILOC
        CMP #255
        BEQ CKT4
        JMP CKNO
CKT4:
        JMP CKNEXT
CKHERE: LDY CY
        INY
        LDA (CDP),Y
        JSR ILOC
        JSR ISHP
        BNE CKT5
        JMP CKNO
CKT5:
CKNEXT: LDA CY
        CLC
        ADC #3
        STA CY
        JMP CK1
CKNFLG: LDY CY
        INY
        LDA (CDP),Y
        STA TMP2
        LSR A
        LSR A
        LSR A
        TAX
        JSR FGET
        PHA
        LDA TMP2
        AND #7
        TAY
        LDA BITS,Y
        STA TMP2
        PLA
        AND TMP2
        BEQ CKT6
        JMP CKNO
CKT6:
        JMP CKNEXT
CKNINV: LDY CY
        INY
        LDA (CDP),Y
        JSR ILOC
        CMP #255
        BNE CKT2
        JMP CKNO
CKT2:
        JMP CKNEXT
CKOK:   LDA #1
        RTS
CKNO:   LDA #0
        RTS

BITS:   .BYTE 1,2,4,8,16,32,64,128

; FINDIT: A = index předmětu (0-based) v místnosti nebo INV, který odpovídá slovu (NOFF,NLEN); jinak 255
FINDIT: LDA #0
        STA ITI
FI1:    LDA ITI
        CMP NITEMS
        BCS FINONE
        JSR ITREC
        LDY #0
        LDA (IR),Y
        CMP #255
        BEQ FI2
        JSR ISHERE
        BEQ FIN
FI2:    JSR SETNP
        JSR MATCH
        BNE FIHIT
        JSR SETBASE
        JSR MATCH
        BNE FIHIT
        JSR ALLST
        BNE FIHIT
FIN:    INC ITI
        JMP FI1
FIHIT:  LDA ITI
        RTS
FINONE: LDA #255
        RTS

; FINDTALK: jako FINDIT, ale u postavy zkusi i tvar bez 1-2 poslednich pismen a nakonec prvni 4 pismena
FINDTALK: LDA NLEN
        STA FTSAV
        JSR FINDIT
        CMP #255
        BNE FTOK
        LDA NLEN
        CMP #4
        BCC FTNO
        DEC NLEN
        JSR FINDIT
        CMP #255
        BNE FTOK
        LDA NLEN
        CMP #4
        BCC FTNO
        DEC NLEN
        JSR FINDIT
        CMP #255
        BNE FTOK
        LDA NLEN
        CMP #5
        BCC FTNO
        LDA #4
        STA NLEN
        JSR FINDIT
        CMP #255
        BNE FTOK
FTNO:   LDA #255
FTOK:   PHA
        LDA FTSAV
        STA NLEN
        PLA
        RTS

; ---- POSTAVY: predmet s druhem 2 (+15); +5/+6 seznam mistnosti (konci 0), +7 pohybliva
; misto 253 = postava stoji ve vsech mistnostech ze seznamu
; ISHERE (IR) / ISHP (ITPL): A=1 a Z=0, kdyz je predmet v aktualni mistnosti
ISHERE: LDA IR
        STA ITPL
        LDA IRH
        STA ITPH
ISHP:   LDY #0
        LDA (ITPL),Y
        CMP CUR
        BEQ ISH1
        CMP #253
        BNE ISH0
        LDY #5
        LDA (ITPL),Y
        STA SPTR
        INY
        LDA (ITPL),Y
        STA SPTRH
        LDY #0
ISL:    LDA (SPTR),Y
        BEQ ISH0
        CMP CUR
        BEQ ISH1
        INY
        BNE ISL
ISH0:   LDA #0
        RTS
ISH1:   LDA #1
        RTS
; CMOVE: kazda pohybliva postava (ne nikde) se nahodne presune do jedne z mistnosti ze seznamu
CMOVE:  LDA #0
        STA ITI
CMV1:   LDA ITI
        CMP NITEMS
        BCS CMVX
        JSR ITREC
        LDY #15
        LDA (IR),Y
        CMP #2
        BNE CMVN
        LDY #7
        LDA (IR),Y
        BEQ CMVN
        LDY #0
        LDA (IR),Y
        BEQ CMVN
        CMP #255
        BEQ CMVN
        LDY #5
        LDA (IR),Y
        STA SPTR
        INY
        LDA (IR),Y
        STA SPTRH
        ORA SPTR
        BEQ CMVN
        LDY #0
CMC:    LDA (SPTR),Y
        BEQ CMC2
        INY
        BNE CMC
CMC2:   CPY #0
        BEQ CMVN
        STY CMCNT
        LDA $D20A
CMR:    CMP CMCNT
        BCC CMR2
        SEC
        SBC CMCNT
        JMP CMR
CMR2:   TAY
        LDA (SPTR),Y
        LDY #0
        STA (IR),Y
CMVN:   INC ITI
        JMP CMV1
CMVX:   RTS

; ---- POCITANI TAHU A ODPOCTY
; SAYTURNS: vypise POCET TAHU: n
SAYTURNS: LDA #<M_TURNS
        STA PTR
        LDA #>M_TURNS
        STA PTRH
        JSR PRSTR
        LDA TURNL
        STA NUML
        LDA TURNH
        STA NUMH
        JSR PRN16
        JMP NEWLINE
; PRN16: cislo NUML/NUMH desitkove bez uvodnich nul
PRN16:  LDA #0
        STA NUMF
        LDX #0
NU1:    LDY #0
NU2:    LDA NUML
        SEC
        SBC DECL,X
        PHA
        LDA NUMH
        SBC DECH,X
        BCC NU3
        STA NUMH
        PLA
        STA NUML
        INY
        JMP NU2
NU3:    PLA
        TYA
        BNE NU4
        LDA NUMF
        BNE NU4
        CPX #4
        BNE NU5
NU4:    TYA
        CLC
        ADC #48
        STX NUMX
        JSR PUTC
        LDX NUMX
        LDA #1
        STA NUMF
NU5:    INX
        CPX #5
        BNE NU1
        RTS
DECL:   .BYTE $10,$E8,$64,$0A,$01
DECH:   .BYTE $27,$03,$00,$00,$00
; TICK: po kazdem prikazu, kteremu hra rozumi: odpocty na ($4016) - pocet, pak zaznamy po 10 B
; 0 spousteci priznak, 1 pocet tahu, 2/3 podminky zastaveni, 4/5 text, 6 smrt, 7 vznikly priznak, 8 hlasit
; TARM: na zacatku hry spusti odpocty, jejichz spousteci priznak uz plati (bez odecteni tahu)
TARM:   LDA #1
        STA TMODE
        JSR TCK0
        LDA #0
        STA TMODE
        RTS
TICK:   LDA VERB
        BNE TCK0
        RTS
TCK0:   LDA $4016
        ORA $4017
        BNE TCK1
        RTS
TCK1:   LDA $4016
        STA SPTR
        LDA $4017
        STA SPTRH
        LDY #0
        LDA (SPTR),Y
        STA TMN
        LDA SPTR
        CLC
        ADC #1
        STA RPL2
        LDA SPTRH
        ADC #0
        STA RPH2
        LDA #0
        STA TMI
TL1:    LDA TMI
        CMP TMN
        BCC TL2
        RTS
TL2:    LDX TMI
        LDA $AA40,X
        CMP #255
        BNE TL2A
        JMP TLNX
TL2A:   CMP #0
        BNE TLRUN
        LDY #0
        LDA (RPL2),Y
        CMP #255
        BNE TL3
        JMP TLNX
TL3:    JSR FLGTST
        BNE TL4
        JMP TLNX
TL4:    LDY #1
        LDA (RPL2),Y
        LDX TMI
        STA $AA40,X
        JMP TLNX
TLRUN:  LDA TMODE
        BEQ TLR1
        JMP TLNX
TLR1:   LDY #2
        LDA (RPL2),Y
        STA CDP
        INY
        LDA (RPL2),Y
        STA CDPH
        ORA CDP
        BEQ TLDEC
        JSR CONDOK
        BEQ TLDEC
        LDX TMI
        LDA #255
        STA $AA40,X
        JMP TLNX
TLDEC:  LDX TMI
        LDA $AA40,X
        SEC
        SBC #1
        STA $AA40,X
        BEQ TLEXP
        LDY #8
        LDA (RPL2),Y
        BEQ TLNX
        LDX TMI
        LDA $AA40,X
        CMP #4
        BCS TLNX
        STA NUML
        LDA #0
        STA NUMH
        LDA #<M_LEFT
        STA PTR
        LDA #>M_LEFT
        STA PTRH
        JSR PRSTR
        JSR PRN16
        JSR NEWLINE
        JMP TLNX
TLEXP:  LDX TMI
        LDA #255
        STA $AA40,X
        LDY #4
        LDA (RPL2),Y
        STA PTR
        INY
        LDA (RPL2),Y
        STA PTRH
        ORA PTR
        BEQ TLE1
        JSR PRSTR
        JSR NEWLINE
TLE1:   LDY #6
        LDA (RPL2),Y
        BEQ TLE2
        JSR NEWLINE
        JMP DEATH
TLE2:   LDY #7
        LDA (RPL2),Y
        CMP #255
        BEQ TLNX
        JSR SETFLG
TLNX:   LDA RPL2
        CLC
        ADC #10
        STA RPL2
        BCC TLN2
        INC RPH2
TLN2:   INC TMI
        JMP TL1

; SETFLG2: druhý příznak pravidla (R2_FLAG2+NEWR), 255 = žádný
SETFLG2: LDY #10
        LDA (RPL2),Y
        CMP #255
        BEQ S2END
        JSR SETFLG
S2END:  RTS

; STPOP: popisek aktivního stavu předmětu (poslední stav s nastaveným příznakem); SPOPH=0 = nenalezeno
STPOP:  LDA #0
        STA SPOPH
        LDA IR
        TAX
        LDY #9
        LDA (IR),Y
        BEQ SPDONE
        STA SCNT
        LDY #10
        LDA (IR),Y
        STA SPTR
        LDY #11
        LDA (IR),Y
        STA SPTRH
SPL:    LDY #0
        LDA (SPTR),Y
        JSR FLGTST
        BEQ SPN
        LDY #3
        LDA (SPTR),Y
        STA SPOPL
        LDY #4
        LDA (SPTR),Y
        STA SPOPH
SPN:    LDA SPTR
        CLC
        ADC #5
        STA SPTR
        BCC SPC
        INC SPTRH
SPC:    DEC SCNT
        BNE SPL
        LDA SPOPH
        BEQ SPDONE
        LDA SPOPL
        STA CHOSL
        LDA SPOPH
        STA CHOSH
SPDONE: RTS

; FGET/FAND/FORR/FPUT: bitmapa příznaků přes ukazatel FLGL (z hlavičky), index bajtu v X.
; Zachovávají X a Y; FAND/FORR pracují s A, FPUT ukládá A.
FGET:   STY FYS
        TXA
        TAY
        LDA (FLGL),Y
        PHA
        LDY FYS
        PLA
        RTS
FAND:   STY FYS
        PHA
        TXA
        TAY
        PLA
        AND (FLGL),Y
        PHA
        LDY FYS
        PLA
        RTS
FORR:   STY FYS
        PHA
        TXA
        TAY
        PLA
        ORA (FLGL),Y
        PHA
        LDY FYS
        PLA
        RTS
FPUT:   STY FYS
        PHA
        TXA
        TAY
        PLA
        STA (FLGL),Y
        LDY FYS
        RTS

; SETFLG: nastaví příznak s indexem A
SETFLG: STA FSAVE
        STA TMP2
        LSR A
        LSR A
        LSR A
        TAX
        LDA TMP2
        AND #7
        TAY
        LDA BITS,Y
        JSR FORR
        JSR FPUT
        LDA ITI
        PHA
        LDA #0
        STA ITI
SF1:    LDA ITI
        CMP NITEMS
        BCS SFEND
        JSR ITREC
        LDA IR
        TAX
        LDY #9
        LDA (IR),Y
        BEQ SFN
        STA SCNT
        LDY #10
        LDA (IR),Y
        STA SPTR
        LDY #11
        LDA (IR),Y
        STA SPTRH
SF2:    LDY #0
        LDA (SPTR),Y
        CMP FSAVE
        BEQ SFCLR
        LDA SPTR
        CLC
        ADC #5
        STA SPTR
        BCC SF3
        INC SPTRH
SF3:    DEC SCNT
        BNE SF2
        JMP SFN
SFCLR:  LDA IR
        TAX
        LDY #8
        LDA (IR),Y
        CMP #255
        BEQ SFN
        JSR CLRFLG
SFN:    INC ITI
        JMP SF1
SFEND:  PLA
        STA ITI
        RTS

; RULEFIND: hledá pravidlo slovesa RV pro předměty I1 a I2 (254 = bez druhého); A=1 nalezeno (NEWR=záznam), jinak A=0
RULEFIND: LDA #0
        STA BESTS
        LDA NRULES
        AND #15
        ASL A
        ASL A
        ASL A
        ASL A
        STA RUL_L
        LDA NRULES
        LSR A
        LSR A
        LSR A
        LSR A
        STA RUL_H
RF1:    LDA RUL_L
        ORA RUL_H
        BNE RFT1
        JMP RFEND
RFT1:   LDA RUL_L
        SEC
        SBC #16
        STA RUL_L
        LDA RUL_H
        SBC #0
        STA RUL_H
        LDA RUL_L
        CLC
        ADC RULEBL
        STA RPL2
        LDA RUL_H
        ADC RULEBH
        STA RPH2
        LDY #0
        LDA (RPL2),Y
        CMP RV
        BEQ RFT2
        JMP RF1
RFT2:   LDY #8
        LDA (RPL2),Y
        CMP #255
        BEQ RFW
        CMP CUR
        BEQ RFT3
        JMP RF1
RFT3:
RFW:    LDY #9
        LDA (RPL2),Y
        BEQ RFI
        LDA I1
        JSR ILOC
        CMP #255
        BEQ RFT4
        JMP RF1
RFT4:
RFI:    LDY #1
        LDA (RPL2),Y
        CMP #255
        BEQ RF2
        CMP I1
        BEQ RFT5
        JMP RF1
RFT5:
RF2:    LDY #2
        LDA (RPL2),Y
        CMP #255
        BEQ RF3
        CMP I2
        BEQ RFT6
        JMP RF1
RFT6:
RF3:    LDY #3
        LDA (RPL2),Y
        STA CDP
        LDY #4
        LDA (RPL2),Y
        STA CDPH
        JSR CONDOK
        BNE RFT7
        JMP RF1
RFT7:
        LDA #1
        STA SCORE
        LDY #8
        LDA (RPL2),Y
        CMP #255
        BEQ RS1
        LDA SCORE
        CLC
        ADC #2
        STA SCORE
RS1:    LDY #9
        LDA (RPL2),Y
        BEQ RS2
        LDA SCORE
        CLC
        ADC #1
        STA SCORE
RS2:    LDA SCORE
        CMP BESTS
        BCS RFT8
        JMP RF1
RFT8:
        BNE RFT9
        JMP RF1
RFT9:
        STA BESTS
        LDA RUL_L
        STA BESTL
        LDA RUL_H
        STA BESTH
        JMP RF1
RFEND:  LDA BESTS
        BEQ RFNONE
        LDA BESTL
        CLC
        ADC RULEBL
        STA RPL2
        LDA BESTH
        ADC RULEBH
        STA RPH2
        LDA #1
        RTS
RFNONE: LDA #0
        RTS

; RULEITEM: A = sloveso; pravidlo pro předmět ITI (bez druhého). Vrací A=1, když vypsalo text.
RULEITEM: STA RV
        LDA ITI
        STA I1
        LDA #254
        STA I2
        JSR RULEFIND
        BEQ RIN
        LDY #7
        LDA (RPL2),Y
        CMP #255
        BEQ RI1
        LDA ITI
        STA TKI
        LDY #7
        LDA (RPL2),Y
        JSR SETFLG
        JSR SETFLG2
        LDA TKI
        STA ITI
        JSR ITREC
RI1:    JSR RMOVE
        LDY #5
        LDA (RPL2),Y
        STA PTR
        LDY #6
        LDA (RPL2),Y
        STA PTRH
        ORA PTR
        BEQ RIN
        JSR PRSTR
        LDA #1
        RTS
RIN:    LDA #0
        RTS

; MSGNOUN / MSGDEF: hlášky podle slovesa VERB (chybí předmět / pravidlo nenalezeno)
MSGNOUN: LDA VERB
        CMP #11
        BNE MNA
        LDA #<M_USEWHAT
        STA PTR
        LDA #>M_USEWHAT
        STA PTRH
        JMP PRSTR
MNA:    CMP #14
        BNE MNB
        LDA #<M_OPENWHAT
        STA PTR
        LDA #>M_OPENWHAT
        STA PTRH
        JMP PRSTR
MNB:    CMP #15
        BNE MNC
        LDA #<M_CLOSEWHAT
        STA PTR
        LDA #>M_CLOSEWHAT
        STA PTRH
        JMP PRSTR
MNC:    CMP #19
        BNE MNC2
        LDA #<M_TALKWHAT
        STA PTR
        LDA #>M_TALKWHAT
        STA PTRH
        JMP PRSTR
MNC2:   LDA #<M_GIVEWHAT
        STA PTR
        LDA #>M_GIVEWHAT
        STA PTRH
        JMP PRSTR
MSGDEF: LDA VERB
        CMP #14
        BNE MDB
        LDA #<M_NOOPEN
        STA PTR
        LDA #>M_NOOPEN
        STA PTRH
        JMP PRSTR
MDB:    CMP #15
        BNE MDC
        LDA #<M_NOCLOSE
        STA PTR
        LDA #>M_NOCLOSE
        STA PTRH
        JMP PRSTR
MDC:    CMP #16
        BNE MDD
        LDA #<M_NOGIVE
        STA PTR
        LDA #>M_NOGIVE
        STA PTRH
        JMP PRSTR
MDD:    CMP #19
        BNE MDD2
        LDA #<M_NOTALK
        STA PTR
        LDA #>M_NOTALK
        STA PTRH
        JMP PRSTR
MDD2:   LDA #<M_NOTHAPP
        STA PTR
        LDA #>M_NOTHAPP
        STA PTRH
        JMP PRSTR

; USE: pouzij / otevri / zavri / dej – <předmět> [na <předmět>]
USE:    LDA VERB
        STA RV
        LDA NLEN
        BNE US0
        JSR MSGNOUN
        JMP NEWLINE
US0:    LDX NOFF
        LDA #0
        STA N2LEN
US1:    TXA
        CLC
        ADC #3
        CMP LEN
        BCS US3
        LDA INBUF,X
        CMP #32
        BNE US2
        LDA INB1,X
        CMP #78
        BNE US2
        LDA INB2,X
        CMP #65
        BNE US2
        LDA INB3,X
        CMP #32
        BNE US2
        JMP USFOUND
US2:    INX
        JMP US1
US3:    JMP USONE
USFOUND: TXA
        SEC
        SBC NOFF
        STA NLEN
        TXA
        CLC
        ADC #4
        STA N2OFF
        LDA LEN
        SEC
        SBC N2OFF
        STA N2LEN
USONE:  LDA VERB
        CMP #19
        BNE USO1
        JSR FINDTALK
        JMP USO2
USO1:   JSR FINDIT
USO2:   CMP #255
        BNE USI1
        JMP USNOHERE
USI1:   STA I1
        LDA N2LEN
        BNE USI2
        LDA #254
        STA I2
        JMP US6
USI2:   LDA N2OFF
        STA NOFF
        LDA N2LEN
        STA NLEN
        JSR FINDIT
        CMP #255
        BNE USI3
        JMP USNOHERE
USI3:   STA I2
US6:    JSR RULEFIND
        BNE USRUN
        JSR MSGDEF
        JMP NEWLINE
USRUN:  LDY #7
        LDA (RPL2),Y
        CMP #255
        BEQ USTXT
        JSR SETFLG
        JSR SETFLG2
USTXT:  JSR RMOVE
        LDY #5
        LDA (RPL2),Y
        STA PTR
        LDY #6
        LDA (RPL2),Y
        STA PTRH
        ORA PTR
        BNE USP
        JSR MSGDEF
        JMP NEWLINE
USP:    JSR PRSTR
        JMP NEWLINE
USNOHERE: LDA VERB
        CMP #19
        BNE USNH2
        LDA #<M_NOONE
        STA PTR
        LDA #>M_NOONE
        STA PTRH
        JMP USNH3
USNH2:  LDA #<M_NOHERE
        STA PTR
        LDA #>M_NOHERE
        STA PTRH
USNH3:
        JSR PRSTR
        JMP NEWLINE



; HELP: seznam příkazů
HELP:   LDA #<M_HELP1
        STA PTR
        LDA #>M_HELP1
        STA PTRH
        JSR PRSTR
        JSR NEWLINE
        LDA #<M_HELP2
        STA PTR
        LDA #>M_HELP2
        STA PTRH
        JSR PRSTR
        JMP NEWLINE

; ROOMTEXT: CHOS = popis místnosti CUR (poslední platný další popisek, jinak základní)
ROOMTEXT: JSR ROOMREC
        LDA #0
        STA CHML
        STA CHMH
        LDY #6
        LDA (RP),Y
        STA CHOSL
        INY
        LDA (RP),Y
        STA CHOSH
        LDY #8
        LDA (RP),Y
        BEQ RTEND
        STA SCNT
        LDY #9
        LDA (RP),Y
        STA SPTR
        LDY #10
        LDA (RP),Y
        STA SPTRH
RT1:    LDY #0
        LDA (SPTR),Y
        STA CDP
        LDY #1
        LDA (SPTR),Y
        STA CDPH
        JSR CONDOK
        BEQ RT2
        LDY #2
        LDA (SPTR),Y
        STA CHOSL
        LDY #3
        LDA (SPTR),Y
        STA CHOSH
        LDY #4
        LDA (SPTR),Y
        STA CHML
        LDY #5
        LDA (SPTR),Y
        STA CHMH
RT2:    LDA SPTR
        CLC
        ADC #6
        STA SPTR
        BCC RT3
        INC SPTRH
RT3:    DEC SCNT
        BNE RT1
RTEND:  RTS

; ITDESC: CHOS = popis předmětu z IR (poslední platný další popisek, jinak základní); CHFL = vznik nebo 255
ITDESC: LDA #0
        STA PMATCH
        STA CHML
        STA CHMH
        LDA #255
        STA CHFL
        LDY #3
        LDA (IR),Y
        STA CHOSL
        LDY #4
        LDA (IR),Y
        STA CHOSH
        LDA IR
        TAX
        LDY #12
        LDA (IR),Y
        BEQ ITDEND
        STA SCNT
        LDY #13
        LDA (IR),Y
        STA SPTR
        LDY #14
        LDA (IR),Y
        STA SPTRH
ID1:    LDY #0
        LDA (SPTR),Y
        STA CDP
        LDY #1
        LDA (SPTR),Y
        STA CDPH
        JSR CONDOK
        BEQ ID2
        LDY #2
        LDA (SPTR),Y
        STA CHOSL
        LDY #3
        LDA (SPTR),Y
        STA CHOSH
        LDY #4
        LDA (SPTR),Y
        STA CHFL
        LDY #5
        LDA (SPTR),Y
        STA CHML
        LDY #6
        LDA (SPTR),Y
        STA CHMH
        LDA #1
        STA PMATCH
ID2:    LDA SPTR
        CLC
        ADC #7
        STA SPTR
        BCC ID3
        INC SPTRH
ID3:    DEC SCNT
        BNE ID1
ITDEND: RTS
CHML:   .BYTE 0
CHMH:   .BYTE 0

; DOPROZ: prozkoumej <předmět>
DOPROZ: LDA NLEN
        BNE PZ0
        LDA #<M_EXWHAT
        STA PTR
        LDA #>M_EXWHAT
        STA PTRH
        JSR PRSTR
        JMP NEWLINE
PZ0:    JSR FINDIT
        CMP #255
        BNE PZ1
        LDA #<M_NOHERE
        STA PTR
        LDA #>M_NOHERE
        STA PTRH
        JSR PRSTR
        JMP NEWLINE
PZ1:    JSR ITREC
        JSR ITDESC
        LDA PMATCH
        BNE PZ1B
        JSR STPOP
PZ1B:   LDA CHOSL
        ORA CHOSH
        BNE PZ2
        LDA #<M_NOSPEC
        STA CHOSL
        LDA #>M_NOSPEC
        STA CHOSH
PZ2:    LDA CHOSL
        STA PTR
        LDA CHOSH
        STA PTRH
        JSR PRSTR
        JSR NEWLINE
        LDA CHFL
        CMP #255
        BEQ PZMV
        JSR SETFLG
PZMV:   LDA CHML
        STA CP2L
        LDA CHMH
        STA CP2H
        JMP RMOVE2


; ALLST: MATCH přes názvy všech stavů předmětu IR; A=1 když některý odpovídá
ALLST:  LDA IR
        TAX
        LDY #9
        LDA (IR),Y
        BEQ ASNO
        STA SCNT
        LDY #10
        LDA (IR),Y
        STA SPTR
        LDY #11
        LDA (IR),Y
        STA SPTRH
AS1:    LDY #1
        LDA (SPTR),Y
        STA NP
        INY
        LDA (SPTR),Y
        STA NPH
        JSR MATCH
        BNE ASYES
        LDA SPTR
        CLC
        ADC #5
        STA SPTR
        BCC AS2
        INC SPTRH
AS2:    DEC SCNT
        BNE AS1
ASNO:   LDA #0
        RTS
ASYES:  LDA #1
        RTS

; LOOKEX: řádek Východy: sever, jih, ... (podle nenulových východů místnosti CUR)
LOOKEX: JSR ROOMREC
        LDA #<M_EXITS
        STA PTR
        LDA #>M_EXITS
        STA PTRH
        JSR PRSTR
        LDA #0
        STA FLAG
        STA NEWR
LX1:    LDA NEWR
        CMP #6
        BCS LXEND
        TAY
        LDA (RP),Y
        BEQ LXNX
        LDA FLAG
        BEQ LX2
        LDA #<M_COMMA
        STA PTR
        LDA #>M_COMMA
        STA PTRH
        JSR PRSTR
LX2:    INC FLAG
        LDA NEWR
        JSR PRDIR
LXNX:   INC NEWR
        JMP LX1
LXEND:  LDA FLAG
        BNE LXDONE
        LDA #<M_NONE
        STA PTR
        LDA #>M_NONE
        STA PTRH
        JSR PRSTR
LXDONE: JMP NEWLINE

; PRDIR: vypíše název směru A (0..5) z tabulky DIRSTR
PRDIR:  STA CY
        LDA #<DIRSTR
        STA PTR
        LDA #>DIRSTR
        STA PTRH
PD1:    LDA CY
        BEQ PD3
        DEC CY
PD2:    LDY #0
        LDA (PTR),Y
        INC PTR
        BNE PD2N
        INC PTRH
PD2N:   CMP #0
        BNE PD2
        JMP PD1
PD3:    JMP PRSTR

; SNAP/RESTOR: zaloha a obnova stavu hry (priznaky, mista predmetu) pro novou hru po smrti
SNAP:   JSR CZERO
        LDY #31
SNP1:    LDA (FLGL),Y
        STA $A900,Y
        DEY
        BPL SNP1
        LDA #0
        STA ITI
SNP2:    LDA ITI
        CMP NITEMS
        BCS SNP3
        JSR ITREC
        LDY #0
        LDA (IR),Y
        LDX ITI
        STA $A800,X
        INC ITI
        JMP SNP2
SNP3:    RTS
RESTOR: JSR CZERO
        LDY #31
RST1:    LDA $A900,Y
        STA (FLGL),Y
        DEY
        BPL RST1
        LDA #0
        STA ITI
RST2:    LDA ITI
        CMP NITEMS
        BCS RST3
        JSR ITREC
        LDX ITI
        LDA $A800,X
        LDY #0
        STA (IR),Y
        INC ITI
        JMP RST2
RST3:    LDA STARTR
        STA CUR
        RTS
; DEATH: mistnost smrti - KONEC HRY, ceka na klavesu, nova hra od zacatku
WIN:    LDA #<M_WIN
        STA PTR
        LDA #>M_WIN
        STA PTRH
        JMP ENDGAME
DEATH:  LDA #<M_DEAD
        STA PTR
        LDA #>M_DEAD
        STA PTRH
ENDGAME: JSR PRSTR
        JSR NEWLINE
        JSR SAYTURNS
        LDA #<M_PRESS
        STA PTR
        LDA #>M_PRESS
        STA PTRH
        JSR PRSTR
        JSR KGET
        LDX #$FF
        TXS
        JSR RESTOR
        JSR TARM
        JSR CMOVE
        JSR CLRSCR
        JSR LOOK
        JMP MAIN
DBITS:  .BYTE 1,2,4,8,16,32

; ---- KODY A HESLA: seznam na ($4014): pocet, pak zaznamy po 16 B
; 0 typ (1 kod, 2 heslo), 1 mistnost (255 kdekoli), 2 smrt pri spatne odpovedi, 3/4 podminky,
; 5/6 text spravne, 7 priznak, 8/9 text spatne, 10 druhy priznak, 11/12 presuny, 13/14 odpoved (hlavni pamet), 15 opakovat
; vyresene kody: $A920+i (nuluje CZERO pri startu a nove hre)
CZERO:  LDX #0
        LDA #0
CZ1:    STA $A920,X
        INX
        CPX #224
        BNE CZ1
        LDX #0
CZ2:    STA $AA40,X
        INX
        CPX #32
        BNE CZ2
        STA TURNL
        STA TURNH
        RTS
DOCODE: LDA VERB
        SEC
        SBC #16
        STA CTYPE
        LDA #0
        STA CLEN
        STA CSP
        LDX NOFF
CN1:    CPX LEN
        BCS CN4
        LDA INBUF,X
        INX
        CMP #32
        BNE CN2
        LDA CLEN
        BEQ CN1
        LDA #1
        STA CSP
        JMP CN1
CN2:    PHA
        LDA CSP
        BEQ CN3
        LDA #0
        STA CSP
        LDY CLEN
        LDA #32
        STA CDBUF,Y
        INC CLEN
CN3:    PLA
        LDY CLEN
        STA CDBUF,Y
        INC CLEN
        JMP CN1
CN4:    LDA CLEN
        BNE CN5
        LDA CTYPE
        CMP #1
        BNE CN4H
        LDA #<M_CODEQ
        LDX #>M_CODEQ
        JMP CMSG
CN4H:   LDA #<M_SAYQ
        LDX #>M_SAYQ
        JMP CMSG
CN5:    LDA #0
        STA CFOUND
        STA CSOLV
        STA CALR
        STA CNOK
        STA CI
        LDA $4014
        ORA $4015
        BNE CN6
        JMP CNEND
CN6:    LDA $4014
        STA SPTR
        LDA $4015
        STA SPTRH
        LDY #0
        LDA (SPTR),Y
        STA CN
        LDA SPTR
        CLC
        ADC #1
        STA RPL2
        LDA SPTRH
        ADC #0
        STA RPH2
CL1:    LDA CI
        CMP CN
        BCC CL1A
        JMP CNEND
CL1A:   LDY #0
        LDA (RPL2),Y
        CMP CTYPE
        BNE CLNX
        LDY #1
        LDA (RPL2),Y
        CMP #255
        BEQ CL2
        CMP CUR
        BNE CLNX
CL2:    LDX CI
        LDA $A920,X
        BEQ CL3
        LDA #1
        STA CSOLV
        JSR CMATCH
        BEQ CLNX
        LDA #1
        STA CALR
        JMP CLNX
CL3:    LDA #1
        STA CFOUND
        LDA RPL2
        STA CLSTL
        LDA RPH2
        STA CLSTH
        JSR CMATCH
        BEQ CLNX
        LDY #3
        LDA (RPL2),Y
        STA CDP
        INY
        LDA (RPL2),Y
        STA CDPH
        JSR CONDOK
        BEQ CLNC
        JMP CSUCC
CLNC:   LDA #1
        STA CNOK
CLNX:   LDA RPL2
        CLC
        ADC #16
        STA RPL2
        BCC CLN2
        INC RPH2
CLN2:   INC CI
        JMP CL1
CNEND:  LDA CFOUND
        BNE CB1
        LDA CSOLV
        BEQ CNO
CDONE:  LDA #<M_CDONE
        LDX #>M_CDONE
        JMP CMSG
CNO:    LDA CTYPE
        CMP #1
        BNE CNOH
        LDA #<M_CNONE
        LDX #>M_CNONE
        JMP CMSG
CNOH:   LDA #<M_SNONE
        LDX #>M_SNONE
        JMP CMSG
CB1:    LDA CALR
        BNE CDONE
        LDA CLSTL
        STA RPL2
        LDA CLSTH
        STA RPH2
        LDY #8
        LDA (RPL2),Y
        STA PTR
        INY
        LDA (RPL2),Y
        STA PTRH
        ORA PTR
        BNE CB3
        LDA CTYPE
        CMP #1
        BNE CB2H
        LDA #<M_CBAD
        STA PTR
        LDA #>M_CBAD
        STA PTRH
        JMP CB3
CB2H:   LDA #<M_SBAD
        STA PTR
        LDA #>M_SBAD
        STA PTRH
CB3:    JSR PRSTR
        LDA CNOK
        BNE CB4
        LDY #2
        LDA (RPL2),Y
        BEQ CB4
        JSR NEWLINE
        JSR NEWLINE
        JMP DEATH
CB4:    JMP NEWLINE
CSUCC:  LDY #15
        LDA (RPL2),Y
        BNE CSU1
        LDX CI
        LDA #1
        STA $A920,X
CSU1:
        LDY #7
        LDA (RPL2),Y
        CMP #255
        BEQ CS1
        JSR SETFLG
        JSR SETFLG2
CS1:    JSR RMOVE
        LDY #5
        LDA (RPL2),Y
        STA PTR
        INY
        LDA (RPL2),Y
        STA PTRH
        ORA PTR
        BNE CS2
        LDA #<M_COK
        STA PTR
        LDA #>M_COK
        STA PTRH
CS2:    JSR PRSTR
        JMP NEWLINE
CMSG:   STA PTR
        STX PTRH
        JSR PRSTR
        JMP NEWLINE
; CMATCH: A=1, kdyz upravena odpoved hrace (CDBUF, CLEN) je stejna jako odpoved zaznamu (RPL2)+13
CMATCH: LDY #13
        LDA (RPL2),Y
        STA SPTR
        INY
        LDA (RPL2),Y
        STA SPTRH
        LDY #0
CM1:    CPY CLEN
        BEQ CM2
        LDA (SPTR),Y
        CMP CDBUF,Y
        BNE CMNO
        INY
        JMP CM1
CM2:    LDA (SPTR),Y
        BNE CMNO
        LDA #1
        RTS
CMNO:   LDA #0
        RTS

DIRSTR: .BYTE "SEVER",0,"JIH",0,"VYCHOD",0,"ZAPAD",0,"NAHORU",0,"DOLU",0
ENGEND:
; ---- druha cast enginu nad obrazovkou ($AB00-$AFFF, pod znakovou sadou): hlasky ----
        .ORG $AB00
; ---- banky: 130XE (4 banky) a 320 KB (az 16 bank, zjistene pri nahravani) ----
; TXMODE: 0 = 800XE, 1 = 130XE, 2 = 320 KB (nastavi segment XEX); NEEDBK = pocet bank, ktere hra potrebuje
TXMODE: .BYTE 0
NEEDBK: .BYTE 0
BKN:    .BYTE 0
BKCNT:  .BYTE 4
; hodnoty PORTB pro banky 0-15 (vychozi = 130XE)
BKTAB:  .BYTE $E3,$E7,$EB,$EF,0,0,0,0,0,0,0,0,0,0,0,0
BKSAV:  .BYTE 0
BKTV:   .BYTE 0
BKTC:   .BYTE 0
; BKSTUB: XEX INIT. Zkopíruje okno $4000-$7FFF z hlavní paměti do extra banky BKN a zvýší BKN.
BKSTUB: LDA BKN
        CMP BKCNT
        BCS BKINC
        LDA #0
        STA SRCL
        LDA #$40
        STA SRCH
        LDY #0
BK1:    LDA (SRCL),Y
        PHA
        LDX BKN
        LDA BKTAB,X
        STA PORTB
        PLA
        STA (SRCL),Y
        LDA #$FF
        STA PORTB
        INY
        BNE BK1
        INC SRCH
        LDA SRCH
        CMP #$80
        BNE BK1
; BKINC: XEX INIT pro prazdnou banku (jen posune pocitadlo)
BKINC:  INC BKN
        RTS
; BKPV: A = cislo kombinace 0-31 -> A = hodnota PORTB (bity 2,3 a 5,6,7; bit 4 = 0 prepne CPU do banky)
BKPV:   PHA
        AND #$1C
        ASL A
        ASL A
        ASL A
        STA BKTV
        PLA
        AND #$03
        ASL A
        ASL A
        ORA BKTV
        ORA #$03
        RTS
; BKDET: XEX INIT. Najde banky (Compy Shop, Rambo, vetsi rozsireni): do kazde kombinace zapise
; jeji cislo na $4000, pak cte zpet; banka patri kombinaci, jejiz cislo tam zustalo.
BKDET:  LDA $4000
        STA BKSAV
        LDX #0
BD1:    TXA
        JSR BKPV
        STA PORTB
        STX $4000
        INX
        CPX #32
        BNE BD1
        LDA #$FF
        STA PORTB
        STA $4000
        LDY #0
        LDX #0
BD2:    TXA
        JSR BKPV
        STA PORTB
        LDA $4000
        STA BKTC
        LDA #$FF
        STA PORTB
        CPX BKTC
        BNE BD3
        TXA
        JSR BKPV
        STA BKTAB,Y
        INY
        CPY #16
        BEQ BD4
BD3:    INX
        CPX #32
        BNE BD2
BD4:    STY BKCNT
        LDA BKSAV
        STA $4000
        RTS
; TXP32: 320 KB: ukazatel P = (banka*$4000 + offset)/4 -> banka = P>>12, okno $4000 + (P & $0FFF)*4
TXP32:  LDA TXSH
        AND #$0F
        STA PWPH
        LDA TXSL
        ASL A
        ROL PWPH
        ASL A
        ROL PWPH
        STA PWPL
        LDA PWPH
        ORA #$40
        STA PWPH
        LDA TXSH
        LSR A
        LSR A
        LSR A
        LSR A
        STA PWBK
        RTS
; MEMCK: 320 KB a malo bank -> hlaska a konec
MEMCK:  LDA TXMODE
        CMP #2
        BNE MCX
        LDA BKCNT
        CMP NEEDBK
        BCS MCX
        LDA #<M_MEM
        STA PTR
        LDA #>M_MEM
        STA PTRH
        JSR PRSTR
MCL:    JMP MCL
MCX:    RTS
M_MEM:  .BYTE "HRA POTREBUJE 320 KB PAMETI.",0
M_ZADEJ: .BYTE "ZADEJ PRIKAZ: ",0
M_PROMPT: .BYTE "> ",0
M_EOL:  .BYTE $9B,0
M_NOTU: .BYTE "TOMU NEROZUMIM.",0
M_NOWAY: .BYTE "TUDY NEJDE.",0
M_STAND: .BYTE "STOJI ZDE: ",0
M_TURNS: .BYTE "POCET TAHU: ",0
M_LEFT: .BYTE "ZBYVAJICI TAHY: ",0
M_SEE:  .BYTE "VIDIS ZDE: ",0
M_COMMA: .BYTE ", ",0
M_DOT:  .BYTE ".",0
M_HAVE: .BYTE "MAS U SEBE: ",0
M_FULL: .BYTE "TOLIK VECI NEPOBERES.",0
M_NOTHING: .BYTE "NEMAS NIC.",0
M_TAKEN: .BYTE "VZAL JSI: ",0
M_DROPPED: .BYTE "POLOZIL JSI: ",0
M_NOHERE: .BYTE "TADY TAKOVOU VEC NEVIDIM.",0
M_NOHAVE: .BYTE "TAKOVOU VEC NEMAS.",0
M_TAKEWHAT: .BYTE "CO MAM VZIT?",0
M_DROPWHAT: .BYTE "CO MAM POLOZIT?",0
M_LOCKED: .BYTE "TUDY ZATIM NEJDE.",0
M_USEWHAT: .BYTE "CO MAM POUZIT?",0
M_NOTHAPP: .BYTE "NIC SE NESTALO.",0
M_OPENWHAT: .BYTE "CO MAM OTEVRIT?",0
M_CLOSEWHAT: .BYTE "CO MAM ZAVRIT?",0
M_GIVEWHAT: .BYTE "CO MAM DAT?",0
M_NOOPEN: .BYTE "NEJDE TO OTEVRIT.",0
M_NOCLOSE: .BYTE "NEJDE TO ZAVRIT.",0
M_NOGIVE: .BYTE "NEMAS KOMU TO DAT.",0
M_TALKWHAT: .BYTE "S KYM MAM MLUVIT?",0
M_NOONE: .BYTE "NIKDO TAKOVY TU NENI.",0
M_NOTALK: .BYTE "ODPOVEDI SE NEDOCKAS.",0
M_HELP1: .BYTE "PRIKAZY: SEVER JIH VYCHOD ZAPAD NAHORU",$9B,"DOLU SITUACE INVENTAR SEBER POLOZ TAHY",0
M_HELP2: .BYTE "PROZKOUMEJ POUZIJ (X NA Y) OTEVRI ZAVRI",$9B,"DEJ ZADEJ KOD X REKNI X MLUV X POMOC",0
M_EXWHAT: .BYTE "CO MAM PROZKOUMAT?",0
M_NOSPEC: .BYTE "NIC ZVLASTNIHO.",0
M_WIN:  .BYTE "VYHRAL JSI!",0
M_DEAD: .BYTE "KONEC HRY",0
M_PRESS: .BYTE "STISKNI KLAVESU",0
M_CODEQ: .BYTE "JAKY KOD?",0
M_SAYQ: .BYTE "CO MAM RICT?",0
M_CBAD: .BYTE "SPATNY KOD.",0
M_SBAD: .BYTE "TO NENI SPRAVNE HESLO.",0
M_CDONE: .BYTE "TO UZ MAS ZA SEBOU.",0
M_CNONE: .BYTE "TADY NENI KAM ZADAT KOD.",0
M_SNONE: .BYTE "NIKDO TI NEODPOVEDEL.",0
M_COK:  .BYTE "SPRAVNE.",0
M_EXITS: .BYTE "MOZNE SMERY: ",0
M_NONE: .BYTE "NIKAM.",0
M_DARK: .BYTE "VE TME NIC NENAJDES.",0
M_NIC:  .BYTE "NIC.",0
M_STAT: .BYTE "TOHLE SE NEDA VZIT.",0
ENG2END:
