# binaria

Identify build outputs by file signature without running them. This is a standalone utility from PARADOXICA Ltd.

```sh
binaria /bin/ls ./target/release/app
```

The first four bytes distinguish ELF, Mach-O, WebAssembly, scripts and DOS or Windows images. Some signatures overlap. For example, a Java class and a universal Mach-O can both start with CAFEBABE. The command reports that ambiguity and leaves unrecognised signatures as Unknown.

Directories and unreadable files return exit code 1. A recognised signature does not establish that a file is valid or safe to run.
