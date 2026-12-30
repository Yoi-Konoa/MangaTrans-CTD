import shutil, subprocess, os, tempfile, urllib.request
from pathlib import Path
import cv2
from i18n import tr
LANG = dict(vi='vie', en='eng', ja='jpn', **{'zh-Hans':'chi_sim','zh-Hant':'chi_tra'}, ko='kor', fr='fra', es='spa', ru='rus', de='deu', it='ita', pt='por', th='tha', id='ind', ms='msa', ar='ara', hi='hin', tr='tur', uk='ukr', pl='pol', nl='nld', sv='swe', fil='fil', he='heb')
DATA = Path(os.getenv('LOCALAPPDATA') or Path.home()) / 'MangaTransCTD' / 'tessdata'
def executable():
    path = shutil.which('tesseract') or str(Path(os.environ.get('ProgramFiles', r'C:\Program Files')) / 'Tesseract-OCR' / 'tesseract.exe')
    return path if Path(path).is_file() else None
def pack_ready(source):
    return source in LANG and (DATA / (LANG[source]+'.traineddata')).is_file()
def install_pack(source):
    name = LANG[source]+'.traineddata'
    DATA.mkdir(parents=True, exist_ok=True)
    if pack_ready(source): return
    fd, tmp = tempfile.mkstemp(dir=DATA); os.close(fd)
    try:
        with urllib.request.urlopen('https://raw.githubusercontent.com/tesseract-ocr/tessdata_fast/4.1.0/'+name, timeout=30) as r, open(tmp,'wb') as f:
            total=0
            while True:
                chunk=r.read(65536)
                if not chunk: break
                total+=len(chunk)
                if total>50_000_000: raise RuntimeError(tr('ocr.err.size_limit'))
                f.write(chunk)
        if total<10000: raise RuntimeError(tr('ocr.err.invalid_pack'))
        os.replace(tmp, DATA/name)
    finally:
        if os.path.exists(tmp): os.unlink(tmp)
def scan(image, source):
    exe=executable()
    if not exe: raise RuntimeError(tr('ocr.err.no_tesseract'))
    if not pack_ready(source): raise RuntimeError(tr('ocr.err.no_pack'))
    with tempfile.TemporaryDirectory() as d:
        path=str(Path(d)/'scan.png')
        if not cv2.imwrite(path,image): raise RuntimeError(tr('ocr.err.save_temp'))
        p=subprocess.run([exe,path,'stdout','--tessdata-dir',str(DATA),'-l',LANG[source],'--psm','11'],capture_output=True,timeout=60,creationflags=getattr(subprocess,'CREATE_NO_WINDOW',0))
        if p.returncode: raise RuntimeError(tr('ocr.err.failed', lang=LANG[source]))
        return p.stdout.decode('utf-8','replace').strip()
