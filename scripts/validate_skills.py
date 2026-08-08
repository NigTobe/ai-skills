from pathlib import Path
import re,sys
root=Path(__file__).resolve().parents[1]
files=[p for p in root.rglob("SKILL.md") if "00-shared" not in p.parts]
names={}
errors=[]
for p in files:
    t=p.read_text(encoding="utf-8")
    if not t.startswith("---\n"): errors.append(f"{p}: missing frontmatter"); continue
    m=re.search(r"(?m)^name:\s*([a-z0-9-]+)\s*$",t)
    d=re.search(r"(?m)^description:\s*.+$",t)
    if not m: errors.append(f"{p}: missing/invalid name"); continue
    n=m.group(1)
    if p.parent.name!=n: errors.append(f"{p}: dir != name")
    if n in names: errors.append(f"duplicate {n}")
    names[n]=p
    if not d: errors.append(f"{p}: missing description")
    if "{output}" in t: errors.append(f"{p}: unresolved output placeholder")
print(f"Found {len(files)} skills")
if errors:
    print("FAILED")
    [print(" -",x) for x in errors]
    sys.exit(1)
print("Validation OK")
