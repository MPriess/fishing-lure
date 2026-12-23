import json,urllib.request,sys,ssl
def post(path,body,out):
    r=urllib.request.Request('https://api.elevenlabs.io/v1/'+path,json.dumps(body).encode(),{'content-type':'application/json'})
    try: d=urllib.request.urlopen(r,timeout=300).read()
    except urllib.error.HTTPError as e: print(out,e.code,e.read()[:600]);return
    open(out,'wb').write(d);print(out,len(d))
