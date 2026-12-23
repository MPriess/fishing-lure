import subprocess,sys,numpy as np
from scipy.signal import correlate
def load(f,sr=44100,ch=1): 
    return np.frombuffer(subprocess.run(['ffmpeg','-v','error','-i',f,'-ac',str(ch),'-ar',str(sr),'-f','f32le','-'],capture_output=True).stdout,np.float32)
if __name__=='__main__':
  for f in sys.argv[1:]:
    x=load(f,16000);F=[]
    for i in range(0,len(x)-1024,512):
        w=x[i:i+1024]
        if np.sqrt((w**2).mean())<.03: continue
        c=correlate(w,w)[1023:];k=np.argmax(c[45:260])+45
        if c[k]>.5*c[0]: F.append(16000/k)
    S=np.abs(np.fft.rfft(x));fr=np.fft.rfftfreq(len(x),1/16000)
    print(f,round(len(x)/16000,2),'F0',np.percentile(F,[10,50,90]).round(),'centroid',round((S*fr).sum()/S.sum()))
