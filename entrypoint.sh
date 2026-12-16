#!/bin/sh
set -eu

node --input-type=module -e '
  import fs from "node:fs";
  const path = "/app/serverconfig.json";
  const cfg = JSON.parse(fs.readFileSync(path, "utf8"));
  if (process.env.AWS_BUCKET_NAME) {
    cfg.shareUrlPrefixes.s.bucket = process.env.AWS_BUCKET_NAME;
    if (process.env.AWS_REGION) {
      cfg.shareUrlPrefixes.s.region = process.env.AWS_REGION;
    }
  } else {
    delete cfg.shareUrlPrefixes;
    delete cfg.newShareUrlPrefix;
  }
  fs.writeFileSync(path, JSON.stringify(cfg, null, 2));
'

exec "$@"
