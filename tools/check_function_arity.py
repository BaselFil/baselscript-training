# Check the number of parameters of every $function(...) call in .script files against functions.def.
# Usage: python3 check_function_arity.py <functions.def> <folder with .script files>
import re,glob,os,sys
D=sys.argv[1] if len(sys.argv)>1 else '/home/claude/out/clean/functions.def'
S=sys.argv[2] if len(sys.argv)>2 else '/home/claude/site/scripts_public'
spec={}
for l in open(D,encoding='utf-8-sig'):
    if not l.strip() or l.startswith('//'): continue
    f=l.rstrip('\n').split(';')
    if len(f)<3 or f[0]=='name': continue
    names={f[0].lower()}|{x.lower() for x in (f[1].split('|') if f[1] else []) if x}
    for n in list(names): names.add(n.split('.')[-1])
    for n in names: spec.setdefault(n,f[2].strip())
def ok(sp,n):
    if sp in ('','*'): return True
    for alt in sp.split('|'):
        if '..' in alt:
            a,b=alt.split('..'); lo=0 if a=='*' else int(a); hi=10**9 if b=='*' else int(b)
            if lo<=n<=hi: return True
        elif alt.isdigit() and int(alt)==n: return True
    return False
def split_args(s):
    out=[];d=0;q=False;cur=''
    for c in s:
        if c=='"': q=not q
        if not q:
            if c in '([': d+=1
            if c in ')]': d-=1
            if c==',' and d==0: out.append(cur);cur='';continue
        cur+=c
    out.append(cur); return [x for x in out] if s.strip() else []
def calls(line):
    res=[]
    for m in re.finditer(r'\$([A-Za-z_][\w.]*)\s*\(',line):
        i=m.end();d=1;q=False
        while i<len(line) and d>0:
            c=line[i]
            if c=='"': q=not q
            elif not q:
                if c=='(': d+=1
                elif c==')': d-=1
            i+=1
        if d==0: res.append((m.group(1),line[m.end():i-1]))
    return res
bad=[];unk={};total=0
for f in sorted(glob.glob(S+'/*.script')):
    for n,line in enumerate(open(f,encoding='utf-8',errors='replace'),1):
        t=line.split('//')[0]
        if '$' not in t: continue
        stack=[t]
        while stack:
            cur=stack.pop()
            for name,args in calls(cur):
                total+=1
                key=name.lower(); k2=key.split('.')[-1]
                sp=spec.get(key,spec.get(k2))
                if sp is None: unk.setdefault(name,[]).append((os.path.basename(f),n)); 
                else:
                    cnt=len(split_args(args))
                    if not ok(sp,cnt): bad.append((os.path.basename(f),n,name,cnt,sp,line.strip()[:110]))
                stack.append(args)
print('calls checked:',total)
print('WRONG ARITY:',len(bad))
for b in bad: print(' ',b)
print('unknown names (user functions etc.):',{k:len(v) for k,v in unk.items()})
