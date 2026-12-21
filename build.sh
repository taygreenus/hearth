#!/bin/sh
# builds index.html from src/ (story text + listened-chapter cues)
cd "$(dirname "$0")" && python3 - <<'P'
import json
s=open('src/index.src.html').read()
st=json.dumps(json.load(open('src/story.json')),ensure_ascii=False).replace('</','<\\/')
cn=json.dumps(json.load(open('src/cine.json')),ensure_ascii=False).replace('</','<\\/')
out=s.replace('/*STORY*/null',st).replace('/*CINE*/null',cn)
open('index.html','w').write(out)
i=out.rfind('<script');j=out.find('>',i)+1;open('/tmp/x.js','w').write(out[j:out.rfind('</script>')])
P
node --check /tmp/x.js && echo BUILD_OK
