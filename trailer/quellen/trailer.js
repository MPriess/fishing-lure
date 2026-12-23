(()=>{
const W=+(new URLSearchParams(location.search).get('w')||1920),H=Math.round(W/1920*804),V3=THREE.Vector3,cl=(v,a=0,b=1)=>Math.max(a,Math.min(b,v)),ss=(a,b,v)=>{v=cl((v-a)/(b-a));return v*v*(3-2*v)},mix=(a,b,t)=>a+(b-a)*t;
let r,scene,cam,rtS,rtA,rtB,rtC,rtD,quad,qcam,qs,M={},dome,pts,key,rim,fill,hemi,glowL,env,U={uT:{value:0},uCau:{value:.5}},ov,ovT;
const NOISE=`
float h1(vec2 p){p=fract(p*vec2(123.34,456.21));p+=dot(p,p+45.32);return fract(p.x*p.y);}
float ns(vec2 p){vec2 i=floor(p),f=fract(p);f=f*f*(3.-2.*f);return mix(mix(h1(i),h1(i+vec2(1,0)),f.x),mix(h1(i+vec2(0,1)),h1(i+vec2(1,1)),f.x),f.y);}
float fbm(vec2 p){float a=.5,s=0.;for(int i=0;i<5;i++){s+=a*ns(p);p=mat2(1.6,1.2,-1.2,1.6)*p+3.1;a*=.5;}return s;}
float cau(vec2 p,float t){float s=0.;for(int i=0;i<2;i++){float k=float(i);vec2 q=p*(1.+k*.7)+vec2(t*.35,-t*.28)*(1.-2.*k);q+=vec2(ns(q*1.3+t*.4),ns(q*1.3+7.-t*.35))*1.3;s+=pow(1.-abs(2.*ns(q)-1.),7.);}return s*.7;}
`;
const VQ='varying vec2 vUv;void main(){vUv=uv;gl_Position=vec4(position.xy,0.,1.);}';
const fs=(f,u)=>new THREE.ShaderMaterial({vertexShader:VQ,fragmentShader:'varying vec2 vUv;\n'+NOISE+f,uniforms:u,depthTest:false,depthWrite:false});
const LAKE=`uniform float t,z;uniform vec2 asp;
float ridge(float x,float k){return fbm(vec2(x*k,k*3.))*1.;}
vec3 sky(vec2 p){float y=p.y;vec3 c=mix(vec3(.030,.052,.075),vec3(.004,.008,.018),clamp(y*2.2,0.,1.));
 vec2 m=p-vec2(.42,.27);float d=length(m);float cd=fbm(vec2(p.x*2.2+t*.012,p.y*6.));float cv=smoothstep(.32,.72,cd);
 vec2 sg=floor(p*420.);float st=step(.9984,h1(sg))*h1(sg+9.)*(.5+.5*sin(t*2.+h1(sg+3.)*40.));c+=st*.5*(1.-cv)*smoothstep(.05,.2,y);
 float dk=smoothstep(.050,.0475,d);c+=dk*vec3(.62,.66,.68)*(.35+.85*fbm(m*34.+4.))*(1.-.75*cv);
 c+=vec3(.30,.40,.48)*exp(-d*7.)*.42;c+=vec3(.16,.22,.28)*cv*exp(-d*3.2)*.55;
 float r1=.085+.13*ridge(p.x+3.,1.7)-.02,r2=.02+.10*ridge(p.x+9.,3.1);
 float tr=.012*ns(vec2(p.x*160.,1.))+.006*ns(vec2(p.x*420.,2.));
 c=mix(c,vec3(.016,.026,.036),smoothstep(.003,-.003,y-r1));
 float mist=exp(-max(y,0.)*22.)*(.5+.7*fbm(vec2(p.x*2.5-t*.03,y*7.)));
 c+=vec3(.050,.070,.084)*mist*.8;c=mix(c,vec3(.0045,.008,.011),smoothstep(.002,-.002,y-r2*.8-tr));c+=vec3(.045,.062,.074)*mist*mist*.9;return c;}
float box(vec2 p,vec2 b){p=abs(p)-b;return length(max(p,0.))+min(max(p.x,p.y),0.);}
float seg(vec2 p,vec2 a,vec2 b){vec2 q=p-a,e=b-a;return length(q-e*clamp(dot(q,e)/dot(e,e),0.,1.));}
// Boot mit Gestalt: .x Maske, .y Laterne
vec2 boat(vec2 p){p*=5.2;float hy=.045+.10*p.x*p.x;float hull=max(max(p.y-hy,-p.y-.055+.09*p.x*p.x*p.x*p.x),abs(p.x)-.62);
 vec2 q=p-vec2(-.12,.02);float bd=max(abs(q.x+.03*q.y)-mix(.115,.05,clamp(q.y/.30,0.,1.)),max(q.y-.31,-q.y));float hd=length((q-vec2(.004,.335))*vec2(1.,.82))-.052;float hood=max(abs(q.x-.004)-.055*(1.-smoothstep(.33,.42,q.y)),abs(q.y-.36)-.05);
 float arm=seg(q,vec2(.02,.21),vec2(.17,.15))-.022;float rod=seg(q,vec2(.12,.13),vec2(.70,.52))-.0045;
 float d=min(min(min(hull,bd),min(hd,hood)),min(arm,rod));float post=seg(p,vec2(-.52,.05),vec2(-.52,.24))-.006;d=min(d,post);
 return vec2(smoothstep(.004,-.004,d),length(p-vec2(-.49,.21)));}
vec3 scn(vec2 p,vec2 bp){vec3 c=sky(p);vec2 b=boat(p-bp);float fl=.88+.12*sin(t*9.)*sin(t*5.3+1.);c+=vec3(1.,.48,.14)*(.010/(b.y*b.y+.020))*.30*fl;c=mix(c,vec3(.003,.004,.005)+vec3(.35,.15,.04)*.10/(1.+18.*b.y*b.y)*fl,b.x);c+=vec3(3.2,1.7,.6)*smoothstep(.030,.012,b.y)*fl;return c;}
void main(){vec2 p=(vUv-.5)*asp;p=(p-vec2(-.16,-.02))/z+vec2(-.16,-.02);p.y+=.09;vec2 bp=vec2(-.20,-.043+.0022*sin(t*.9));
 vec3 c;if(p.y>0.)c=scn(p,bp);else{float d=.12/(-p.y+.006);vec2 w=vec2(p.x*d*5.,d*7.);
 float e=.06;float n0=fbm(w*1.4+vec2(t*.22,t*.5))+.5*ns(w*4.+vec2(-t*.7,t)),nx=fbm((w+vec2(e,0.))*1.4+vec2(t*.22,t*.5))+.5*ns((w+vec2(e,0.))*4.+vec2(-t*.7,t)),ny=fbm((w+vec2(0.,e))*1.4+vec2(t*.22,t*.5))+.5*ns((w+vec2(0.,e))*4.+vec2(-t*.7,t));
 vec2 n=vec2(nx-n0,ny-n0)/e;float amp=clamp(-p.y*1.8,0.,.3);vec2 b0=vec2(p.x,2.*bp.y-p.y);
 vec2 rp=vec2(p.x+n.x*amp*.10,-p.y+n.y*amp*.55);rp.y=abs(rp.y);c=sky(rp)*vec3(.55,.62,.68);
 vec2 bq=vec2(p.x+n.x*amp*.10,2.*(bp.y-.010)-p.y+n.y*amp*.16)-bp;vec2 b=boat(bq);if(p.y<bp.y)c=mix(c,vec3(.002,.004,.006),b.x*.85);
 float lx=p.x-(bp.x-.094)+n.x*amp*.18;c+=vec3(1.,.45,.12)*exp(-lx*lx*900.)*exp(-max(bp.y-p.y,0.)*7.)*step(p.y,bp.y+.01)*(.10+.5*pow(clamp(.5+n.y*.6,0.,1.),3.));
 vec2 bb=boat(p-bp);float fl=.88+.12*sin(t*9.)*sin(t*5.3+1.);c+=vec3(1.,.48,.14)*(.010/(bb.y*bb.y+.020))*.30*fl;c=mix(c,vec3(.003,.004,.005)+vec3(.35,.15,.04)*.10/(1.+18.*bb.y*bb.y)*fl,bb.x);
 float mist=exp(p.y*16.)*(.3+.9*fbm(vec2(p.x*3.-t*.035,p.y*9.+2.)));c+=vec3(.05,.07,.084)*mist*.75*(1.-.85*bb.x);}
 gl_FragColor=vec4(c*1.5,1.);}`;
const EYE=`uniform float t,open,pup,z;uniform vec2 asp,look;
vec2 vor(vec2 p){vec2 i=floor(p),f=fract(p);float a=9.,b=9.;for(int y=-1;y<=1;y++)for(int x=-1;x<=1;x++){vec2 g=vec2(x,y),o=vec2(h1(i+g),h1(i+g+17.));float d=length(g+o*.8+.1-f);if(d<a){b=a;a=d;}else if(d<b)b=d;}return vec2(a,b);}
float skin(vec2 p){float r=length(p);vec2 q=p*(7.5-1.8*smoothstep(.3,1.2,r));vec2 v=vor(q);return smoothstep(.0,.35,v.y-v.x)*.9*(1.-.35*v.x)+.22*fbm(p*26.);}
void main(){vec2 p=(vUv-.5)*asp/z;float th=fbm(p*3.)*.018;
 float lx=p.x/.74;float up=open*(.40*(1.-pow(abs(lx),2.1))+.02)-.0,lo=-open*(.30*(1.-pow(abs(lx),1.8))+.02);float e=max(p.y-up,lo-p.y)+th;if(abs(lx)>1.)e=max(e,abs(p.x)-.74);
 // Haut
 float E=.004;float s0=skin(p),sx=skin(p+vec2(E,0.)),sy=skin(p+vec2(0.,E));float fold=smoothstep(.16,0.,e);float fr=sin(e*85.+fbm(p*6.)*4.)*.5+.5;
 vec3 n=normalize(vec3(-(sx-s0)/E*.10,-(sy-s0)/E*.10+fold*sign(p.y)*.55,1.));vec3 L=normalize(vec3(-.35,.85,.42));float df=max(dot(n,L),0.),sp=pow(max(dot(reflect(-L,n),vec3(0,0,1)),0.),26.);
 vec3 sk=mix(vec3(.012,.020,.021),vec3(.055,.075,.066),s0)*(.10+1.5*df)+vec3(.35,.5,.55)*sp*.30;sk*=mix(1.,.45+.55*fr,fold);sk*=1.-.75*smoothstep(.05,0.,e);sk*=exp(-dot(p,p)*1.1);
 // Auge
 vec2 g=p-look;float R=length(g/vec2(1.,1.));float a=atan(g.y,g.x);float ir=.335;float rr=R/ir;
 float fib=fbm(vec2(a*9.+fbm(vec2(a*3.,rr*3.))*2.,rr*2.4))*.6+.5*pow(ns(vec2(a*34.,rr*5.)),2.);float fb2=fbm(vec2(-a*9.+30.,rr*2.4));fib=mix(fib,fb2*.6+.25,smoothstep(2.8,3.14,abs(a)));
 vec3 ic=mix(vec3(1.25,.52,.05),vec3(.55,.30,.02),smoothstep(.25,.75,rr));ic=mix(ic,vec3(.10,.17,.06),smoothstep(.62,1.,rr));ic*=.05+1.25*fib*fib*fib*1.9;ic*=1.-.93*smoothstep(.82,1.02,rr);
 float pw=mix(.012,.17,pup),ph=.265;float pd=abs(g.x)/pw+pow(abs(g.y)/ph,2.2);float pl=smoothstep(.90,1.10,pd+.10*fib);ic+=vec3(1.6,.55,.04)*exp(-max(pd-1.,0.)*1.9)*.16;ic*=pl;
 float vn=pow(1.-abs(2.*fbm(p*vec2(5.,9.)+2.*fbm(p*4.))-1.),12.);vec3 wh=mix(vec3(.030,.026,.017),vec3(.055,.008,.004),vn*.8);wh*=1.-smoothstep(.36,.66,abs(p.x));
 vec3 ey=mix(ic,wh,smoothstep(.97,1.03,rr));ey*=.25+.95*smoothstep(.30,-.22,p.y);ey*=smoothstep(0.,.13,-e)*.92+.08*step(e,0.);
 vec2 hg=(g-vec2(-.115,.135));hg=mat2(.95,.3,-.3,.95)*hg;float hl=smoothstep(1.,.55,length(hg/vec2(.060,.026)));ey+=vec3(.75,.92,1.)*hl*.55*(.6+.4*ns(g*60.));ey+=vec3(.35,.5,.6)*smoothstep(1.,.2,length((g-vec2(.13,-.15))/vec2(.09,.02)))*.16;
 float wet=exp(-pow((e+.012)*90.,2.))*step(p.y,0.);ey+=vec3(.4,.5,.5)*wet*.10*ns(p*30.);
 vec3 c=mix(ey,sk,smoothstep(-.004,.004,e));if(open<.015)c=sk;gl_FragColor=vec4(c*1.35,1.);}`;
const FINAL=`uniform sampler2D a,b1,b2,ov;uniform float t,exp0,rays,vig,sat,ca,black,grain,ovA,flash;uniform vec2 rp,asp;uniform vec3 rc,flc;
vec3 aces(vec3 x){return clamp((x*(2.51*x+.03))/(x*(2.43*x+.59)+.14),0.,1.);}
void main(){vec2 u=vUv,d=(u-.5);vec3 c;c.r=texture2D(a,u+d*ca).r;c.g=texture2D(a,u).g;c.b=texture2D(a,u-d*ca).b;
 c+=texture2D(b1,u).rgb*.10+texture2D(b2,u).rgb*.16;
 if(rays>0.){vec2 q=(u-rp)*asp;float an=atan(q.x,-q.y);float ry=pow(fbm(vec2(an*5.+t*.10,t*.06)),2.)*1.3*smoothstep(.1,.95,ns(vec2(an*11.-t*.16,t*.09+4.)))+.25*fbm(vec2(an*3.,t*.05));c+=rc*ry*rays*.42*exp(-length(q)*1.25);}
 c*=exp0;c*=mix(1.,smoothstep(1.05,.25,length(d*vec2(1.25,1.))),vig);c=c*(1.+flash*3.5*(.4+flc))+flc*flash*.05;c=aces(c);
 float l=dot(c,vec3(.2126,.7152,.0722));c=mix(vec3(l),c,sat);c=mix(c,c*vec3(.90,1.0,1.06),(1.-l)*.5);
 c=pow(max(c,0.),vec3(1./2.2));c*=1.-black;vec4 o=texture2D(ov,u);c=mix(c,o.rgb/max(o.a,.001),o.a*ovA);
 float g=h1(u*vec2(1913.,797.)+fract(t*7.13)*91.)-.5;c+=g*grain*(1.-.5*l);gl_FragColor=vec4(c,1.);}`;
function init(){r=new THREE.WebGLRenderer({antialias:false,alpha:false,preserveDrawingBuffer:true});r.setPixelRatio(1);r.setSize(W,H);r.autoClear=false;for(const c of document.body.children)c.style.display='none';document.body.appendChild(r.domElement);r.domElement.id='OUT';document.body.style.cssText='margin:0;background:#000';r.domElement.style.cssText='display:block;position:fixed;left:0;top:0;width:'+W+'px;height:'+H+'px';
 r.outputEncoding=THREE.LinearEncoding;r.toneMapping=THREE.NoToneMapping;
 const rt=(w,h,d)=>new THREE.WebGLRenderTarget(w,h,{type:THREE.HalfFloatType,format:THREE.RGBAFormat,minFilter:THREE.LinearFilter,magFilter:THREE.LinearFilter,depthBuffer:!!d,stencilBuffer:false});
 rtS=rt(W,H,1);rtA=rt(W,H);rtB=rt(W>>2,H>>2);rtC=rt(W>>2,H>>2);rtD=[rt(W>>3,H>>3),rt(W>>3,H>>3)];
 qs=new THREE.Scene();qcam=new THREE.OrthographicCamera(-1,1,1,-1,0,1);quad=new THREE.Mesh(new THREE.PlaneGeometry(2,2));quad.frustumCulled=false;qs.add(quad);const v=x=>({value:x}),asp=new THREE.Vector2(W/H,1);
 M.lake=fs(LAKE,{t:v(0),z:v(1),asp:v(asp)});M.eye=fs(EYE,{t:v(0),open:v(1),pup:v(.5),z:v(1),asp:v(asp),look:v(new THREE.Vector2())});
 M.add=fs('uniform sampler2D a;uniform float k;void main(){gl_FragColor=vec4(min(texture2D(a,vUv).rgb,vec3(3.5))*k,1.);}',{a:v(null),k:v(1)});M.add.blending=THREE.CustomBlending;M.add.blendSrc=THREE.OneFactor;M.add.blendDst=THREE.OneFactor;M.add.transparent=true;
 M.bright=fs('uniform sampler2D a;uniform vec2 px;void main(){vec3 c=vec3(0.);for(int y=0;y<2;y++)for(int x=0;x<2;x++)c+=min(texture2D(a,vUv+(vec2(x,y)-.5)*px*2.).rgb,vec3(6.));c*=.25;float l=max(c.r,max(c.g,c.b));gl_FragColor=vec4(c*smoothstep(.25,1.1,l),1.);}',{a:v(null),px:v(new THREE.Vector2(1/W,1/H))});
 M.blur=fs('uniform sampler2D a;uniform vec2 d;void main(){vec3 c=vec3(0.);float w=0.;for(int i=-9;i<=9;i++){float k=exp(-float(i*i)/32.);c+=texture2D(a,vUv+d*float(i)).rgb*k;w+=k;}gl_FragColor=vec4(c/w,1.);}',{a:v(null),d:v(new THREE.Vector2())});
 ov=document.createElement('canvas');ov.width=1920;ov.height=804;ovT=new THREE.CanvasTexture(ov);ovT.minFilter=THREE.LinearFilter;ovT.generateMipmaps=false;ovT.premultiplyAlpha=true;
 M.fin=fs(FINAL,{a:v(null),b1:v(null),b2:v(null),ov:v(ovT),t:v(0),exp0:v(1),rays:v(0),vig:v(1),sat:v(1.05),ca:v(.0025),black:v(0),grain:v(.034),ovA:v(1),flash:v(0),flc:v(new THREE.Color(1,1,1)),rp:v(new THREE.Vector2(.5,1.3)),asp:v(asp),rc:v(new THREE.Color(.10,.22,.24))});
 scene=new THREE.Scene();scene.fog=new THREE.FogExp2(0x02080a,.0016);cam=new THREE.PerspectiveCamera(30,W/H,2,20000);
 {const es=new THREE.Scene(),b=(w,h,x,y,z,c)=>{const m=new THREE.Mesh(new THREE.PlaneGeometry(w,h),new THREE.MeshBasicMaterial({color:new THREE.Color(...c),side:2}));m.position.set(x,y,z);m.lookAt(0,0,0);es.add(m)};es.add(new THREE.Mesh(new THREE.BoxGeometry(30,30,30),new THREE.MeshBasicMaterial({color:new THREE.Color(.012,.028,.034),side:THREE.BackSide})));b(9,5,0,10,0,[3.2,4,4.2]);b(2,9,-9,3,-8,[1,1.7,1.9]);b(2,9,10,2,6,[.7,1.1,1.2]);const p=new THREE.PMREMGenerator(r);scene.environment=p.fromScene(es,.03).texture}
 dome=new THREE.Mesh(new THREE.SphereGeometry(1,32,24),new THREE.ShaderMaterial({side:THREE.BackSide,depthWrite:false,uniforms:{top:v(new THREE.Color()),bot:v(new THREE.Color()),hz:v(new THREE.Color()),t:U.uT,sf:v(0)},vertexShader:'varying vec3 d;void main(){d=position;gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.);}',fragmentShader:NOISE+'varying vec3 d;uniform vec3 top,bot,hz;uniform float t,sf;void main(){vec3 n=normalize(d);vec3 c=n.y>0.?mix(hz,top,pow(n.y,.8)):mix(hz,bot,pow(-n.y,.55));if(sf>0.&&n.y>.12){vec2 q=n.xz/n.y;float f=cau(q*2.2,t*1.1);c+=top*f*sf*smoothstep(.12,.6,n.y);c+=vec3(.7,.95,1.)*sf*.7*exp(-dot(q,q)*3.5)*(.5+f);}gl_FragColor=vec4(c,1.);}'}));dome.frustumCulled=false;dome.renderOrder=-10;scene.add(dome);
 hemi=new THREE.HemisphereLight(0x9fd0d8,0x04080a,.35);key=new THREE.DirectionalLight(0xcfeef5,1.6);rim=new THREE.DirectionalLight(0x5fd0e0,1.2);fill=new THREE.DirectionalLight(0x3a6a78,.25);glowL=new THREE.PointLight(0xffffff,0,600,1.6);for(const l of[key,rim,fill]){scene.add(l);scene.add(l.target)}scene.add(hemi,glowL);
 {const n=2600,a=new Float32Array(n*3),s=new Float32Array(n*2);let q=1;const R=()=>(q=(q*16807)%2147483647)/2147483647;for(let i=0;i<n;i++){a[i*3]=R();a[i*3+1]=R();a[i*3+2]=R();s[i*2]=R();s[i*2+1]=R()}const g=new THREE.BufferGeometry();g.setAttribute('position',new THREE.BufferAttribute(a,3));g.setAttribute('s',new THREE.BufferAttribute(s,2));
 pts=new THREE.Points(g,new THREE.ShaderMaterial({transparent:true,depthWrite:false,blending:THREE.AdditiveBlending,uniforms:{t:U.uT,c0:v(new V3()),box:v(500),dr:v(new V3()),foc:v(400),ap:v(1),hh:v(H),col:v(new THREE.Color(.5,.8,.85)),I:v(1),fd:v(.0016),sz:v(1),bub:v(0),ld:v(new THREE.Vector2())},vertexShader:'uniform vec2 ld;attribute vec2 s;uniform vec3 c0,dr;uniform float t,box,foc,ap,hh,fd,sz,bub,I;varying float A;varying float B;void main(){vec3 p=position*box+dr*(.6+.8*s.x)+vec3(sin(t*.7+s.y*40.),sin(t*.5+s.x*50.),cos(t*.6+s.y*30.))*box*.006;p=mod(p-c0+box*.5,box)-box*.5+c0;vec4 m=modelViewMatrix*vec4(p,1.);float z=-m.z;gl_Position=projectionMatrix*m;gl_Position.xy+=vec2(projectionMatrix[0][0],projectionMatrix[1][1])*ld*(1.-z/foc);float pr=projectionMatrix[1][1]*hh*.5/max(z,1.);float r=(.10+.55*s.x*s.x*s.x)*sz*pr*(box/500.);float coc=ap*abs(z-foc)/foc*hh*.0135;float R=max(r+coc,.8);R=min(R,hh*.06);A=I*min(1.,(r*r+.25)/(R*R)+.012*step(2.,coc))*exp(-pow(z*fd,2.))*smoothstep(4.,40.,z)*(.35+.65*s.y);B=bub;gl_PointSize=R*2.;}',fragmentShader:'uniform vec3 col;varying float A;varying float B;void main(){float d=length(gl_PointCoord-.5)*2.;if(d>1.)discard;float a=mix(smoothstep(1.,.3,d),smoothstep(1.,.85,d)*(.15+.85*smoothstep(.5,1.,d))+smoothstep(.3,0.,length(gl_PointCoord-vec2(.35,.32))),B);gl_FragColor=vec4(col*A*a,1.);}'}));pts.frustumCulled=false;scene.add(pts)}
}
const L={};
function lure(name,o={},k){const id=name+JSON.stringify(o);if(L[id])return L[id];const R=X.load(name,Object.assign({speed:.5},o),k);R.g=new THREE.Group();R.g.add(R.root);R.root.position.set(0,0,0);const gl=R.D.look==='alien'?R.D.gillColor:R.D.look==='skull'?R.D.eyeColor:null;R.glow=new THREE.Color(gl||'#cfeef5').convertSRGBToLinear();R.uG={value:gl?1:0};R.eyes=[];const seen=new Set();
 R.root.traverse(m=>{if(!m.isMesh)return;m.frustumCulled=false;for(const a of[].concat(m.material)){if(seen.has(a))continue;seen.add(a);if(a.isMeshStandardMaterial&&!a.userData.tr){a.userData.tr=1;const body=!!a.normalMap&&m.userData.part==='seg';a.envMapIntensity=body?.9:Math.max(.5,a.envMapIntensity);if(body){a.clearcoat=.7;a.clearcoatRoughness=.22;a.roughness=Math.min(a.roughness,.62)}
   const pc=a.onBeforeCompile,ck=body?a.customProgramCacheKey():'';a.customProgramCacheKey=()=>ck+'TR'+(body?1:0);a.onBeforeCompile=(sh,rr)=>{pc.call(a,sh,rr);sh.uniforms.uT=U.uT;sh.uniforms.uCau=U.uCau;sh.uniforms.gC={value:R.glow};sh.uniforms.gI=R.uG;
    sh.vertexShader='varying vec3 vWP;varying vec3 vWN;\n'+sh.vertexShader.replace('#include <project_vertex>','#include <project_vertex>\nvWP=(modelMatrix*vec4(transformed,1.)).xyz;vWN=normalize(mat3(modelMatrix)*objectNormal);');
    sh.fragmentShader='varying vec3 vWP;varying vec3 vWN;uniform float uT,uCau,gI;uniform vec3 gC;\n'+NOISE+sh.fragmentShader.replace('gl_FragColor = vec4( outgoingLight, diffuseColor.a );','{float cc=cau(vWP.xz*.022+vWP.y*.006,uT);outgoingLight+=diffuseColor.rgb*vec3(.8,1.,1.05)*cc*uCau*smoothstep(-.2,.8,vWN.y);'+(body?'float gm=dot(normalize(diffuseColor.rgb+1e-4),normalize(gC+1e-4));float lu=max(diffuseColor.r,max(diffuseColor.g,diffuseColor.b));outgoingLight+=gC*smoothstep(.975,.997,gm)*smoothstep(.45,.8,(lu-min(diffuseColor.r,min(diffuseColor.g,diffuseColor.b)))/max(lu,1e-3))*smoothstep(.12,.5,lu)*gI*1.8;':'')+'}\ngl_FragColor = vec4( outgoingLight, diffuseColor.a );')}}a.needsUpdate=true}});
 R.root.traverse(e=>{if(e.userData.part==='eye'){const m=e.children[0].material;m.emissive=new THREE.Color(1,1,1);m.emissiveMap=m.map;m.emissiveIntensity=0;R.eyeM=m;R.eyes.push(e)}});
 scene.add(R.g);R.g.visible=false;L[id]=R;return R}
function pose(R,dt,amp=1){X.step(R,dt);const l=R.D.len,ang=(a,b)=>Math.atan2(amp*(X.lat(R,a)-X.lat(R,b)),a-b);let pv=0;R.piv.forEach((p,i)=>{const nx=i+1<R.piv.length?R.piv[i+1].jx:0,th=ang(p.jx||l,nx);p.pv.rotation.order='YXZ';if(i>0)p.pv.rotation.y=-(th-pv);else{p.pv.rotation.set(-(R.S.roll||0)*amp,-th,0);p.pv.position.set(l*(1-Math.cos(th))-l/2,0,amp*X.lat(R,l)-l*Math.sin(th))}pv=th;p.cy=-th});
 for(const h of R.hooks){const c=h.sg.cy||0,w=h.pa==null||!dt?0:(c-h.pa)/dt;h.pa=c;const tg=cl(w*.09,-.4,.4);if(dt)h.a+=(tg-h.a)*Math.min(1,dt/.18);h.o.rotation.set(h.a,0,-.18)}}
window.TR={init,lure,pose,W,H,cl,ss,mix,V3,U,get(){return{r,scene,cam,M,dome,pts,key,rim,fill,hemi,glowL,ov}},
 hideAll(){for(const k in L)L[k].g.visible=false},
 water(c){const u=dome.material.uniforms;u.top.value.setRGB(...c.top.map(v=>v*.62));c.hz=c.hz.map(v=>v*.46);u.hz.value.setRGB(...c.hz);u.bot.value.setRGB(...c.bot);u.sf.value=c.sf||0;scene.fog.color.setRGB(...c.hz);scene.fog.density=c.fog;pts.material.uniforms.fd.value=c.fog*.8},
 begin(){r.setRenderTarget(rtA);r.setClearColor(0,1);r.clear()},
 sub3(k){dome.position.copy(cam.position);dome.scale.setScalar(9000);pts.material.uniforms.c0.value.copy(cam.position);r.setRenderTarget(rtS);r.clear();r.render(scene,cam);TR.acc(k)},
 subQ(m,k){quad.material=m;r.setRenderTarget(rtS);r.render(qs,qcam);TR.acc(k)},
 acc(k){M.add.uniforms.a.value=rtS.texture;M.add.uniforms.k.value=k;quad.material=M.add;r.setRenderTarget(rtA);r.render(qs,qcam)},
 end(f){const pass=(m,t)=>{quad.material=m;r.setRenderTarget(t);r.render(qs,qcam)};M.bright.uniforms.a.value=rtA.texture;pass(M.bright,rtB);const bl=(s,d,x,y)=>{M.blur.uniforms.a.value=s.texture;M.blur.uniforms.d.value.set(x,y);pass(M.blur,d)};const px=4/W,py=4/H;bl(rtB,rtC,px,0);bl(rtC,rtB,0,py);bl(rtB,rtD[0],px*3.2,0);bl(rtD[0],rtD[1],0,py*3.2);
  const u=M.fin.uniforms;u.a.value=rtA.texture;u.b1.value=rtB.texture;u.b2.value=rtD[1].texture;for(const k in f)if(u[k])u[k].value=f[k];ovT.needsUpdate=true;pass(M.fin,null)}};
})();
