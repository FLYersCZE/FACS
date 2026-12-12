import json
cz=open('/home/claude/FACS/index.html',encoding='utf-8').read()
en=open('/home/claude/FACS/en/index.html',encoding='utf-8').read()
def js(s): return json.dumps(s,ensure_ascii=False).replace('</','<\\/')
html='''<!DOCTYPE html>
<html lang="cs">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>FLYers Adventure Construction Set</title>
<style>html,body{margin:0;height:100%;background:#f5f3ee;overflow:hidden}iframe{position:fixed;inset:0;width:100%;height:100%;border:0;display:none}iframe.on{display:block}</style>
</head>
<body>
<iframe id="f_cs" title="FACS česky"></iframe>
<iframe id="f_en" title="FACS English"></iframe>
<script>
/* Obě verze jsou tu celé a beze změny; klik na vlaječku jen přepne, která je vidět. */
const PAGES={cs:'''+js(cz)+''',en:'''+js(en)+'''};
function hook(lang){
  const f=document.getElementById('f_'+lang);
  f.addEventListener('load',()=>{
    const d=f.contentDocument; if(!d) return;
    if(f.classList.contains('on')) document.title=d.title;
    d.addEventListener('click',e=>{
      const a=e.target.closest&&e.target.closest('a[href]'); if(!a) return;
      const h=a.getAttribute('href');
      if(/flyerscze\\.github\\.io\\/FACS\\/en\\/?$/i.test(h)){e.preventDefault();show('en');}
      else if(/flyerscze\\.github\\.io\\/FACS\\/?$/i.test(h)){e.preventDefault();show('cs');}
    },true);
  });
}
function show(lang){
  const f=document.getElementById('f_'+lang);
  if(!f.srcdoc) f.srcdoc=PAGES[lang];
  document.querySelectorAll('iframe').forEach(x=>x.classList.toggle('on',x===f));
  document.documentElement.lang=lang;
  try{ if(f.contentDocument&&f.contentDocument.title) document.title=f.contentDocument.title; }catch(e){}
  try{localStorage.setItem('facs-lang',lang);}catch(e){}
}
hook('cs'); hook('en');
let start='cs'; try{ if(localStorage.getItem('facs-lang')==='en') start='en'; }catch(e){}
show(start);
</script>
</body>
</html>
'''
open('/home/claude/combo/FACS.html','w',encoding='utf-8').write(html)
print(len(html.encode()))
