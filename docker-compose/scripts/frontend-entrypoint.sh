#!/bin/bash
set -e

node -e '
const fs = require("fs");
const path = require("path");
function walk(d) {
  for (const e of fs.readdirSync(d, { withFileTypes: true })) {
    const p = path.join(d, e.name);
    if (e.isDirectory()) walk(p);
    else if (p.endsWith(".js")) {
      let s = fs.readFileSync(p, "utf8");
      let changed = false;

      const oldTitle = "\"/\":\"%network_name% blockchain explorer - View %network_name% stats\"";
      const newTitle = "\"/\":\"Ozone Scan - Block Explorer of Ozone Chain\"";
      if (s.includes(oldTitle)) {
        s = s.replaceAll(oldTitle, newTitle);
        changed = true;
      }

      if (s.includes("heroBanner") && s.includes("chain.name")) {
        const updated = s
          .replaceAll("chain.name, \" explorer\"", "chain.name, \" Explorer\"")
          .replaceAll("chain.name,\" explorer\"", "chain.name,\" Explorer\"")
          .replaceAll("chain.name} explorer`", "chain.name} Explorer`")
          .replaceAll("chain.name,\" blockchain explorer\"", "chain.name,\" Blockchain Explorer\"")
          .replaceAll("chain.name} blockchain explorer`", "chain.name} Blockchain Explorer`");
        if (updated !== s) {
          s = updated;
          changed = true;
        }
      }

      if (changed) {
        fs.writeFileSync(p, s);
        console.log("Applied Ozone Scan title/heading overrides in", p);
      }
    }
  }
}
walk("/app/.next");
'

exec ./entrypoint.sh "$@"
