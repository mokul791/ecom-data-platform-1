import requests
def get_json(url, headers=None, params=None, timeout=30):
    r = requests.get(url, headers=headers, params=params, timeout=timeout)
    r.raise_for_status()
    return r.json()
