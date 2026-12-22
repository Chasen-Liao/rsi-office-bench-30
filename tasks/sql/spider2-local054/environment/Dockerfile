FROM python:3.11-slim
RUN pip install --no-cache-dir pandas==2.2.3
WORKDIR /workspace
COPY database.sqlite.gz /workspace/database.sqlite.gz
RUN python -c "import gzip,shutil;i=gzip.open('/workspace/database.sqlite.gz','rb');o=open('/workspace/database.sqlite','wb');shutil.copyfileobj(i,o,1<<20);i.close();o.close()" \
 && rm -f /workspace/database.sqlite.gz
