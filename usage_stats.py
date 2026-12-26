import threading
class Usage:
    def __init__(self):
        self.lock=threading.Lock(); self.calls=0; self.tokens=0; self.reported=0; self.ocr=0; self.seconds=0; self.done=0
    def request(self):
        with self.lock: self.calls+=1
    def response(self, tokens):
        if isinstance(tokens,int) and tokens>=0:
            with self.lock: self.tokens+=tokens; self.reported+=1
    def finish(self, seconds, local=False):
        with self.lock:
            if local: self.ocr+=1
            else: self.seconds+=seconds; self.done+=1
    def summary(self):
        with self.lock:
            avg=f'{self.seconds/self.done:.2f}s' if self.done else '—'
            return f'Phiên hiện tại: {self.calls} lượt gọi API | Token báo cáo: {self.tokens if self.reported else "—"} ({self.reported} phản hồi) | OCR Local: {self.ocr} | Dịch TB: {avg}'
