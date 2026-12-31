#!/bin/sh
# 공개 사이트 배포: 스크립트 주소에 버전 붙이기 → 커밋 → 올리기
cd "$(dirname "$0")" && python3 - <<'PY'
import hashlib,re
s=open('index.html').read()
for f in ('supabase-config.js','log.js','lcmcp.js','fieldtrend.js','papercheck.js','reader.js','citations.js','openaccess.js','agent.js','assistant.js'):
    h=hashlib.sha256(open(f,'rb').read()).hexdigest()[:10]
    s=re.sub(r'src="'+re.escape(f)+r'(\?v=[0-9a-f]+)?"', f'src="{f}?v={h}"', s)
open('index.html','w').write(s)
PY
git add -A && git -c user.name="LabCompass Deploy" -c user.email="deploy@labcompass.local" commit -qm "${1:-사이트 갱신}" && git -c push.negotiate=true push -q origin main
