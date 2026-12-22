#!/usr/bin/env python3
"""Argon (gemini-4-argon) full-paper review of r12 via the Gemini proxy (non-streaming)."""
import json, os, sys, time, urllib.request
ROOT='/home/work/.genteam/agents/agent_r7dvtqfv8ctz/AFM/PaperMOvoidB/reviews'
cfg=json.load(open(os.path.expanduser('~/.config/opencode/opencode.json')))
o=cfg['provider']['genspark-gemini-proxy']['options']
prompt=open(f'{ROOT}/prompt_full.txt').read()
out_path=f'{ROOT}/REVIEW_FULL_R2_ARGON.md'
url=o['baseURL'].rstrip('/') + '/models/gemini-4-argon:generateContent'
last=None
open(f'{ROOT}/dispatch_argon_r2_time.txt','w').write(time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime())+'\n')
for attempt, (max_tok, think) in enumerate([(24000, 8192), (32000, 8192), (40000, 4096)], 1):
    body={"contents":[{"role":"user","parts":[{"text":prompt}]}],
          "generationConfig":{"maxOutputTokens":max_tok,"thinkingConfig":{"thinkingBudget":think}}}
    t0=time.time()
    try:
        req=urllib.request.Request(url, data=json.dumps(body).encode(),
            headers={'x-goog-api-key':o['apiKey'],'Content-Type':'application/json'})
        r=urllib.request.urlopen(req, timeout=3600)
        j=json.loads(r.read().decode())
        text=''; finish=None
        for c in j.get('candidates',[]):
            finish=c.get('finishReason', finish)
            for p in c.get('content',{}).get('parts',[]):
                text += p.get('text') or ''
        dt=round(time.time()-t0)
        u=j.get('usageMetadata',{})
        print(f'attempt {attempt}: HTTP {r.status} finish={finish} chars={len(text)} in {dt}s usage={u}', flush=True)
        if text.strip() and finish != 'MAX_TOKENS':
            open(out_path,'w').write(text)
            with open(f'{ROOT}/log_argon_r2.txt','w') as f:
                f.write(f'ok: gemini-4-argon -> REVIEW_FULL_R2_ARGON.md ({len(text)} chars, {dt}s) finish={finish} usage={u}\n')
                f.write('finished '+time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime())+'\n')
            print('ok: gemini-4-argon -> REVIEW_FULL_R2_ARGON.md', len(text), 'chars', dt, 's')
            sys.exit(0)
        last=f'finish={finish} chars={len(text)}'
    except Exception as e:
        last=repr(e); print(f'attempt {attempt} failed: {e!r}', flush=True); time.sleep(15)
with open(f'{ROOT}/log_argon_r2.txt','w') as f:
    f.write('DISPATCH FAILED: '+str(last)+'\n')
print('DISPATCH FAILED:', last); sys.exit(2)
