import importlib,json,os,sys
from pathlib import Path
ROOT=Path('/tests');sys.path.insert(0,str(ROOT))
cfg=json.loads((ROOT/'task_config.json').read_text(encoding='utf-8'));lookup=json.loads((ROOT/'asset_map.json').read_text(encoding='utf-8'));ev=cfg['evaluator']
class UnsupportedSetup(Exception):pass
def get(conf):
    if conf is None:return None
    kind=conf['type']
    if kind=='rule':return conf['rules']
    if kind=='employee_age_reference':raise UnsupportedSetup('Dynamic date reference needs faithful runtime setup')
    if kind=='vm_file':
        paths=conf['path'] if conf.get('multi') else [conf['path']]
        gives=conf.get('gives',[0]); selected=[paths[i] for i in range(len(paths)) if i in gives]
        if any(not Path(p).exists() for p in selected):raise FileNotFoundError(str(selected))
        return selected[0] if len(selected)==1 else selected
    if kind in ('cloud_file','local_file'):
        paths=conf['path'] if conf.get('multi') else [conf['path']]
        gives=conf.get('gives',[0]); selected=[str(ROOT/lookup[p]) for i,p in enumerate(paths) if i in gives]
        if any(not Path(p).is_file() for p in selected):raise RuntimeError('Missing reference fixture')
        return selected[0] if len(selected)==1 else selected
    raise UnsupportedSetup('Unsupported getter '+kind)
func=ev['func']; fs=func if isinstance(func,list) else [func]; results=ev.get('result');results=results if isinstance(func,list) else [results]
expected=ev.get('expected');expected=expected if isinstance(func,list) and isinstance(expected,list) else ([expected]*len(fs))
options=ev.get('options',{});options=options if isinstance(options,list) else [options or {} for _ in fs]
scores=[]
for idx,name in enumerate(fs):
    try:actual=get(results[idx])
    except FileNotFoundError:scores.append(0.0);continue
    module=lookup['metric_modules'][name]
    if module=='vlc':raise UnsupportedSetup('Image metric requires upstream heavy media dependencies')
    metric=getattr(importlib.import_module('desktop_env.evaluators.metrics.'+module),name)
    reference=get(expected[idx]) if expected and expected[idx] else None
    value=metric(actual,reference,**(options[idx] or {})) if expected and expected[idx] else metric(actual,**(options[idx] or {}))
    scores.append(float(value))
conj=ev.get('conj','and')
score=(sum(scores)/len(scores) if all(scores) else 0.0) if conj=='and' else max(scores)
Path('/logs/verifier/reward.txt').write_text(str(score),encoding='utf-8')
