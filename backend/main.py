import time
import socket
import joblib
import pandas as pd
from difflib import SequenceMatcher
from urllib.parse import urlparse
from fastapi import FastAPI
from pydantic import BaseModel
from utils.feature_extractor import extract_features
from fastapi import UploadFile, File
from utils.pdf_analyzer import (
    analyze_pdf
)

model = joblib.load("model.pkl")
# fast api
app = FastAPI()
FEATURE_NAMES = [
    "url_length",
    "has_https",
    "dot_count",
    "dash_count",
    "slash_count",
    "digit_count",
    "suspicious_keyword",
    "has_ip",
    "subdomain_count",
]

#trusted domain
PROTECTED_DOMAINS = [
    "google.com",
    "microsoft.com",
    "paypal.com",
    "github.com",
    "facebook.com",
    "instagram.com",
    "openai.com",
    "bca.co.id",
    "bni.co.id",
    "bri.co.id",
]

#normalize domain
def normalize_domain(domain):
    replacements = {
        "0": "o",
        "1": "l",
        "3": "e",
        "5": "s",
        "7": "t",
        "@": "a",
    }
    domain = domain.lower()
    for old, new in replacements.items():
        domain = domain.replace(
            old,
            new
        )
    return domain

#rule-based scoring
def calculate_rule_score(url):
    score = 0
    lower_url = url.lower()
    suspicious_words = [
        "login",
        "verify",
        "secure",
        "security",
        "update",
        "account",
        "bank",
        "paypal",
        "free",
        "bonus",
        "gift",
        "claim",
        "wallet",
    ]
    suspicious_tlds = [
        ".xyz",
        ".ru",
        ".tk",
        ".top",
    ]
    for word in suspicious_words:
        if word in lower_url:
            score += 20
    for tld in suspicious_tlds:
        if lower_url.endswith(tld):
            score += 30
    if len(url) > 75:
        score += 10
    return min(score, 100)

#dns check
def dns_score(url):
    try:
        domain = urlparse(url).netloc
        socket.gethostbyname(domain)
        return 0
    except:
        return 50

#typosquatting check
def typosquatting_score(url):
    domain = urlparse(url).netloc.lower()
    normalized = normalize_domain(
        domain)
    for protected in PROTECTED_DOMAINS:
        if domain == protected:
            return 0
        if normalized == protected:
            return 100
        similarity = SequenceMatcher(
            None,
            normalized,
            protected
        ).ratio()
        if similarity >= 0.85:
            return 100
    return 0

#request model
class URLRequest(BaseModel):
    url: str

#root
@app.get("/")
def home():
    return {
        "message": "API Running"
    }

# scan url
@app.post("/scan-url")
def scan_url(data: URLRequest):
    url = data.url.strip()
    if not url.startswith(
        ("http://", "https://")
    ):
        url = "https://" + url
    parsed = urlparse(url)
    if "." not in parsed.netloc:
        return {

            "safe": False,
            "risk_score": "10.0/10",
            "confidence": "100%",
            "scan_time": "0s",
            "dns_status": "Invalid",
            "message": "Invalid URL"
        }
    start_time = time.time()
    #machine learning
    features = extract_features(
        url
    )
    X_input = pd.DataFrame(
        [features],
        columns=FEATURE_NAMES
    )
    probability = model.predict_proba(
        X_input
    )[0]
    ml_score = float(
        probability[1] * 100
    )
    #rule,dna,typo,SCORE
    rule_score = calculate_rule_score(
        url
    )
    dns_risk = dns_score(
        url
    )
    typo_risk = typosquatting_score(
        url
    )
    final_score = (
        ml_score * 0.10 +
        rule_score * 0.30 +
        dns_risk * 0.20 +
        typo_risk * 0.40
    )
    final_score = min(
        final_score,
        100
    )
    safe = final_score < 40
    confidence = round(
        max(probability) * 100,
        2
    )
    risk_score = round(
        final_score / 10,
        1
    )
    dns_status = (
        "Valid"
        if dns_risk == 0
        else "Invalid"
    )
    scan_time = round(
        time.time() - start_time,
        2
    )
    return {
        "safe": safe,
        "risk_score":
            f"{risk_score}/10",
        "confidence":
            f"{confidence}%",
        "scan_time":
            f"{scan_time}s",
        "dns_status":
            dns_status,
        "typo_risk":
            typo_risk
    }

#scan pdf
@app.post("/scan-pdf")
async def scan_pdf(
    file: UploadFile = File(...)
):
    import os
    import tempfile
    start_time = time.time()
    if not file.filename.lower().endswith(
        ".pdf"
    ):
        return {
            "safe": False,
            "risk_score": "10.0/10",
            "message":
                "Only PDF files allowed"
        }
    with tempfile.NamedTemporaryFile(
        delete=False,
        suffix=".pdf"
    ) as temp_file:
        temp_file.write(
            await file.read()
        )
        temp_path = temp_file.name
    result = analyze_pdf(
        temp_path
    )
    os.remove(
        temp_path
    )
    score = 0

    #url pdf analysis
    malicious_urls = []
    for url in result["urls"]:
        try:
            features = extract_features(
                url
            )
            prediction = model.predict(
                [features]
            )[0]
            if prediction == 1:
                score += 50
                malicious_urls.append(
                    url
                )
        except:
            pass

    #pdf rule
    if result["javascript"]:
        score += 40
    if result["embedded_files"]:
        score += 30
    if result["encrypted"]:
        score += 10
    if result["url_count"] > 3:
        score += 20

    #score
    score = min(
        score,
        100
    )
    risk_score = round(
        score / 10,
        1
    )
    safe = score < 30
    end_time = time.time()
    scan_time = round(
        end_time - start_time,
        2
    )
    return {
        "safe": safe,
        "risk_score":
            f"{risk_score}/10",
        "scan_time":
            f"{scan_time}s",
        "file_size":
            f"{result['file_size']} KB",
        "page_count":
            result["page_count"],
        "url_count":
            result["url_count"],
        "javascript":
            result["javascript"],
        "embedded_files":
            result["embedded_files"],
        "encrypted":
            result["encrypted"],
        "malicious_urls":
            malicious_urls
    }