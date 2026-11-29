import re,sys,collections
seen=set();by=collections.defaultdict(list)
for f in sys.argv[1:]:
    for l in open(f):
        d=dict(re.findall(r'(\w+)=(\S*)',l)); k=(d['level'],d['seed'])
        if k in seen: continue
        seen.add(k); by[int(d['level'])].append(d)
print("lvl mode    trap  B  n  win%  used/start  lossGoalLeft lossProg timedOutLoss peak secs")
for lv in sorted(by):
    R=by[lv]; w=[r for r in R if r['result']=='won']; lo=[r for r in R if r['result']=='lost']
    used=[int(r['start_moves'])-int(r['moves_left']) for r in w] if R[0]['mode']!='race' else [int(r['moves']) for r in w]
    gl=[int(r.get('goal_left',0)) for r in lo]; lp=[float(r['progress']) for r in lo]
    to=sum(1 for r in lo if float(r.get('danger_end',0))>=0.99)
    pk=sum(float(r['danger_peak']) for r in R)/len(R); sc=sum(int(r['secs']) for r in R)/len(R)
    print(f"{lv:3d} {R[0]['mode']:7s} {R[0]['trap'] or '-':5s} {'B' if R[0]['boss']=='true' else ' '} {len(R):2d} {100*len(w)/len(R):5.0f}  {sum(used)/max(1,len(used)):5.1f}/{R[0]['start_moves'] if R[0]['mode']!='race' else '-':4s}  {sum(gl)/max(1,len(gl)):5.1f}  {sum(lp)/max(1,len(lp)):5.2f}  {to:3d}  {pk:5.2f} {sc:5.0f}")
