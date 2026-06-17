from urllib.parse import urlparse

def extract_features(url):
    parsed = urlparse(url)
    suspicious_words = [
        "login",
        "verify",
        "update",
        "secure",
        "account",
        "bank",
        "free",
        "bonus",
        "paypal",
        "signin",
    ]
    return [
    len(url),
    1 if parsed.scheme == "https"
    else 0,
    url.count("."),
    url.count("-"),
    url.count("/"),
    sum(
        c.isdigit()
        for c in url
    ),
    1 if any(
        word in url.lower()
        for word in suspicious_words
    ) else 0,
    1 if "." in parsed.netloc
    else 0,
    parsed.netloc.count("."),
]

