import hashlib,io,json,os,sqlite3,sys
from pathlib import Path
import pandas as pd
from upstream_compare import compare_pandas_table, compare_multi_pandas_table

ROOT=Path(__file__).resolve().parent
meta=json.loads((ROOT/'config.json').read_text(encoding='utf-8'))
db=Path(os.environ.get('SPIDER_DB_PATH','/workspace/database.sqlite'))
output=Path(os.environ.get('SPIDER_SQL_PATH','/workspace/solution.sql'))
if not db.is_file(): raise RuntimeError('Missing initial database; infrastructure failure')
h=hashlib.sha256()
with db.open('rb') as f:
    for chunk in iter(lambda:f.read(1024*1024),b''): h.update(chunk)
if h.hexdigest()!=meta['database_sha256']:
    print('Database was modified; submission must leave the initial database unchanged.')
    print('0');sys.exit(0)
if not output.is_file() or not output.read_text(encoding='utf-8').strip():
    print('0');sys.exit(0)
gold=[pd.read_csv(ROOT/x) for x in meta['gold_files']]
sql=output.read_text(encoding='utf-8')
try:
    conn=sqlite3.connect(db.resolve().as_uri()+'?mode=ro',uri=True)
    conn.execute('PRAGMA query_only=ON')
    result=pd.read_sql_query(sql,conn)
    conn.close()
    result=pd.read_csv(io.StringIO(result.to_csv(index=False)))
except Exception as exc:
    print(f'Invalid SQL: {exc}');print('0');sys.exit(0)
cols=meta.get('condition_cols');order=meta.get('ignore_order',False)
score=compare_pandas_table(result,gold[0],cols,order) if len(gold)==1 else compare_multi_pandas_table(result,gold,cols,order)
print(int(score))
