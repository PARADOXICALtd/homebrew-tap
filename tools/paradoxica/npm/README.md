# paradoxica

Look up a command, its Homebrew install command and its package IDs across npm, Bun, Cargo, PyPI and RubyGems. This directory works offline. Package IDs describe the project layout. Check the registry before installing by name.

```sh
paradoxica                       # List the directory.
paradoxica pax                   # Look up pax and its command, pax-binaria.
paradoxica @paradoxicaltd/dox    # Look up a scoped package.
```

An unknown tool exits with code 2. No network requests or installations are made.

[PARADOXICA Ltd.](https://paradoxica.co.uk)
