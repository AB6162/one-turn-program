#!/usr/bin/env python3
"""Scan the m=1 master inequality for the hybrid transfer lemma.

For every D <= N, compute

    Err_1(D; log D) = sum_{r<=D} |h_1(r)| (V~(D/r) + log(D) A~(D/r)),

where A~,V~ are exact for y <= 5000 and the Ramaré H1/H2 bounds for y > 5000,
and find the maximum of Err_1/(H_1(D)-1).

Run:
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python3 scripts/hybrid_scan.py 1000000

Expected (N=10^6): max ratio 0.3902... at D=5616.
This is numerical evidence, not a proof.
"""
import math, numpy as np, sys, time
N=int(sys.argv[1]) if len(sys.argv)>1 else 200000
Y0=5000
# exact A,V up to Y0
mu=np.ones(Y0+1,dtype=np.int8); mu[0]=0
sieve=np.ones(Y0+1,dtype=bool); sieve[:2]=False
for p in range(2,int(Y0**0.5)+1):
    if sieve[p]: sieve[p*p:Y0+1:p]=False
for p in np.nonzero(sieve)[0]:
    mu[p::p]*=-1
    pp=p*p
    if pp<=Y0: mu[pp::pp]=0
g=np.zeros(Y0+1); g[1:]=mu[1:].astype(float)/np.arange(1,Y0+1)
Aex=np.zeros(Y0+1); Vex=np.zeros(Y0+1)
for y in range(1,Y0+1):
    Aex[y]=g[1:y+1].sum()
    Vex[y]=sum(g[j]*math.log(y/j) for j in range(1,y+1))
def Aupper(y):
    if y<687: return 3/(2*math.sqrt(y))
    c=1/69 if y>=96955 else (1/40 if y>=24270 else (1/25 if y>=3470 else 1/12))
    return c/math.log(y)
def Vupper(y):
    if y<2: return 1.0
    c=1/389 if y>=3155 else (203/10000 if y>=16 else 213/1000)
    return c/math.log(y)
At=np.zeros(N+1); Vt=np.zeros(N+1)
for y in range(1,min(Y0,N)+1):
    At[y]=abs(Aex[y]); Vt[y]=abs(Vex[y]-1)
for y in range(Y0+1,N+1):
    At[y]=Aupper(y); Vt[y]=Vupper(y)
# h_1 and abs h
spf=list(range(N+1))
for i in range(2,int(N**0.5)+1):
    if spf[i]==i:
        for j in range(i*i,N+1,i):
            if spf[j]==j: spf[j]=i
h=np.zeros(N+1); h[1]=1.0
for n in range(2,N+1):
    x=n; val=1.0
    while x>1:
        p=spf[x]; e=0
        while x%p==0: x//=p; e+=1
        loc=1.0 if p==2 else -1.0/(p-1)
        val*=loc/(p**e)
    h[n]=val
a=np.abs(h)
H=np.cumsum(h)
CV=np.zeros(N+1); CA=np.zeros(N+1)
t0=time.time()
for r in range(1,N+1):
    if a[r]==0: continue
    L=N//r
    CV[r::r]+=a[r]*Vt[1:L+1]
    CA[r::r]+=a[r]*At[1:L+1]
print('conv done',time.time()-t0)
best=(-1,0)
for D in range(5000,N+1):
    den=H[D]-1
    if den<=0: continue
    err=CV[D]+math.log(D)*CA[D]
    ratio=err/den
    if D in (5000,5500,5616,6000,8000,10000,15000,30000,50000,100000,1000000):
        print('D',D,'ratio',ratio)
    if ratio>best[0]: best=(ratio,D)
print('N',N,'max ratio',best[0],'at D',best[1],'H',H[best[1]],'CV',CV[best[1]],'CA',CA[best[1]])
