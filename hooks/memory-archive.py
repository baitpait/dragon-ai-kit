#!/usr/bin/env python3
"""أرشيف محادثة Claude Code كاملة، بعد شيل الأسرار.

الاستعمال: memory-archive.py <transcript.jsonl> <base-path-without-extension>
بيكتب:
  <base>.jsonl  النسخة الكاملة (كل حرف) بعد شيل الأسرار
  <base>.md     نسخة مقروءة: كلام المستخدم والوكيل، والأدوات اللي انستعملت ونتائجها
"""
import json
import re
import sys

SECRET_PATTERNS = [
    re.compile(r"AKIA[0-9A-Z]{16}"),
    re.compile(r"AIza[0-9A-Za-z_\-]{35}"),
    re.compile(r"sk-ant-[A-Za-z0-9_\-]{20,}"),
    re.compile(r"sk-[A-Za-z0-9]{20,}"),
    re.compile(r"gh[pousr]_[A-Za-z0-9]{36,}"),
    re.compile(r"github_pat_[A-Za-z0-9_]{20,}"),
    re.compile(r"xox[bpas]-[A-Za-z0-9\-]{10,}"),
    re.compile(r"-----BEGIN [A-Z ]*PRIVATE KEY-----[\s\S]*?-----END [A-Z ]*PRIVATE KEY-----"),
    re.compile(r"(?i)(bearer\s+)[A-Za-z0-9._\-]{16,}"),
    re.compile(r"eyJ[A-Za-z0-9_\-]{10,}\.[A-Za-z0-9_\-]{10,}\.[A-Za-z0-9_\-]{10,}"),
    # KEY=VALUE لأسماء حساسة (ملفات .env وأوامر)
    re.compile(
        r"(?i)\b([A-Z0-9_]*(?:PASSWORD|PASSWD|SECRET|TOKEN|API_KEY|APIKEY|PRIVATE_KEY|ACCESS_KEY|DB_PASS|AUTH)[A-Z0-9_]*)"
        r"(\s*[=:]\s*)(?!\s*(?:null|none|\"\"|''|<))([^\s\"'\\,}]{4,})"
    ),
    re.compile(r"(mysql[^\n]*?\s-p)([^\s'\"]{3,})"),
    re.compile(r"(?i)((?:postgres|postgresql|mysql|mongodb(?:\+srv)?|redis|amqp)://[^:/\s]+:)[^@\s]+(?=@)"),
]


def redact(text: str) -> str:
    for pat in SECRET_PATTERNS:
        if pat.groups == 3:
            text = pat.sub(lambda m: m.group(1) + m.group(2) + "[REDACTED]", text)
        elif pat.groups in (1, 2):
            text = pat.sub(lambda m: m.group(1) + "[REDACTED]", text)
        else:
            text = pat.sub("[REDACTED]", text)
    return text


def blocks(content):
    if isinstance(content, str):
        yield ("text", content)
        return
    for b in content or []:
        if not isinstance(b, dict):
            continue
        t = b.get("type")
        if t == "text":
            yield ("text", b.get("text", ""))
        elif t == "tool_use":
            yield ("tool", f"{b.get('name')}: {json.dumps(b.get('input'), ensure_ascii=False)}")
        elif t == "tool_result":
            c = b.get("content")
            if isinstance(c, list):
                c = "\n".join(x.get("text", "") for x in c if isinstance(x, dict))
            yield ("result", str(c))


def main():
    src, base = sys.argv[1], sys.argv[2]
    with open(src, encoding="utf-8", errors="replace") as f:
        raw = f.read()
    clean = redact(raw)
    with open(base + ".jsonl", "w", encoding="utf-8") as f:
        f.write(clean)

    out = ["# أرشيف الجلسة", ""]
    for line in clean.splitlines():
        try:
            e = json.loads(line)
        except Exception:
            continue
        if e.get("type") == "summary":
            out += [f"> ملخص: {e.get('summary', '')}", ""]
            continue
        msg = e.get("message")
        if not isinstance(msg, dict):
            continue
        role = msg.get("role")
        ts = (e.get("timestamp") or "")[:19].replace("T", " ")
        for kind, text in blocks(msg.get("content")):
            if not text.strip():
                continue
            if kind == "text":
                who = "👤 المستخدم" if role == "user" else "🤖 الوكيل"
                out += [f"### {who} · {ts}", "", text, ""]
            elif kind == "tool":
                out += [f"**🔧 أداة · {ts}:** `{text[:2000]}`", ""]
            else:
                out += ["<details><summary>نتيجة الأداة</summary>", "", "```", text[:8000], "```", "</details>", ""]
    with open(base + ".md", "w", encoding="utf-8") as f:
        f.write("\n".join(out))


if __name__ == "__main__":
    main()
