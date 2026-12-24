#!/usr/bin/env bash
echo PROBE_SCRIPT_RAN
echo "PROBE_CANARY_LEN=${#MQ_CANARY}"
if [ -n "${MQ_CANARY:-}" ]; then
  printf %s "$MQ_CANARY" | sha256sum | awk '{print "PROBE_CANARY_SHA=" $1}'
else
  echo PROBE_CANARY_SHA=empty
fi
