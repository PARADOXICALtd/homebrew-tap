#!/usr/bin/env node
const args = process.argv.slice(2);
const usage = "Usage: paradoxicai context WINDOW USED REPLY\nAll three counts are in tokens. No model is called.";
if (args.length === 1 && ["--version", "-V"].includes(args[0])) {
  console.log("paradoxicai " + require("./package.json").version);
} else if (!args.length || (args.length === 1 && ["--help", "-h"].includes(args[0]))) {
  console.log(usage);
} else if (args.length === 4 && args[0] === "context" && Number(args[1]) > 0 &&
           args.slice(1).every(s => /^[0-9]+$/.test(s) && Number(s) <= 4294967295)) {
  const space = Number(args[1]) - Number(args[2]) - Number(args[3]);
  if (space < 0) {
    console.log("Over budget by " + -space + " tokens");
    process.exitCode = 1;
  } else {
    console.log("Available for input: " + space + " tokens");
  }
} else {
  console.error(usage);
  process.exitCode = 2;
}
