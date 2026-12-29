#!/usr/bin/env node
const fs = require("node:fs");
const args = process.argv.slice(2);
if (args.length === 1 && ["--version", "-V"].includes(args[0])) {
  console.log("binaria " + require("./package.json").version);
  process.exit(0);
}
if (!args.length || ["--help", "-h"].includes(args[0])) {
  console.log("Usage: binaria FILE ...\nIdentify build outputs by file signature without running them.\nPax Binaria helps port apps between macOS, Windows and Linux.\nhttps://paradoxica.co.uk/pax/");
  process.exit(0);
}
const formats = new Map([
  ["7f454c46", "ELF"], ["0061736d", "WebAssembly"],
  ["feedface", "Mach-O 32"], ["cefaedfe", "Mach-O 32"],
  ["feedfacf", "Mach-O 64"], ["cffaedfe", "Mach-O 64"],
  ["cafebabe", "Universal Mach-O or Java class"],
  ["bebafeca", "Universal Mach-O"], ["cafebabf", "Universal Mach-O"],
  ["bfbafeca", "Universal Mach-O"], ["4d5a", "DOS or Windows image"], ["2321", "Script"]
]);
for (const file of args) {
  let fd;
  try {
    if (!fs.statSync(file).isFile()) throw new Error("Expected a regular file");
    fd = fs.openSync(file, "r");
    const buf = Buffer.alloc(4);
    const key = buf.subarray(0, fs.readSync(fd, buf, 0, 4, 0)).toString("hex");
    console.log(file + "  " + (formats.get(key) || formats.get(key.slice(0, 4)) || "Unknown"));
  } catch {
    console.error(file + "  unreadable");
    process.exitCode = 1;
  } finally {
    if (fd !== undefined) fs.closeSync(fd);
  }
}
