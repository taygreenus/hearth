#!/bin/sh
# builds index.html from src/ (story text + listened-chapter cues)
cd "$(dirname "$0")" && python3 - <<'P'
import json,re,os,hashlib
s=open('src/index.src.html').read()
st=json.dumps(json.load(open('src/story.json')),ensure_ascii=False).replace('</','<\\/')
cn=json.dumps(json.load(open('src/cine.json')),ensure_ascii=False).replace('</','<\\/')
cd_=json.dumps(json.load(open('src/cards.json')),ensure_ascii=False).replace('</','<\\/')
out=s.replace('/*STORY*/null',st).replace('/*CINE*/null',cn).replace('/*CARDS*/null',cd_)
# stamp each picture/loop with its content hash so a new page never shows an old cached file
def stamp(m):
  f=m.group(1);return '"%s?v=%s"'%(f,hashlib.md5(open(f,'rb').read()).hexdigest()[:6]) if os.path.exists(f) else m.group(0)
out=re.sub(r'"((?:loops|art)/[\w-]+\.(?:mp4|webp|png))"',stamp,out)
open('index.html','w').write(out)
i=out.rfind('<script');j=out.find('>',i)+1;open('/tmp/x.js','w').write(out[j:out.rfind('</script>')])
P
node --check /tmp/x.js && echo BUILD_OK
