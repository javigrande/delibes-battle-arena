from pathlib import Path
import shutil,re
u=Path('upstream'); content=u/'content'
shutil.copytree('game/chars',content/'chars',dirs_exist_ok=True)
# Preserve upstream roster and stage settings, add our characters first.
p=content/'data/select.def'
if not p.exists():
 p.parent.mkdir(parents=True,exist_ok=True); shutil.copyfile(u/'engine/data/select.def',p)
s=p.read_text(encoding='utf-8-sig'); pattern=r'(?im)^\s*\[Characters\][ \t]*\r?$'
assert re.search(pattern,s), 'Missing Characters section'
s=re.sub(pattern,lambda m:m.group(0)+'\nMortadelo/Mortadelo.def\nFilemon/Filemon.def\nVegetaSSJ2/Vegeta_Majin.def',s,count=1)
p.write_text(s,encoding='utf-8')
print('Roster updated:',p)
