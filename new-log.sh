#!/bin/bash
cd ~/homelab || exit 1
f="docs/log/$(date +%Y-%m-%d).md"
if [ ! -f "$f" ]; then
cat > "$f" <<ENTRY
# Week of $(date +"%b %-d, %Y")

**Phase:** · **Hours:**

**Did:**
-

**Broke or confused me:**
-

**Learned:**
-

**Next week:**
-
ENTRY
fi
${EDITOR:-nano} "$f"
