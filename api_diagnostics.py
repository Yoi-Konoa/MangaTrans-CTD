import json, socket, ssl, urllib.error

class APIProblem(Exception):
    def __init__(self, category, message, code=None):
        self.category, self.code = category, code
        super().__init__(message)

def classify(exc):
    if isinstance(exc, APIProblem): return exc
    code = getattr(exc, 'code', None) or getattr(exc, 'status_code', None)
    response = getattr(exc, 'response', None)
    code = code or getattr(response, 'status_code', None)
    try: code = int(code)
    except (ValueError, TypeError): code = None
    detail = str(exc).lower()
    if isinstance(exc, urllib.error.HTTPError):
        try: detail += ' ' + exc.read(8192).decode('utf-8', 'replace').lower()
        except Exception: pass
    reason = getattr(exc, 'reason', exc)
    def p(category, message): return APIProblem(category, message, code)
    if code == 429 or 'resource_exhausted' in detail:
        return p('quota', 'Đã chạm giới hạn lượt dùng hoặc quota. Kiểm tra hạn mức và thử lại sau.')
    if code == 402 or 'insufficient_quota' in detail or 'billing' in detail and code in (400,403):
        return p('billing', 'Hạn mức thanh toán hoặc tín dụng API có vấn đề. Kiểm tra tài khoản.')
    if code == 401 or 'api_key_invalid' in detail or 'api key not valid' in detail:
        return p('key', 'API key không hợp lệ hoặc đã bị thu hồi. Kiểm tra và lưu lại key.')
    if code == 403: return p('blocked', 'API từ chối quyền truy cập. Kiểm tra quyền, khu vực, key và trạng thái tài khoản.')
    if code == 404 or 'model_not_found' in detail or 'model_decommissioned' in detail:
        return p('model', 'Model không tồn tại, đã ngừng hỗ trợ hoặc tài khoản không có quyền dùng.')
    if code in (408,504) or isinstance(reason, (TimeoutError,socket.timeout)) or 'timeout' in type(exc).__name__.lower():
        return p('timeout', 'API phản hồi quá lâu. Kiểm tra mạng và thử lại.')
    if isinstance(reason, ssl.SSLError) or 'certificate verify failed' in detail:
        return p('tls', 'Lỗi chứng chỉ hoặc kết nối bảo mật TLS. Kiểm tra giờ hệ thống và mạng.')
    if isinstance(reason, socket.gaierror): return p('network', 'Không phân giải được tên máy chủ API. Kiểm tra DNS và Internet.')
    if code and code >= 500: return p('server', 'Máy chủ API đang lỗi hoặc quá tải. Thử lại sau.')
    if code == 400: return p('request', 'API từ chối yêu cầu. Kiểm tra model, định dạng ảnh và cấu hình.')
    if isinstance(exc, (urllib.error.URLError, ConnectionError)) or 'connect' in type(exc).__name__.lower():
        return p('network', 'Không kết nối được API. Kiểm tra Internet, proxy hoặc tường lửa.')
    if isinstance(exc, (json.JSONDecodeError, KeyError, IndexError, AttributeError)): return p('response', 'API trả về dữ liệu không đúng định dạng hoặc thiếu nội dung.')
    return p('unknown', 'Không thể hoàn thành yêu cầu API. Kiểm tra cấu hình và thử lại.')
