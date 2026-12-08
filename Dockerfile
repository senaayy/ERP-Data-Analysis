# N170 projesi: Jupyter Lab + MNE-Python
FROM python:3.11-slim

# Python paketleri (sürümler sabit: herkes aynı ortamı kursun)
RUN pip install --no-cache-dir \
    jupyterlab==4.2.5 \
    mne==1.8.0 \
    matplotlib==3.9.2 \
    ipympl==0.9.4 \
    pymatreader==1.0.0 \
    pandas==2.2.3 \
    scipy==1.14.1 \
    scikit-learn==1.5.2

WORKDIR /proje
EXPOSE 8888

# Sadece kendi bilgisayarından erişim için token kapalı (port 127.0.0.1'e bağlı)
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root", "--IdentityProvider.token="]
