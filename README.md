# PARADOXICA Ltd. command-line tools

[Download the original twenty tools](https://github.com/PARADOXICALtd/homebrew-tap/releases/tag/tools-v0.0.1) · [binaria and paradoxicai update](https://github.com/PARADOXICALtd/homebrew-tap/releases/tag/binaria-v0.0.2) · [Pax Binaria](https://paradoxica.co.uk/pax/)

## Run a command

On a Mac with Homebrew, add this tap once. Trust the commands you want to run. For example, these two commands can coexist with the system archiver at `/bin/pax`.

```sh
brew tap paradoxicaltd/tap
brew trust --command paradoxicaltd/tap/dox paradoxicaltd/tap/pax
brew dox
brew pax
```

To install a standalone command, use its full Homebrew name. For a machine without Homebrew, the shell installer takes a single tool name, installs into `~/.local/bin` and refuses to replace an unrelated file.

```sh
brew install paradoxicaltd/tap/binaria
binaria --help
```

```sh
curl -fsSL https://github.com/PARADOXICALtd/homebrew-tap/releases/download/binaria-v0.0.2/install.sh | sh -s -- paxdox
```

The short installer for dox is also available on the company site.

```sh
curl -fsSL https://paradoxica.co.uk/dox/install | sh
```

## What they do

| Command | Use |
| --- | --- |
| `paxdox pax pax-binaria` | Find every matching executable on PATH in search order. |
| `paradoxicai context 32000 18000 4000` | Calculate how many more input tokens fit after reserving space for a reply. Use the updated Rust or JavaScript package. |
| [`binaria /bin/ls`](tools/binaria/README.md) | Identify a build by its file signature. [Pax Binaria](https://paradoxica.co.uk/pax/) is the Rust product that helps port native applications. |
| `paradoxica dox` | Look up a command and its package IDs offline. |
| `pdox --lines` | List each directory on PATH once. |
| `p555dox 555 755` | Read numeric Unix permissions as letters. |
| `paradoxica-cli` | List Homebrew install commands. |

The original standalone bottles, wheels and gems are starter builds, except for the Homebrew directory. For the working utilities use the Homebrew subcommands, shell installer, Rust or JavaScript packages as indicated above. Other names currently print version and publisher information.

## Install from GitHub

Bun accepts the same package archive as npm. Pick one method. Cargo can install from GitHub using the crate ID in the last column. Some spellings additionally install `dox`. When combining packages, select individual Cargo binaries or install into separate directories to avoid file conflicts.

```sh
npm install -g https://github.com/PARADOXICALtd/homebrew-tap/releases/download/tools-v0.0.1/paxdox-0.0.1.tgz
bun add -g https://github.com/PARADOXICALtd/homebrew-tap/releases/download/tools-v0.0.1/paxdox-0.0.1.tgz
cargo install --git https://github.com/PARADOXICALtd/homebrew-tap --tag tools-v0.0.1 --bin cargo-dox paradoxica-dox
cargo dox
```

## Names

The table gives the package IDs in this repository. GitHub and each registry have independent ownership. A tap command works after setup. Installing a command on a Mac does not register the name anywhere else. Check the relevant registry before installing by a bare name.

| Tool | Standalone command | npm and Bun | Cargo, PyPI and RubyGems |
| --- | --- | --- | --- |
| [binaria](tools/binaria/) | `binaria` | `binaria` | `binaria` |
| [dox](tools/dox/) | `dox` | `@paradoxicaltd/dox` | `paradoxica-dox` |
| [dox5](tools/dox5/) | `dox5` | `dox5` | `dox5` |
| [doxai](tools/doxai/) | `doxai` | `doxai` | `doxai` |
| [doxpax](tools/doxpax/) | `doxpax` | `doxpax` | `doxpax` |
| [p555](tools/p555/) | `p555` | `p555` | `p555` |
| [p555dox](tools/p555dox/) | `p555dox` | `p555dox` | `p555dox` |
| [p5dox](tools/p5dox/) | `p5dox` | `p5dox` | `p5dox` |
| [para](tools/para/) | `para` | `@paradoxicaltd/para` | `paradoxica-para` |
| [paraai](tools/paraai/) | `paraai` | `paraai` | `paraai` |
| [paradox](tools/paradox/) | `paradox` | `@paradoxicaltd/paradox` | `paradoxica-paradox` |
| [paradoxai](tools/paradoxai/) | `paradoxai` | `paradoxai` | `paradoxai` |
| [paradoxica](tools/paradoxica/) | `paradoxica` | `paradoxica` | `paradoxica` |
| [paradoxica-cli](tools/paradoxica-cli/) | `paradoxica-cli` | `paradoxica-cli` | `paradoxica-cli` |
| [paradoxicai](tools/paradoxicai/) | `paradoxicai` | `paradoxicai` | `paradoxicai` |
| [pax](tools/pax/) | `pax-binaria` | `@paradoxicaltd/pax` | `paradoxica-pax` |
| [paxai](tools/paxai/) | `paxai` | `paxai` | `paxai` |
| [paxbinaria](tools/paxbinaria/) | `paxbinaria` | `paxbinaria` | `paxbinaria` |
| [paxdox](tools/paxdox/) | `paxdox` | `paxdox` | `paxdox` |
| [pdox](tools/pdox/) | `pdox` | `pdox` | `pdox` |

## Updating a tool

Edit the implementations in `tools/NAME/` and the corresponding script in `shell/` when present. Keep the Homebrew source in sync when preparing a new bottle. To change the version across all package formats, run these commands from the repository root. The example assumes the current version of paxdox is 0.0.1.

```sh
bin/bump paxdox 0.0.2
bin/catalog
bin/make-installer
python3 tests/test_install.py
bin/check-names paxdox
```

Review the diff, commit the changes and push. For a Homebrew update, run `bin/ship brew paxdox` from the up-to-date main branch. People who have the tap can run `brew update` to refresh subcommands and `brew upgrade paradoxicaltd/tap/paxdox` to update the installed formula.

To build downloadable archives, install Python build, setuptools 77 or newer and wheel in a virtual environment, with npm and RubyGems on PATH. Run `bin/pack --out dist/release paxdox` from a clean checkout. Check the files before attaching them to a new GitHub release. Keep older tags and published files intact.

For registry updates, check ownership and publish a new version of the specific working tool. npm staging leaves final approval to a maintainer. Bun picks up an approved npm release automatically. Registry publication makes the corresponding package source public. Keep private product source out of these packages.

```sh
(cd tools/paxdox/cargo && cargo publish --dry-run)
(cd tools/paxdox/npm && npm pack --dry-run)
```

After review, `bin/ship cargo paxdox` publishes Rust. With a recent npm client, `(cd tools/paxdox/npm && npm stage publish)` stages JavaScript. Keep starter builds on GitHub until they have useful functionality.
