import {createRequire} from 'module';import fs from 'fs';import http from 'http';import path from 'path';
const {chromium}=createRequire('/')('playwright');
// node cap.mjs out w N port t1,t2,...  |  out w N port a-b (Frames) 
const [,,out,w,N,port,spec]=process.argv;const dir=path.resolve('.');fs.mkdirSync(out,{recursive:true});
const srv=http.createServer((q,s)=>{const f=path.join(dir,path.basename(q.url.split('?')[0]));if(!fs.existsSync(f)){s.writeHead(404);return s.end()}s.writeHead(200,{'content-type':f.endsWith('html')?'text/html':f.endsWith('js')?'text/javascript':'application/octet-stream'});s.end(fs.readFileSync(f))}).listen(+port);
const H=Math.round(+w/1920*804);
const b=await chromium.launch({args:['--use-gl=angle','--use-angle=swiftshader','--enable-unsafe-swiftshader','--ignore-gpu-blocklist']});const p=await b.newPage({viewport:{width:+w,height:H}});
p.on('pageerror',e=>console.log('ERR',e.message));p.on('console',m=>{const t=m.text();if(/rror/.test(t)&&!/404/.test(t))console.log(t.slice(0,900))});
await p.addInitScript(()=>{window.requestAnimationFrame=()=>0});
await p.goto(`http://localhost:${port}/page.html?w=${w}`);await p.addScriptTag({url:'shots.js'});await p.evaluate(()=>TS.setup());
const L=/^\d+-\d+$/.test(spec)?(([a,b])=>Array.from({length:b-a},(_,i)=>(a+i)/24))(spec.split('-').map(Number)):spec.split(',').map(Number);
for(const t of L){const t0=Date.now();const d=await p.evaluate(([t,N])=>{TS.render(t,N);return document.getElementById('OUT').toDataURL('image/jpeg',.95)},[t,+N||0]);
 fs.writeFileSync(`${out}/${/-/.test(spec)?String(Math.round(t*24)).padStart(5,'0'):'t'+t.toFixed(2)}.jpg`,Buffer.from(d.split(',')[1],'base64'));if(!/-/.test(spec))console.log(t,Date.now()-t0,'ms')}
await b.close();srv.close();
