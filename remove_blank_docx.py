#!/usr/bin/env python3
"""Remove blank paragraphs and excessive blank space from a docx file."""
import re
import sys
from pathlib import Path

try:
    from docx import Document
    from docx.oxml import OxmlElement
    from docx.oxml.ns import qn
except ImportError:
    print("python-docx not installed")
    sys.exit(1)

DOC_PATH = Path("/Volumes/随风流年硬盘 1/就业失业登记资料/iOS-尹亚东-2026.docx")

def is_blank_paragraph(para):
    """True if paragraph has no meaningful text (only spaces/newlines)."""
    text = (para.text or "").strip()
    return len(text) == 0

def get_paragraph_text(elem):
    """Get all text from a paragraph element (w:p)."""
    from docx.oxml.ns import qn
    texts = []
    for t in elem.iter():
        if t.tag == qn("w:t"):
            if t.text:
                texts.append(t.text)
            if t.tail:
                texts.append(t.tail)
    return "".join(texts).strip()

def clean_document(path):
    doc = Document(path)
    body = doc.element.body
    removed = 0
    # Find all w:p (paragraph) elements that are empty
    to_remove = []
    for child in body:
        if child.tag == qn("w:p"):
            text = get_paragraph_text(child)
            if not text:
                to_remove.append(child)
    for elem in to_remove:
        body.remove(elem)
        removed += 1
    doc.save(path)
    print(f"Removed {removed} blank paragraph(s). Saved to {path}")

if __name__ == "__main__":
    if not DOC_PATH.exists():
        print(f"File not found: {DOC_PATH}")
        sys.exit(1)
    clean_document(DOC_PATH)
