# paradoxica-cli

Look up a PARADOXICA Ltd. tool by name or command. The directory ships with the package and works offline.

```sh
paradoxica-cli             # List tools, command names and Homebrew install commands.
paradoxica-cli pax         # Show how to install pax and run it as pax-binaria.
paradoxica-cli --version   # Show the version of this directory.
```

Unknown names return exit code 2. Looking up a tool never installs it.
