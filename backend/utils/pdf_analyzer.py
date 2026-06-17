import fitz
import re
import os

def analyze_pdf(pdf_path):
    result = {
        "file_size": 0,
        "page_count": 0,
        "url_count": 0,
        "urls": [],
        "javascript": False,
        "embedded_files": False,
        "encrypted": False,
    }
    try:
        result["file_size"] = round(
            os.path.getsize(pdf_path) / 1024,
            2
        )
        doc = fitz.open(pdf_path)
        result["page_count"] = len(doc)
        result["encrypted"] = doc.needs_pass
        all_text = ""
        for page in doc:
            try:
                all_text += page.get_text()
            except:
                pass
        urls = re.findall(
            r'https?://[^\s]+',
            all_text
        )
        result["url_count"] = len(urls)
        result["urls"] = urls
        pdf_bytes = open(
            pdf_path,
            "rb"
        ).read()
        if b"/JavaScript" in pdf_bytes:
            result["javascript"] = True
        if b"/JS" in pdf_bytes:
            result["javascript"] = True
        if b"/EmbeddedFile" in pdf_bytes:
            result["embedded_files"] = True
        doc.close()
        return result
    except Exception as e:
        print(e)
        return result