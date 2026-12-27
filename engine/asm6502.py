# Malý dvouprůchodový assembler pro 6502 (podmnožina pro engine textovky).
import re

OPS = {
 'LDA': {'imm':0xA9,'zp':0xA5,'zpx':0xB5,'abs':0xAD,'absx':0xBD,'absy':0xB9,'indy':0xB1},
 'LDX': {'imm':0xA2,'zp':0xA6,'zpy':0xB6,'abs':0xAE,'absy':0xBE},
 'LDY': {'imm':0xA0,'zp':0xA4,'zpx':0xB4,'abs':0xAC,'absx':0xBC},
 'STA': {'zp':0x85,'zpx':0x95,'abs':0x8D,'absx':0x9D,'absy':0x99,'indy':0x91},
 'STX': {'zp':0x86,'abs':0x8E},
 'STY': {'zp':0x84,'abs':0x8C},
 'CMP': {'imm':0xC9,'zp':0xC5,'abs':0xCD,'absx':0xDD,'absy':0xD9,'indy':0xD1},
 'CPX': {'imm':0xE0,'zp':0xE4,'abs':0xEC},
 'CPY': {'imm':0xC0,'zp':0xC4,'abs':0xCC},
 'INC': {'zp':0xE6,'abs':0xEE},
 'DEC': {'zp':0xC6,'abs':0xCE},
 'ADC': {'imm':0x69,'zp':0x65,'zpx':0x75,'abs':0x6D,'absx':0x7D,'absy':0x79,'indy':0x71},
 'SBC': {'imm':0xE9,'zp':0xE5,'zpx':0xF5,'abs':0xED,'absx':0xFD,'absy':0xF9,'indy':0xF1},
 'AND': {'imm':0x29,'zp':0x25,'zpx':0x35,'abs':0x2D,'absx':0x3D,'absy':0x39,'indy':0x31},
 'EOR': {'imm':0x49,'zp':0x45,'zpx':0x55,'abs':0x4D,'absx':0x5D,'absy':0x59,'indy':0x51},
 'ORA': {'imm':0x09,'zp':0x05,'zpx':0x15,'abs':0x0D,'absx':0x1D,'absy':0x19,'indy':0x11},
 'ASL': {'acc':0x0A,'zp':0x06,'abs':0x0E},
 'LSR': {'acc':0x4A,'zp':0x46,'abs':0x4E},
 'ROL': {'acc':0x2A,'zp':0x26,'abs':0x2E,'zpx':0x36,'absx':0x3E},
 'ROR': {'acc':0x6A,'zp':0x66,'abs':0x6E,'zpx':0x76,'absx':0x7E},
 'JSR': {'abs':0x20},
 'JMP': {'abs':0x4C},
 'RTS': {'imp':0x60},
 'INX': {'imp':0xE8}, 'INY': {'imp':0xC8}, 'DEX': {'imp':0xCA}, 'DEY': {'imp':0x88},
 'TAX': {'imp':0xAA}, 'TAY': {'imp':0xA8}, 'TXA': {'imp':0x8A}, 'TXS': {'imp':0x9A}, 'TSX': {'imp':0xBA}, 'TYA': {'imp':0x98},
 'PHA': {'imp':0x48}, 'PLA': {'imp':0x68}, 'CLC': {'imp':0x18}, 'SEC': {'imp':0x38},
 'NOP': {'imp':0xEA},
}
BR = {'BPL':0x10,'BMI':0x30,'BCC':0x90,'BCS':0xB0,'BNE':0xD0,'BEQ':0xF0}

def split_args(s):
    out, cur, q = [], '', False
    for ch in s:
        if ch == '"': q = not q
        if ch == ',' and not q:
            out.append(cur.strip()); cur = ''
        else:
            cur += ch
    if cur.strip() or out: out.append(cur.strip())
    return out

def parse_lines(src):
    rows = []
    for no, raw in enumerate(src.split('\n'), 1):
        line = raw
        # komentář mimo řetězce
        q = False; cut = len(line)
        for i, ch in enumerate(line):
            if ch == '"': q = not q
            if ch == ';' and not q: cut = i; break
        line = line[:cut].rstrip()
        if not line.strip(): continue
        label = None
        m = re.match(r'^([A-Za-z_][A-Za-z0-9_]*):\s*(.*)$', line)
        if m: label, line = m.group(1), m.group(2)
        if not line.strip():
            rows.append((no, label, None, None, None)); continue
        m = re.match(r'^([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.+)$', line.strip())
        if m and not label:
            rows.append((no, None, '=', m.group(1), m.group(2).strip())); continue
        parts = line.strip().split(None, 1)
        mn = parts[0].upper()
        arg = parts[1].strip() if len(parts) > 1 else ''
        rows.append((no, label, mn, arg, None))
    return rows

class Asm:
    def __init__(self):
        self.syms = {}
        self.org = None

    def ev(self, tok, final):
        t = tok.strip()
        if t.startswith('<'): return self.ev(t[1:], final) & 0xFF
        if t.startswith('>'): return (self.ev(t[1:], final) >> 8) & 0xFF
        if t.startswith('$'): return int(t[1:], 16)
        if re.fullmatch(r'\d+', t): return int(t)
        if t in self.syms: return self.syms[t]
        if final: raise ValueError('neznámý symbol: ' + t)
        return 0

    def operand(self, arg, mn, final):
        """Vrátí (mód, hodnota) podle zápisu operandu."""
        if arg == '': return 'imp', None
        if arg.upper() == 'A': return 'acc', None
        if mn in BR: return 'rel', self.ev(arg, final)
        if arg.startswith('#'): return 'imm', self.ev(arg[1:], final)
        m = re.fullmatch(r'\((.+)\),\s*[Yy]', arg)
        if m: return 'indy', self.ev(m.group(1), final)
        m = re.fullmatch(r'(.+),\s*[Xx]', arg)
        if m:
            v = self.ev(m.group(1), final)
            if re.fullmatch(r'\$[0-9A-Fa-f]{1,2}|\d{1,3}', m.group(1).strip()) and 'zpx' in OPS.get(mn, {}): return 'zpx', v
            return 'absx', v
        m = re.fullmatch(r'(.+),\s*[Yy]', arg)
        if m:
            v = self.ev(m.group(1), final)
            if re.fullmatch(r'\$[0-9A-Fa-f]{1,2}|\d{1,3}', m.group(1).strip()) and 'zpy' in OPS.get(mn, {}): return 'zpy', v
            return 'absy', v
        v = self.ev(arg, final)
        lit = re.fullmatch(r'\$[0-9A-Fa-f]{1,2}|\d{1,3}', arg.strip())
        if lit and v < 256 and 'zp' in OPS.get(mn, {}): return 'zp', v
        return 'abs', v

    def size(self, mode):
        return {'imp':1,'acc':1,'imm':2,'zp':2,'zpx':2,'zpy':2,'indy':2,'rel':2,'abs':3,'absx':3,'absy':3}[mode]

    def assemble(self, src):
        rows = parse_lines(src)
        out = {}
        for final in (False, True):
            pc = 0; out = {}; base = None; buf = bytearray()
            segstarts = []
            for no, label, mn, arg, extra in rows:
                if mn == '=':
                    self.syms[arg] = self.ev(extra, final) if final else self.syms.get(arg, self.ev(extra, False))
                    continue
                if label and not final: self.syms[label] = pc
                if mn is None: continue
                if mn == '.ORG' or mn == 'ORG' or mn == '*=':
                    pc = self.ev(arg, final); base = pc if base is None else base
                    if final:
                        self.org = base
                        segstarts.append((pc, len(buf)))
                    continue
                if base is None: base = pc
                if mn == '.BYTE':
                    data = self.bytes_of(arg, final)
                    if final: buf += bytes(data)
                    pc += len(data); continue
                if mn in BR:
                    mode, v = 'rel', self.ev(arg, final)
                    if not final: pc += 2; continue
                    off = v - (pc + 2)
                    if not (-128 <= off <= 127): raise ValueError(f'{no}: skok mimo rozsah {off}')
                    buf += bytes([BR[mn], off & 0xFF]); pc += 2; continue
                if mn not in OPS: raise ValueError(f'{no}: neznámá instrukce {mn}')
                mode, v = self.operand(arg, mn, final)
                if mode == 'acc' and 'acc' not in OPS[mn]: mode = 'imp'
                if mode == 'imp' and 'imp' not in OPS[mn] and 'acc' in OPS[mn]: mode = 'acc'
                if mode not in OPS[mn]:
                    if mode == 'abs' and 'zp' in OPS[mn] and False: pass
                    raise ValueError(f'{no}: režim {mode} není pro {mn}')
                op = OPS[mn][mode]
                if final:
                    buf.append(op)
                    if mode in ('imp','acc'): pass
                    elif self.size(mode) == 2: buf.append(v & 0xFF)
                    else: buf += bytes([v & 0xFF, (v >> 8) & 0xFF])
                pc += self.size(mode)
            # druhý průchod používá hodnoty z prvního
        # segmenty podle .ORG: self.segments = [(adresa, bajty), ...]; vrací se první segment (kód od $2000)
        self.segments = []
        for k, (addr, off) in enumerate(segstarts):
            end = segstarts[k+1][1] if k+1 < len(segstarts) else len(buf)
            if end > off: self.segments.append((addr, bytes(buf[off:end])))
        if not self.segments: self.segments = [(self.org, bytes(buf))]
        return self.segments[0][0], self.segments[0][1]

    def bytes_of(self, arg, final):
        res = []
        for item in split_args(arg):
            if item.startswith('"'):
                res += list(item[1:-1].encode('latin-1'))
            elif item == '':
                continue
            else:
                res.append(self.ev(item, final) & 0xFF)
        return res
