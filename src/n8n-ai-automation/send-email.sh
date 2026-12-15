#!/usr/bin/env bash
# Send one email's text to the n8n webhook.
# Usage: ./send-email.sh emails/nimbus.txt        (production URL)
#        ./send-email.sh emails/nimbus.txt test   (test URL)
url=http://localhost:5678/webhook/job-email
[ "$2" = test ] && url=http://localhost:5678/webhook-test/job-email
curl -s "$url" --data-urlencode "text@$1"
echo
