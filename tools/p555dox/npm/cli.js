#!/usr/bin/env node
const args = process.argv.slice(2);
const usage = "Usage: p555dox 555 [644 755 ...]";
if (args.length === 1 && ["--version", "-V"].includes(args[0])) {
  console.log("p555dox " + require("./package.json").version);
} else if (!args.length || (args.length === 1 && ["--help", "-h"].includes(args[0]))) {
  console.log(usage);
} else if (!args.every(arg => /^[0-7]{3,4}$/.test(arg))) {
  console.error(usage);
  process.exitCode = 2;
} else {
  for (const arg of args) {
    const mode = parseInt(arg, 8);
    const flags = Array.from("rwxrwxrwx", (char, i) => mode & (1 << (8 - i)) ? char : "-");
    for (const [bit, pos, special] of [[0o4000, 2, "s"], [0o2000, 5, "s"], [0o1000, 8, "t"]]) {
      if (mode & bit) flags[pos] = flags[pos] === "x" ? special : special.toUpperCase();
    }
    console.log(arg + "  " + flags.join(""));
  }
}
