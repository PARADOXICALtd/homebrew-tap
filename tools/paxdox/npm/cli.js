#!/usr/bin/env node
// Never run the commands being inspected.
const fs = require("node:fs");
const path = require("node:path");
const names = process.argv.slice(2);
if (!names.length || ["--help", "-h", "--version", "-V"].includes(names[0])) {
  console.log("paxdox " + require("./package.json").version);
  if (!["--version", "-V"].includes(names[0])) {
    console.log("Usage: paxdox COMMAND ...\nList executable paths in search order and flag collisions.");
  }
  process.exit(0);
}
const dirs = (process.env.PATH || "").split(path.delimiter).filter(Boolean);
for (const name of names) {
  if (!name || name === "." || name === ".." || /[\\/:]/.test(name)) {
    console.error("Expected a command name without a path.");
    process.exit(2);
  }
  const suffixes = process.platform === "win32" && !path.extname(name)
    ? [".com", ".exe", ".bat", ".cmd"] : [""];
  const seen = new Set();
  for (const dir of dirs) {
    for (const suffix of suffixes) {
      const file = path.join(dir, name + suffix);
      if (seen.has(file)) continue;
      try {
        if (!fs.statSync(file).isFile()) continue;
        fs.accessSync(file, fs.constants.X_OK);
      } catch { continue; }
      console.log(name + (seen.size ? "  also  " : "  first  ") + file);
      seen.add(file);
    }
  }
  if (!seen.size) {
    console.log(name + "  missing");
    process.exitCode = 1;
  }
}
