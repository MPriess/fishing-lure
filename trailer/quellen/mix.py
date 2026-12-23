import numpy as np,subprocess
from scipy.signal import fftconvolve,butter,sosfilt
from an import load
sr=44100;T=86.0;N=int(T*sr);rng=np.random.default_rng(3)
def st(f): return load(f,sr,2).reshape(-1,2).astype(np.float64)
def filt(x,f,k): return sosfilt(butter(2,f,k,fs=sr,output='sos'),x,axis=0)
def speed(x,s): i=np.arange(0,len(x)-1,s);return np.stack([np.interp(i,np.arange(len(x)),x[:,c]) for c in(0,1)],1)
def fade(x,a=.01,b=.05):
    x=x.copy();a=int(a*sr);b=int(b*sr);x[:a]*=np.linspace(0,1,a)[:,None];x[-b:]*=np.linspace(1,0,b)[:,None];return x
def ir(d,lp):
    n=int(d*2.2*sr);x=rng.normal(size=(n,2))*np.exp(-6.9*np.arange(n)/sr/d)[:,None];x=filt(x,lp,'low');return x/np.sqrt((x**2).sum(0))
def rev(x,d=3,lp=3500): i=ir(d,lp);return np.stack([fftconvolve(x[:,c],i[:,c]) for c in(0,1)],1)
def bus(): return np.zeros((N+sr*12,2))
def put(b,x,t,g=1):
    i=int(t*sr);x=x[:len(b)-i];b[i:i+len(x)]+=x*g
def db(v): return 10**(v/20)
mus,fx,vo=bus(),bus(),bus()
m=st('music.mp3');cut=lambda a,b:m[int(a*sr):int(b*sr)]
# Musik: Offset 4 s, vor dem Einschlag Stille; nach Schlag 20 Schnitt mit Hallfahne, Rest auf 76.6 s
a=fade(cut(0,48.1),.5,.7);put(mus,a,4,db(-1))
b=fade(cut(48.95,62.57),.004,.02);put(mus,b,52.95,1);tail=rev(cut(60.6,62.57),4.5,2500);put(mus,tail[int(1.97*sr):],66.57,.55)
c=fade(cut(66.60,75.9),.004,.5);put(mus,c,76.58,1);put(mus,rev(cut(68.2,69.2),5,2500),78.3,.30)
# Sprecher: etwas tiefer/langsamer
V=[3.0,9.7,15.3,19.2,27.8,36.7,41.0,47.85,49.75,67.7,71.9,80.6]
for i,t in enumerate(V):
    x=speed(st(f'l{i:02d}.mp3'),.92);r=np.sqrt((x**2).mean(1));x*=db(-17)/np.sqrt((x[r>db(-35)]**2).mean());x=filt(x,70,'high')
    x=x+.35*filt(x,220,'low');put(vo,fade(x),t,1);put(vo,rev(x,2.6,3800),t+.02,.20);print(i,t,round(t+len(x)/sr,2))
S={k:st(f's_{k}.mp3') for k in'wind under splash creature eye clack ignite riser whoosh heart reel roar'.split()}
put(fx,fade(S['wind'],1.5,.4)[:int(8.9*sr)],0,db(16))
u=filt(S['under'],900,'low')
for t0,t1,g in((8.8,31.4,-15),(44,53,-19),(66.6,76.6,-12),(78.3,86,-20)):
    n=int((t1-t0)*sr);x=np.concatenate([u[sr*2:sr*12]]*4)[:n];put(fx,fade(x,.8,.8),t0,db(g))
put(fx,S['splash'],8.62,db(-1))
put(fx,rev(speed(S['creature'],.7),4,1500),17.9,db(-7))
put(fx,S['eye'],31.35,db(-3));put(fx,rev(speed(S['creature'],.62),4,1200),32.2,db(-6))
for t in(23.5,):put(fx,S['clack'],t,db(-13))
for t,g in((36.94,-14),(38.27,-13),(40.97,-5),(42.32,-4),(43.66,-3)):put(fx,rev(S['clack'],2.5,6000),t,db(g-4));put(fx,S['clack'],t,db(g))
put(fx,S['ignite'],47.45,db(-6))
r=S['riser'];pk=np.argmax(np.convolve((r**2).sum(1),np.ones(4000),'same'))/sr;put(fx,fade(r[:int((pk+.05)*sr)],.01,.05),52.72-pk,db(-9))
bt=lambda k:55.10+(k-3)*.6737
for k,g in((3,-7),(5,-7),(7,-7),(9,-7),(11,-7),(13,-9),(14,-9),(15,-9),(16,-9),(17,-5)):put(fx,S['whoosh'],bt(k)-.28,db(g))
def boom(f0=58,f1=26,d=3.2):
    t=np.arange(int(d*sr))/sr;p=2*np.pi*np.cumsum(f1+(f0-f1)*np.exp(-t*7))/sr;x=np.sin(p)*np.exp(-t*1.7);x=np.tanh(x*1.8);return fade(np.stack([x,x],1),.002,.3)
B=boom()
for t,g in((31.53,-7),(53.08,-6),(66.57,-7),(78.29,-5)):put(fx,B,t,db(g))
put(fx,fade(S['heart']),67.2,db(-4));put(fx,fade(S['heart'])[:int(2.6*sr)],72.4,db(-3))
put(fx,rev(speed(S['creature'],.55),5,1100),69.2,db(-11))
put(fx,S['reel'],74.95,db(-7));put(fx,S['roar'][:int(2.2*sr)],76.55,db(-9))
# Ducking unter der Stimme
e=np.sqrt(np.convolve((vo**2).mean(1),np.ones(sr//5)/(sr//5),'same'));k=np.clip(e/db(-26),0,1);h=int(.12*sr);k=np.convolve(k,np.ones(h)/h,'same')
mus*=(1-.62*k)[:,None];fx*=(1-.58*k)[:,None]
x=(mus*db(-2)+fx*.8+vo*1.25)[:N];x[-int(1.2*sr):]*=np.linspace(1,0,int(1.2*sr))[:,None]
x.astype(np.float32).tofile('mix.f32')
subprocess.run('ffmpeg -y -v error -f f32le -ar 44100 -ac 2 -i mix.f32 -af "volume=0dB,alimiter=limit=0.89:attack=3:release=120:level=disabled,aresample=48000" -c:a pcm_s24le mix.wav && ffmpeg -hide_banner -i mix.wav -af ebur128=peak=true -f null - 2>&1 | tail -14',shell=True)
R=lambda b,t0,t1:20*np.log10(np.sqrt((b[int(t0*sr):int(t1*sr)]**2).mean())+1e-9)
for i,t in enumerate(V): print(i,'vo-bett dB',round(R(vo*1.25,t,t+2)-R(mus*db(-2)+fx*.8,t,t+2),1))
