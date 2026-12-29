# PARADOXICA command-line tools

Early releases from [PARADOXICA Ltd](https://paradoxica.co.uk). Each prints its version and where to find us.

`dox` in one line, on Mac or Linux: `curl -fsSL https://paradoxica.co.uk/dox/install | sh`

Homebrew: `brew install paradoxicaltd/tap/NAME`

| Name | Command | npm and bun | crates.io, PyPI, RubyGems |
| --- | --- | --- | --- |
| binaria | `binaria` | `binaria` | `binaria` |
| dox | `dox` | `@paradoxicaltd/dox` | `paradoxica-dox` |
| doxai | `doxai` | `doxai` | `doxai` |
| p555dox | `p555dox` | `p555dox` | `p555dox` |
| p55dox | `p55dox` | `p55dox` | `p55dox` |
| p5dox | `p5dox` | `p5dox` | `p5dox` |
| para | `para` | `@paradoxicaltd/para` | `paradoxica-para` |
| paradox | `paradox` | `@paradoxicaltd/paradox` | `paradoxica-paradox` |
| paradoxica | `paradoxica` | `paradoxica` | `paradoxica` |
| paradoxicai | `paradoxicai` | `paradoxicai` | `paradoxicai` |
| pax | `pax-binaria` | `@paradoxicaltd/pax` | `paradoxica-pax` |
| paxdox | `paxdox` | `paxdox` | `paxdox` |
| pdox | `pdox` | `pdox` | `pdox` |

The last two columns are the names used in each place; a name works there once that package is published.

## Updating a tool

1. Change its code in `tools/NAME/` (`npm`, `cargo`, `python`, `ruby`, `brew`).
2. `bin/bump NAME 0.0.2`
3. Commit and push.
4. `bin/ship brew NAME`, then the same with `npm`, `cargo`, `pypi` and `gem`.

`bin/ship npm` with no name ships every tool whose version isn't up yet. A published version can never be replaced, only followed by a higher one.
`bin/new NAME` starts another tool; add `--taken` if someone else has the plain name.
