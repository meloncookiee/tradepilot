cd "$(dirname "$0")"; python make.py
C="/c/Program Files/Google/Chrome/Application/chrome.exe"; W="$(cygpath -m "$PWD")"
for p in card:TradePilot_프로젝트카드_김종호 report:TradePilot_상세결과보고서_김종호; do
"$C" --headless --disable-gpu --user-data-dir="$TEMP/chr-tp" --no-pdf-header-footer --print-to-pdf="$W/../docs/${p#*:}.pdf" "file:///$W/${p%%:*}.html" 2>/dev/null
done
cat > chk.html <<H
<body><pre id=o></pre><iframe id=a src=card.html width=900 height=1200></iframe><iframe id=b src=report.html width=900 height=1200></iframe><script>onload=()=>{let t='';for(const f of ['a','b']){document.getElementById(f).contentDocument.querySelectorAll('.page').forEach((p,i)=>{const k=[...p.children].filter(c=>c.className!='foot');const m=Math.max(...k.map(c=>c.getBoundingClientRect().bottom))-p.getBoundingClientRect().top;t+=f+(i+1)+' '+Math.round(m/3.7795)+'mm\n'})}document.getElementById('o').textContent=t}</script>
H
"$C" --headless --disable-gpu --user-data-dir="$TEMP/chr-tp" --allow-file-access-from-files --virtual-time-budget=5000 --dump-dom "file:///$W/chk.html" 2>/dev/null | sed -n '/<pre/,/<\/pre/p'
python -c "
import pypdf,glob
for f in glob.glob('../docs/*.pdf'):print(f,len(pypdf.PdfReader(f).pages))"
