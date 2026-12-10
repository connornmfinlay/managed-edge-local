#!/usr/bin/env bash
set -e
SITE=${SITE:-monitor}
if ! omd sites | grep -q "^${SITE} "; then
  omd create "${SITE}"
fi
omd start "${SITE}"
tail -F "/omd/sites/${SITE}/var/log/apache/access_log"
