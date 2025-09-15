#!/bin/bash

cp -p /app/daf-extractor /tmp/
/tmp/daf-extractor < /dev/null
rm -f /tmp/daf-extractor

mv -t /app/extractions /tmp/* 2> /dev/null
exit 0
