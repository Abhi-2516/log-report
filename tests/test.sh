#!/bin/bash

mkdir -p /logs/verifier

pytest /tests/test_outputs.py -rA
STATUS=$?

if [ "$STATUS" -eq 0 ]; then
    echo 1 > /logs/verifier/reward.txt
else
    echo 0 > /logs/verifier/reward.txt
fi

cat > /logs/verifier/ctrf.json <<EOF
{
  "results": {
    "summary": {
      "passed": $([ "$STATUS" -eq 0 ] && echo true || echo false)
    }
  }
}
EOF

exit $STATUS