#!/usr/bin/env python3
"""فحص وضوح تقرير الفحص (Dragon · بيت البرمجيات · MIT).

السؤال اللي بيجاوب عليه: هل مبرمج ما كان موجود وقت الفحص بيقدر يعيد كل مشكلة ويصلّحها
من الملفات لحالها، **بدون ما نعيد الفحص**؟

الاستعمال:
    python3 ~/dragon-ai-kit/tools/check-findings.py ~/dragon-reports/<اسم-المشروع>

بيفحص:
  - كل مشكلة بالفهرس findings.md إلها ملف بـ findings/ (حتى 🟡، بالقالب المختصر).
  - الأقسام المطلوبة موجودة ومش فاضية.
  - ما في جمل قالب ولا نص مكرر بين الملفات (علامة إنها انكتبت بسكربت).
  - المكان فيه ملف:سطر أو رابط.
  - خطوات الإعادة 3 على الأقل، والمتوقع غير الفعلي، والدليل مش نسخة عن المتوقع والفعلي.
  - التجارب المذكورة موجودة بـ probe-tests/.
  - reproduce-env.md موجود (كيف تنبني بيئة الفحص من جديد).

النتيجة: exit 0 = واضح، exit 1 = في ملفات لازم تكتمل (والقائمة مطبوعة).
"""
import os
import re
import sys
from collections import defaultdict

FULL_SECTIONS = {1: "التصنيف", 2: "المكان", 3: "كيف انكشفت", 4: "مسار الكود", 5: "خطوات إعادتها",
                 6: "المتوقع والفعلي", 7: "الدليل", 8: "الأثر", 9: "السبب الجذري", 10: "أماكن مشابهة",
                 12: "خطة العلاج الدائم", 13: "شرط القبول", 16: "السجل"}
SHORT_SECTIONS = {1: "التصنيف", 2: "المكان", 5: "خطوات إعادتها", 6: "المتوقع والفعلي",
                  12: "خطة العلاج الدائم", 13: "شرط القبول"}
BANNED = [
    "موصوفة هنا", "موصوف هنا", "انظر القسم", "الملفات المذكورة في القسم", "المكان المذكور في القسم",
    "الطلب أو الضغطة تصل", "TODO", "TBD", "F-xxx", "abc1234", "path/to/file", "<اسم-المشروع>",
    "<المشكلة", "<نوع المشكلة>", "اكتبها لاحقًا", "اكتبها لاحقا",
]
STEP_RE = re.compile(r"^\s*(\d+|[٠-٩]+)[.)\-]\s+\S", re.M)
LOC_RE = re.compile(r"[\w./\-]+\.[A-Za-z0-9]+:\d+|(GET|POST|PUT|PATCH|DELETE)\s+/|جدول\s+\S+|commit\s+\w+")
PROBE_RE = re.compile(r"probe-tests/[\w./\-]+")


def norm(text):
    text = re.sub(r"`[^`]*`", "", text)
    text = text.replace("*", "")
    text = re.sub(r"F-\d+", "", text)
    text = re.sub(r"[\d٠-٩]+", "", text)
    return re.sub(r"\s+", " ", text).strip()


def sections(md):
    out = {}
    parts = re.split(r"^##\s+", md, flags=re.M)
    for part in parts[1:]:
        head, _, body = part.partition("\n")
        m = re.match(r"(\d+)\.", head.strip())
        if m:
            out[int(m.group(1))] = body.strip()
    return out


def index_rows(path):
    rows = []
    with open(path, encoding="utf-8") as f:
        for line in f:
            if not line.startswith("|"):
                continue
            m = re.search(r"\bF-(\d{3,})\b", line)
            if not m:
                continue
            sev = "🔴" if "🔴" in line else "🟠" if "🟠" in line else "🟡" if "🟡" in line else "?"
            rows.append((f"F-{m.group(1)}", sev))
    seen, uniq = set(), []
    for r in rows:
        if r[0] not in seen:
            seen.add(r[0]); uniq.append(r)
    return uniq


def main():
    if len(sys.argv) < 2:
        print(__doc__); return 2
    root = os.path.expanduser(sys.argv[1])
    idx = os.path.join(root, "findings.md")
    if not os.path.isfile(idx):
        print(f"⛔ ما في findings.md بـ {root}"); return 1

    rows = index_rows(idx)
    problems = defaultdict(list)
    general = []
    texts = defaultdict(lambda: defaultdict(list))  # section -> normalized text -> [ids]

    if not os.path.isfile(os.path.join(root, "reproduce-env.md")):
        general.append("ناقص reproduce-env.md: كيف تنبني بيئة الفحص من جديد (القالب REPRODUCE-ENV-template.md).")

    for fid, sev in rows:
        fp = os.path.join(root, "findings", f"{fid}.md")
        if not os.path.isfile(fp):
            problems[fid].append("ما إلها ملف" + (" (🟡: القالب المختصر بيكفي)" if sev == "🟡" else ""))
            continue
        md = open(fp, encoding="utf-8").read()
        secs = sections(md)
        required = SHORT_SECTIONS if sev == "🟡" else FULL_SECTIONS
        for n, name in required.items():
            body = secs.get(n, "")
            if len(re.sub(r"[\s|\-:#*>]", "", body)) < 15:
                problems[fid].append(f"القسم {n} ({name}) ناقص أو فاضي")
        for phrase in BANNED:
            if phrase in md:
                problems[fid].append(f"فيه جملة قالب: «{phrase}»")
        loc = secs.get(2, "")
        if loc and not LOC_RE.search(loc):
            problems[fid].append("المكان بدون ملف:سطر ولا رابط ولا جدول")
        steps = secs.get(5, "")
        n_steps = len(STEP_RE.findall(steps))
        if steps and n_steps < (2 if sev == "🟡" else 3):
            problems[fid].append(f"خطوات الإعادة {n_steps} بس (لازم {2 if sev == '🟡' else 3} على الأقل، كل وحدة بالقيمة أو الأمر بالضبط)")
        s6 = secs.get(6, "")
        exp = re.search(r"المتوقع\**\s*[:：]\s*(.+)", s6)
        act = re.search(r"الفعلي\**\s*[:：]\s*(.+)", s6)
        if s6 and (not exp or not act):
            problems[fid].append("القسم 6 لازم فيه «المتوقع:» و«الفعلي:»")
        elif exp and act and norm(exp.group(1)) == norm(act.group(1)):
            problems[fid].append("المتوقع نفس الفعلي")
        s7 = secs.get(7, "")
        if s7 and s6 and act and norm(act.group(1)) and norm(act.group(1)) in norm(s7) and len(norm(s7)) < len(norm(act.group(1))) + 40:
            problems[fid].append("الدليل نسخة عن «الفعلي». حط المخرجات الحقيقية (الرد، والحالة، والصفوف قبل وبعد)")
        for ref in set(PROBE_RE.findall(md)):
            if not os.path.exists(os.path.join(root, ref.rstrip(".,)"))):
                problems[fid].append(f"التجربة مش موجودة: {ref}")
        for n in (3, 4, 9, 10):
            t = norm(secs.get(n, ""))
            if len(t) > 25:
                texts[n][t].append(fid)

    names = {3: "كيف انكشفت", 4: "مسار الكود", 9: "السبب الجذري", 10: "أماكن مشابهة"}
    for n, groups in texts.items():
        for t, ids in groups.items():
            if len(ids) >= 3:
                for fid in ids:
                    problems[fid].append(f"القسم {n} ({names[n]}) نفس النص بـ {len(ids)} ملفات. اكتبه لهالمشكلة بالذات")

    total = len(rows)
    bad = [fid for fid, _ in rows if problems.get(fid)]
    print(f"فحص وضوح التقرير: {root}")
    print(f"المشاكل بالفهرس: {total} · ملفاتها واضحة: {total - len(bad)} · لازم تكتمل: {len(bad)}")
    for g in general:
        print(f"⚠️ {g}")
    for fid, sev in rows:
        if problems.get(fid):
            print(f"\n{fid} {sev}")
            for p in dict.fromkeys(problems[fid]):
                print(f"  - {p}")
    if not bad and not general:
        print("✅ كل الملفات واضحة: أي مبرمج بيقدر يعيد ويصلّح منها بدون فحص جديد.")
        return 0
    return 1


if __name__ == "__main__":
    sys.exit(main())
