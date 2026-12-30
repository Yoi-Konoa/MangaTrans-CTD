import json, socket, ssl, urllib.error
from i18n import tr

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
        return p('quota', tr('api.err.quota'))
    if code == 402 or 'insufficient_quota' in detail or 'billing' in detail and code in (400,403):
        return p('billing', tr('api.err.billing'))
    if code == 401 or 'api_key_invalid' in detail or 'api key not valid' in detail:
        return p('key', tr('api.err.key'))
    if code == 403: return p('blocked', tr('api.err.blocked'))
    if code == 404 or 'model_not_found' in detail or 'model_decommissioned' in detail:
        return p('model', tr('api.err.model'))
    if code in (408,504) or isinstance(reason, (TimeoutError,socket.timeout)) or 'timeout' in type(exc).__name__.lower():
        return p('timeout', tr('api.err.timeout'))
    if isinstance(reason, ssl.SSLError) or 'certificate verify failed' in detail:
        return p('tls', tr('api.err.tls'))
    if isinstance(reason, socket.gaierror): return p('network', tr('api.err.network'))
    if code and code >= 500: return p('server', tr('api.err.server'))
    if code == 400: return p('request', tr('api.err.request'))
    if isinstance(exc, (urllib.error.URLError, ConnectionError)) or 'connect' in type(exc).__name__.lower():
        return p('network', tr('api.err.network'))
    if isinstance(exc, (json.JSONDecodeError, KeyError, IndexError, AttributeError)): return p('response', tr('api.err.response'))
    return p('unknown', tr('api.err.unknown'))
