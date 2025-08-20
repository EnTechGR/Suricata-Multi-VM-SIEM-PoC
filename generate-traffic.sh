#!/bin/bash
while true; do
  curl -I https://www.google.com &> /dev/null
  curl -I https://www.youtube.com &> /dev/null
  curl -I https://www.facebook.com &> /dev/null
  dig www.reddit.com &> /dev/null
  sleep 5
done
