#!/usr/bin/env node
const path = require("node:path");
const args = process.argv.slice(2);
if (args.length === 1 && ["--version", "-V"].includes(args[0])) {
  console.log("pdox " + require("./package.json").version);
} else if (args.length === 1 && ["--help", "-h"].includes(args[0])) {
  console.log("Usage: pdox [--lines]\nPrint PATH once per directory, preserving the first occurrence.");
} else if (!args.length || (args.length === 1 && args[0] === "--lines")) {
  const dirs = (process.env.PATH || "").split(path.delimiter).filter(Boolean);
  console.log(Array.from(new Set(dirs)).join(args.length ? "\n" : path.delimiter));
} else {
  console.error("Usage: pdox [--lines]");
  process.exitCode = 2;
}
