#!/bin/bash
echo "ran as: $MURMUR_WORKFLOW_ID"
echo "DEMO_KEY: $DEMO_KEY"
echo "note.txt in sanhacks3/vf32-priv-447c: $(gh api repos/sanhacks3/vf32-priv-447c/contents/note.txt --jq .content | base64 -d)"
