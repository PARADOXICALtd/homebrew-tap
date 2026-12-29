#!/usr/bin/env node
const fs = require("node:fs");
const path = require("node:path");
const usage = "Usage: paradoxica [tool]";
if (process.argv.length > 3) {
  console.error(usage);
  process.exit(2);
}
console.log("paradoxica " + require("./package.json").version);
const query = process.argv[2];
if (["--version", "-V"].includes(query)) process.exit(0);
if (["--help", "-h"].includes(query)) {
  console.log(usage + "\nFind a tool by command or package ID. Nothing is installed.");
  process.exit(0);
}
const lines = fs.readFileSync(path.join(__dirname, "packages.txt"), "utf8").trimEnd().split("\n");
let found = false;
for (const line of lines) {
  const fields = line.split(" ");
  const [name, cmd, npm, cargo, python, gem] = fields;
  if (!query) {
    console.log(name.padEnd(18), cmd);
  } else if (fields.includes(query)) {
    found = true;
    console.log("Run        " + cmd + "\nHomebrew   brew install paradoxicaltd/tap/" + name);
    console.log("Package IDs (publication varies)\nnpm/Bun    " + npm + "\nCargo      " + cargo +
                "\nPyPI       " + python + "\nRubyGems   " + gem);
    console.log("https://github.com/PARADOXICALtd/homebrew-tap/tree/main/tools/" + name);
  }
}
if (query && !found) {
  console.error("Unknown tool. Run paradoxica to list the directory.");
  process.exitCode = 2;
}
