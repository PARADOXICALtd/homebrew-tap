#!/usr/bin/env node
const { readFileSync } = require("node:fs");
const { join } = require("node:path");
const usage = "Usage: paradoxica-cli [tool]";
if (process.argv.length > 3) {
  console.error(usage);
  process.exit(2);
}
console.log("paradoxica-cli " + require("./package.json").version);
const name = process.argv[2];
if (name === "-V" || name === "--version") process.exit(0);
if (name === "-h" || name === "--help") {
  console.log(usage);
  process.exit(0);
}
const lines = readFileSync(join(__dirname, "tools.txt"), "utf8").trimEnd().split("\n");
const rows = lines.filter(row => !name || row.split(/\s+/, 2).includes(name));
if (!rows.length) process.exit(2);
console.log(rows.join("\n"));
