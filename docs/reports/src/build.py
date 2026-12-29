#!/usr/bin/env python3
"""Builds the C1C2 reports: python3 build.py  ->  ../*.pdf
Each report is <name>.body.html here; {{dia:x}} is replaced by a diagram of diagrams.py."""
import os, re, subprocess, sys
import diagrams

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.dirname(HERE)

CSS = """
@page { size: A4; margin: 17mm 16mm 18mm 16mm;
        @bottom-center { content: counter(page) " / " counter(pages); font: 8.5pt "Liberation Sans", sans-serif; color: #555 }
        @bottom-left { content: "%(foot)s"; font: 8.5pt "Liberation Sans", sans-serif; color: #555 } }
@page :first { @bottom-left { content: "" } }
* { box-sizing: border-box }
body { font: 10pt/1.42 "Liberation Sans", Arial, sans-serif; color: #1c1c1c; margin: 0 }
h1 { font-size: 21pt; margin: 0 0 3pt; line-height: 1.2 }
.sub { font-size: 11pt; color: #444; margin: 0 0 14pt }
h2 { font-size: 14pt; margin: 18pt 0 6pt; padding-bottom: 3pt; border-bottom: 1.2pt solid #2f5d9b; break-after: avoid }
h3 { font-size: 11.5pt; margin: 13pt 0 4pt; break-after: avoid }
h4 { font-size: 10pt; margin: 10pt 0 3pt; break-after: avoid }
p { margin: 0 0 6pt }
ul, ol { margin: 0 0 6pt; padding-left: 16pt }
li { margin-bottom: 2.5pt }
table { border-collapse: collapse; width: 100%%; margin: 4pt 0 9pt; font-size: 9pt; line-height: 1.32; break-inside: avoid }
h2 + p, h3 + p, h4 + p { break-after: avoid }
table.long { break-inside: auto }
th, td { border: 0.6pt solid #b5b5b5; padding: 3pt 5pt; vertical-align: top; text-align: left }
th { background: #e9eef6; font-weight: bold }
tr { break-inside: avoid }
td.n, th.n { text-align: right; white-space: nowrap }
code, pre { font-family: "Liberation Mono", "DejaVu Sans Mono", monospace }
code { font-size: 8.6pt }
td code, th code { font-size: 8.2pt }
pre { font-size: 8.1pt; line-height: 1.33; background: #f5f5f5; border: 0.6pt solid #d0d0d0; border-radius: 3pt;
      padding: 5pt 7pt; margin: 3pt 0 8pt; white-space: pre-wrap; word-break: break-all; break-inside: avoid }
figure { margin: 8pt 0 10pt; break-inside: avoid }
figcaption { font-size: 8.8pt; color: #333; margin-top: 3pt }
svg.dia { display: block; max-width: 100%% }
.lead { font-size: 10.5pt; background: #f3f6fb; border-left: 3pt solid #2f5d9b; padding: 7pt 10pt; margin: 0 0 10pt }
.note { font-size: 9pt; background: #fff8e6; border-left: 3pt solid #a87400; padding: 5pt 9pt; margin: 4pt 0 9pt; break-inside: avoid }
.ok { color: #1f6b3a; font-weight: bold }
.part { color: #8a5a00; font-weight: bold }
.no { color: #a12a2a; font-weight: bold }
.toc { columns: 2; font-size: 9.5pt; margin: 4pt 0 10pt; padding-left: 16pt }
.toc li { break-inside: avoid }
.pb { break-before: page }
.small { font-size: 8.8pt; color: #333 }
"""


def build(name, foot):
    body = open(os.path.join(HERE, name + ".body.html")).read()
    body = re.sub(r"\{\{dia:(\w+)\}\}", lambda m: diagrams.ALL[m.group(1)](), body)
    title = re.search(r"<h1>(.*?)</h1>", body, re.S).group(1)
    html = ('<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><title>%s</title><style>%s</style></head>'
            '<body>%s</body></html>') % (re.sub("<.*?>", "", title), CSS % {"foot": foot}, body)
    hp = os.path.join(HERE, name + ".html")
    open(hp, "w").write(html)
    pdf = os.path.join(OUT, name + ".pdf")
    r = subprocess.run(["google-chrome", "--headless", "--no-sandbox", "--disable-gpu",
                        "--user-data-dir=" + os.path.join(HERE, ".chrome"), "--no-pdf-header-footer",
                        "--print-to-pdf=" + pdf, "file://" + hp], capture_output=True, text=True, timeout=180)
    if not os.path.exists(pdf):
        sys.exit(r.stderr[-2000:])
    print(pdf)


REPORTS = [("C1C2_1_Summary_and_Demo_Guide", "C1C2 summary and demo guide, 29 Dec 2026"),
           ("C1C2_2_Datasheet", "C1C2 datasheet, 29 Dec 2026"),
           ("C1C2_3_Development_Steps", "C1C2 development steps, 29 Dec 2026"),
           ("C1C2_4_Secure_Boot", "C1C2 secure boot, 29 Dec 2026")]

if __name__ == "__main__":
    want = sys.argv[1:]
    for n, f in REPORTS:
        if not want or any(w in n for w in want):
            build(n, f)
