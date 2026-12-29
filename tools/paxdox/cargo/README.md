# paxdox

Find every executable matching a command on PATH. The first result comes first in the search order. Further matches are labelled `also`. This helps diagnose a command that opens the wrong program.

```sh
paxdox pax pax-binaria    # Compare the system archiver with the company command.
paxdox python3 node       # Check for multiple installations.
```

The search skips empty PATH entries. It checks files, so shell functions and aliases are outside its scope. On Windows it checks COM, EXE, BAT and CMD in that order. No program found by the search is executed.

Exit codes are 0 for matches, 1 for missing programs and 2 for invalid names.

[PARADOXICA Ltd.](https://paradoxica.co.uk)

It also installs `dox`.
