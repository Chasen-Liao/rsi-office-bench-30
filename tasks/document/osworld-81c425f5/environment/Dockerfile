FROM python:3.11-slim
RUN apt-get update && apt-get install -y --no-install-recommends libreoffice unzip && rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir numpy==1.26.4 pandas==2.2.3 Pillow lxml cssselect xmltodict openpyxl python-docx python-pptx pypdf PyPDF2 rapidfuzz formulas tldextract beautifulsoup4 pymupdf "borb<3" ImageHash odfpy
RUN mkdir -p /home/user/Desktop /home/user/Documents
WORKDIR /home/user
RUN mkdir -p /home/user/Desktop
COPY ["input/af7a53996705628d728a.xlsx", "/home/user/Desktop/OSP_Envelope_Price-List_2023_5000.xlsx"]
