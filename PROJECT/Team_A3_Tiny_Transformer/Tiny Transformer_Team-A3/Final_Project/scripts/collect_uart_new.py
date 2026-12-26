#!/usr/bin/env python3
"""Collect proposed UART CSV or parse saved logs; no hardware assumptions."""
import argparse, csv, math, statistics, sys
from pathlib import Path
HEADER = 'mode,run,cycles,clock_hz,failed_outputs,max_abs_error,pass'.split(',')
MODES = {'cpu_attention','fpga_attention','cpu_full','hybrid_full','cpu_arithmetic','hybrid_arithmetic'}
def parse(lines):
    seen=set()
    for line in lines:
        fields=next(csv.reader([line.strip()]))
        if not fields or fields[0] not in MODES: continue
        try:
            if len(fields)!=7: raise ValueError('column count')
            mode=fields[0]; run,cycles,hz,failed=map(int,fields[1:5]); error=float(fields[5]); passed=int(fields[6])
            if run<1 or cycles<1 or cycles>=2**32 or hz<=0 or failed<0 or not math.isfinite(error) or error<0 or passed not in (0,1) or (passed and failed): raise ValueError('invalid values')
            if (mode,run) in seen: raise ValueError('duplicate trial')
            seen.add((mode,run)); yield fields
        except ValueError as exc:
            print('Rejected row:',line.strip(),exc,file=sys.stderr)
def main():
    p=argparse.ArgumentParser(); src=p.add_mutually_exclusive_group(required=True); src.add_argument('--port'); src.add_argument('--input',type=Path); p.add_argument('--output',type=Path,required=True); p.add_argument('--count',type=int,default=200); p.add_argument('--baud',type=int,default=115200); p.add_argument('--timeout',type=float,default=30); a=p.parse_args()
    if a.count<1 or a.timeout<=0: p.error('positive count and timeout required')
    if a.input and a.input.resolve()==a.output.resolve(): p.error('input and output must differ')
    rows=[]
    if a.input:
        with a.input.open() as f: rows=list(parse(f))
    else:
        import serial
        with serial.Serial(a.port,a.baud,timeout=a.timeout) as port:
            def lines():
                while True:
                    line=port.readline()
                    if not line: return
                    yield line.decode('ascii',errors='replace')
            for row in parse(lines()):
                rows.append(row)
                if len(rows)>=a.count: break
    with a.output.open('w',newline='') as f:
        w=csv.writer(f); w.writerow(HEADER); w.writerows(rows)
    for mode in sorted({r[0] for r in rows}):
        group=[r for r in rows if r[0]==mode]; times=[int(r[2])/int(r[3])*1e6 for r in group if r[6]=='1']; print(mode,'records',len(group),'passed',len(times),'failed',len(group)-len(times))
        if times: print('us min/mean/max/sample_std:',min(times),statistics.mean(times),max(times),statistics.stdev(times) if len(times)>1 else 'N/A')
    if not rows or (a.port and len(rows)<a.count): print('Incomplete capture; inspect output and serial settings',file=sys.stderr); return 1
    return 0
if __name__=='__main__': sys.exit(main())
