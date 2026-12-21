import os
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
import re,statistics as s,csv,matplotlib.pyplot as plt
from pathlib import Path
log=Path('UART.txt').read_text(encoding='utf-8-sig')
def save(name,header,rows):
 with open(name+'.csv','w',newline='') as f:
  w=csv.writer(f);w.writerow(header.split(','));w.writerows(rows)
modes=['CPU','FPGA']
summary=[]
for m in modes:
 rows=[l.split(',') for l in log.splitlines() if ','+m+',' in l]
 assert [int(r[0]) for r in rows]==list(range(1,101))
 assert all(r[2:6]==['7','6','13','13'] and r[7]=='1' for r in rows)
 save(m+'_Benchmark','run,mode,a,b,prediction,expected,cycles,correct',rows)
 v=[int(r[6]) for r in rows]
 summary.append([m,len(v),s.mean(v),min(v)/1e5,s.mean(v)/1e5,max(v)/1e5,s.stdev(v)/100])
save('Performance','mode,runs,mean_cycles,min_ms,mean_ms,max_ms,sample_sd_us',summary)
d={}
repeat=[]
for b in log.split('SINGLE INFERENCE')[1:]:
 a,x,m,p,e,c,t,k=re.findall(' = (.*)',b.split('----')[0])
 a,x,p,e,c=map(int,[a,x,p,e,c])
 assert e==a+x and (p==e)==(k=='CORRECT') and float(t.split()[0])==c/100
 if (a,x)==(7,6) and m.split()[0] in d.get((a,x),{}):
  repeat.append([m,a,x,p,e,c,c/1e5,k])
  continue
 row=d.setdefault((a,x),{});assert m.split()[0] not in row
 row[m.split()[0]]=p,c
assert len(d)==13 and len(repeat)==2
assert all(r[3]==13 for r in repeat)
save("Stability","mode,a,b,prediction,expected,cycles,latency_ms,status",repeat)
data=[]
for (a,b),r in d.items():
 (p,c),(q,h)=map(r.get,modes)
 data.append(['initial' if (a,b)==(7,6) else 'additional',a,b,a+b,p,q,abs(p-a-b),abs(q-a-b),c,h,c/1e5,h/1e5,c/h])
save('Predictions','group,a,b,expected,cpu,hybrid,cpu_abs_error,hybrid_abs_error,cpu_cycles,hybrid_cycles,cpu_ms,hybrid_ms,speedup',data)
assert all(r[4]==r[5] for r in data)
assert [r[1:6] for r in data if r[6]]==[[15,15,30,62,62]]
u,v=[s.mean(r[i] for r in data) for i in [10,11]]
x,y=[r[4] for r in summary]
print(summary,u,v,u/v,x/y)
report=f"""Team A3 | Deepak Kapil | Nexys A7-100T
I tested the trained Transformer with MicroBlaze CPU and FPGA hybrid inference.
I used the 100 MHz timer and measured the arithmetic inference call. UART printing and button waits were outside the timed interval.

7 + 6 benchmark: 100 runs per mode, all predicted 13.
Mean CPU {x:.5f} ms, hybrid {y:.5f} ms. Ratio of means {x/y:.4f}x. Latency fell by {100*(1-y/x):.2f}%.

13 distinct pairs: 12/13 correct per mode (92.31%). Mean CPU {u:.5f} ms, hybrid {v:.5f} ms, speedup {u/v:.4f}x.
I counted 7 + 6 once for accuracy. Both modes agreed on all 13 predictions.
After a five-minute wait without a reset, both modes returned 13 again for 7 + 6.
The operator confirmed the wait. UART has no wall-clock timestamps. Stability.csv contains these two repeat tests.
The 100-run timings exclude the additional single tests. Performance.csv gives sample standard deviation in microseconds.
Both predicted 62 for 15 + 15 instead of 30. The absolute error was 32. The cause remains open.
These selected cases do not establish held-out accuracy. The log does not include internal floating-point outputs.
FPGA in the CSV means hybrid. Run python analyze.py here with matplotlib installed to regenerate the tables and figure."""
Path('Readme.txt').write_text(report)
fig,axes=plt.subplots(1,3,figsize=(11,4))
for ax,title,vals,limit,suffix in zip(axes,['Mean latency (ms)','Speedup vs CPU','Accuracy (%)'],[[x,y],[1,x/y],[1200/13]*2],[350,2.7,110],['','x','%']):
 bars=ax.bar(['CPU','Hybrid'],vals,color=['#29496a','#078377'],width=.58)
 ax.bar_label(bars,labels=[f'{z:.2f}'+suffix for z in vals],padding=4)
 ax.set_ylim(0,limit);ax.set_title(title,weight='bold');ax.spines[['top','right']].set_visible(False)
 ax.set_xlabel('13 distinct pairs' if suffix=='%' else '7 + 6   |   100 runs per mode',labelpad=10)
fig.suptitle('Team A3   /   Trained Transformer on Nexys A7-100T',fontsize=15)
fig.tight_layout(pad=1.6);fig.savefig('Comparison.png',dpi=180)
