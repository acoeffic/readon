import numpy as np, wave
SR=44100; D=15.0; N=int(SR*D)
t_all=np.arange(N)/SR
def put(buf,sig,at,gain=1.0):
    i=int(at*SR); sig=sig[:max(0,N-i)]; buf[i:i+len(sig)]+=sig*gain
def hit(n=int(SR*1.2)):
    t=np.arange(n)/SR; f=60*np.exp(-t*3)+35
    return np.sin(2*np.pi*np.cumsum(f)/SR)*np.exp(-t*2.2)+np.random.randn(n)*np.exp(-t*9)*0.35
def pop(n=int(SR*0.25),f=620):
    t=np.arange(n)/SR; ff=f*(1+1.5*np.exp(-t*30)); return np.sin(2*np.pi*np.cumsum(ff)/SR)*np.exp(-t*14)
def chime(f=880,n=int(SR*0.9)):
    t=np.arange(n)/SR; return (np.sin(2*np.pi*f*t)+0.5*np.sin(2*np.pi*f*2.76*t))*np.exp(-t*5)
def pad(freqs,dur,vol=0.12):
    n=int(SR*dur); t=np.arange(n)/SR
    s=sum(np.sin(2*np.pi*f*t+i)+0.5*np.sin(2*np.pi*f*2.01*t) for i,f in enumerate(freqs))/len(freqs)
    e=np.minimum(t/1.0,1)*np.minimum((dur-t)/1.0,1); return s*e*vol
np.random.seed(5)
e=np.zeros(N)
put(e,pad([130.8,164.8,196],15,0.14),0,1)
put(e,hit(),0,0.9); put(e,chime(1046,int(SR*1.0))*0.45,0.12)
put(e,pop(),26/30,0.6); put(e,chime(784,int(SR*0.8))*0.4,26/30+0.03)       # « pour toi ET ton ami »
for k,f in enumerate([659,784,988]):                                          # 3 étapes : tintements montants
    at=(90+k*32)/30
    put(e,pop(f=500+k*120),at,0.7); put(e,chime(f,int(SR*0.9))*0.45,at+0.02)
for k,f in enumerate([784,1175]):                                             # paliers 3 puis 5 amis
    at=(200+18+k*34)/30
    put(e,pop(f=560+k*160),at,0.75); put(e,chime(f,int(SR*1.0))*0.5,at+0.02)
put(e,pop(),(320+20)/30,0.6); put(e,chime(880,int(SR*0.9))*0.4,(320+20)/30+0.05)
e*=np.minimum((D-t_all)/0.8,1)
e=e/np.max(np.abs(e))*0.85
st=np.stack([e,e],1); pcm=(st*32767).astype('<i2')
w=wave.open('parrainage.wav','wb'); w.setnchannels(2); w.setsampwidth(2); w.setframerate(SR); w.writeframes(pcm.tobytes()); w.close()
print('wav ok')
