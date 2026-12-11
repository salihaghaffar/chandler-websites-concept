#!/bin/sh
# Copies the current prototype into this repo and removes tool-specific tags.
SRC="$HOME/Desktop/Sthenos 2026/07 GovCon & Proposals/Proposals/Chandler-EcoDev-Tourism-Websites-ED7-918-5161/_workspace/prototype/index.html"
python3 -I - "$SRC" index.html <<'PY'
import re,sys
t=open(sys.argv[1]).read()
t=re.sub(r'\s*<meta name="claude:[^>]*>','',t)
open(sys.argv[2],'w').write(t)
PY
grep -i -c -E "claude|anthropic" index.html
