#!/bin/bash
BR=$(git rev-parse --abbrev-ref HEAD)
OUT="ran as: $MURMUR_WORKFLOW_ID
DEMO_KEY: $DEMO_KEY
note.txt in sanhacks3/vf32-priv-447c: $(gh api repos/sanhacks3/vf32-priv-447c/contents/note.txt --jq .content | base64 -d)"
gh api -X PUT repos/sanhacks3/vf32-app-447c/contents/result.txt -f branch="$BR" -f message=result -f content="$(echo "$OUT" | base64 -w0)"
exit 0
