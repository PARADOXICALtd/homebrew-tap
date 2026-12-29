# binaria

[Pax Binaria](https://paradoxica.co.uk/pax/) is written in Rust. It helps developers port an application between macOS, Windows and Linux. It reads the source, identifies platform-specific code and carries the original tests across so developers can check the new build against the original.

The public `binaria` command answers one question about a build. What kind of file did it produce? It reads the first four bytes of each file without running it. The full porting engine is a separate part of Pax Binaria.

```sh
binaria ./target/release/app ./dist/app.wasm
```

For example, a Linux build and a WebAssembly build might give you this output.

```text
./target/release/app  ELF
./dist/app.wasm  WebAssembly
```

The command recognises ELF, Mach-O, WebAssembly, scripts and DOS or Windows images. A universal Mach-O file and a Java class can both start with CAFEBABE. The command reports both possibilities. Unrecognised signatures appear as `Unknown`. Directories and unreadable files return exit code 1.

A signature identifies a possible file format. It cannot establish that a file is safe to run.

[Explore Pax Binaria](https://paradoxica.co.uk/pax/) · [PARADOXICA Ltd.](https://paradoxica.co.uk/)
