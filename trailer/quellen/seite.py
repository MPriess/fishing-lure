# Baut page.html aus der Studio-Seite: gibt Modelle und Simulation an trailer.js frei. Aufruf: python3 seite.py ../../index.html
import sys
s=open(sys.argv[1]).read();i=s.rindex('requestAnimationFrame(frame);')
X=r'''window.X={load(name,o,k){const p=PRE.find(q=>q.name===name);D=Object.assign(JSON.parse(JSON.stringify(PRE[0])),toPrint(hardify(Object.assign({},p))),o||{});BK=bake(D,k||2.2);BK.fast=false;init3D();T3.root=null;T3.key="";build3D();const R={D:JSON.parse(JSON.stringify(D)),root:T3.root,piv:T3.piv,hooks:T3.hooks};T3.sc.remove(T3.root);if(T3.shadow.parent)T3.shadow.parent.remove(T3.shadow);T3.root=null;
 const S=simMake(D,geom(D)),U=D.speed;S.U=U;S.u[3]=U;for(let i=0;i<1800;i++)simStep(S,1/600,U);R.S=S;R.t=0;return R},step(R,dt){D=R.D;R.acc=(R.acc||0)+dt;while(R.acc>0){simStep(R.S,1/600,R.D.speed);R.acc-=1/600}},lat:(R,x)=>simLat(R.S,Math.max(0,(R.D.len-x)/1000))*1000,names:PRE.map(p=>p.name)};
'''
s=s[:i]+X+s[i+len('requestAnimationFrame(frame);'):]
open('page.html','w').write(s.replace('</body>','<script src="trailer.js"></script></body>'))
