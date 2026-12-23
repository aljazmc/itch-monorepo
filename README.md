# itch-monorepo

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![itch.io: HTML5](https://img.shields.io/badge/itch.io-HTML5-fa5c5c?logo=itchdotio&logoColor=white)](https://itch.io/)
[![three.js: 0.187](https://img.shields.io/badge/three.js-0.187-black?logo=threedotjs)](https://threejs.org/)
[![TypeScript: 7](https://img.shields.io/badge/TypeScript-7-3178c6?logo=typescript&logoColor=white)](https://www.typescriptlang.org/)
[![CI: local, act](https://img.shields.io/badge/CI-local%2C%20act-6b4fbb?logo=githubactions&logoColor=white)](#continuous-integration)

A monorepo of browser games for [itch.io](https://itch.io/). Each game is a Yarn 4 workspace in `packages/`, built with esbuild into a folder that itch.io serves as an HTML5 game.

| Package                     | Game                                                                 |
| --------------------------- | -------------------------------------------------------------------- |
| [starter](packages/starter) | Two spinning boxes in React Three Fiber; the template for new games. |

## Tests

The tests run with Node's test runner, `node --test`, which runs TypeScript as it is. `tests/` holds the universal tests, which every game passes; it is not a package. `packages/<game>/tests/` holds the game's own tests, which are not part of its build. Each game has a root script `t:<game>` that runs both, and `t:all` runs every test.

## Usage

Node and Yarn run in Docker, in [`aljazmc/node-debian`](https://hub.docker.com/r/aljazmc/node-debian), the same image the CI uses, so nothing needs to be installed on the host:

```sh
./project.sh install          # install the dependencies
./project.sh serve starter    # start a dev server on http://localhost:8000, until Ctrl-C
./project.sh test starter     # run the universal tests and the game's own tests
./project.sh check [name]     # lint, check the formatting and the types, and test and build every game, or one
./project.sh fix              # apply the linter's and the formatter's fixes
./project.sh build            # build every game into packages/<game>/dist/
./project.sh yarn <args>      # run any Yarn command, e.g. ./project.sh yarn b:starter
./project.sh clean [-n]       # remove the dependencies and the builds (-n only lists them)
./project.sh shell            # open a shell in the container
```

`docker-compose.yml` runs every command as the host user on the repository, so the files it writes belong to that user, and keeps the dependencies in `.yarn/cache`. The image is pinned by tag and digest. To serve on another port, set `GAME_PORT`, for example `GAME_PORT=8001 ./project.sh serve starter`. A new game needs its own `s:<game>` script in the root `package.json`, following `s:starter`.

`clean` removes only files that git ignores and does not track, so it never touches a committed file or a secret. It works from any directory and prints nothing unless something fails.

## Continuous integration

The CI runs locally only, with [act](https://github.com/nektos/act):

```sh
gh act --trust-project-actrc
```

act reads `.actrc`, which runs `.github/act/ci.yml` in `aljazmc/node-debian`. Without `--trust-project-actrc`, act ignores the container options in `.actrc`, which mount the output volume. The workflow lints, checks the types, builds every game, and copies each `dist/` folder to the `itch-monorepo-ci` Docker volume, under `build/<game>/`. The release workflow publishes the games to itch.io, as described under [Releases](#releases).

## Naming conventions

A game's folder, `packages/<game>`, is named in kebab case and is the workspace `@aljazmc/<game>`; its address on itch.io is `<user>.itch.io/<game>`, and the `version` in its `package.json` is a semantic version. A release is tagged `<game>-v<version>`, and its file is `<game>-<version>.zip`, the `dist/` folder: for example, `starter-v0.0.0` and `starter-0.0.0.zip`.

## Releases

Each game is a package of its own: it is tested, versioned and released independently, while the tooling at the root is shared. `.github/packages.sh` defines the packages, the folders of `packages/`, versioned by their `package.json`, for the local CI and the release workflow alike:

```sh
.github/packages.sh list                 # the packages
.github/packages.sh tag starter          # the release tag of one, starter-v0.0.0
.github/packages.sh unreleased           # the packages whose version has no release yet
```

`.github/workflows/publish.yml` releases on every push to `main`: each package whose version has no tag `<package>-v<version>` yet is linted, type-checked and built, released on GitHub with that tag, its `dist/` as a `.zip`, and the commits since its previous release as notes, and pushed to itch.io as an HTML5 game with [butler](https://itch.io/docs/butler/). Raising a package's version is therefore what releases it; a package that changed without a new version only produces a warning. A failed job can be rerun, as it keeps the release of its first run. To run the same checks locally, before raising a version or at any other time, use `./project.sh check`, or `./project.sh check <package>` for one package.

The workflow stays commented out until there is something to release, except for its `lint` job, which runs ShellCheck on every push to `main`. To enable it, remove the `# ` at the start of the remaining lines; the header of the file lists what has to be set up before the first run.

## GitHub workflows

`.github/workflows/` contains the equivalent workflows for GitHub, running on `ubuntu-latest`. They stay commented out until the accounts on the target sites are ready, except for these jobs:

- `scripts` in `ci.yml`, which runs Ruff and ShellCheck on every push and pull request;
- `lint` in `publish.yml`, which runs ShellCheck on every push to `main`;
- `lint` in `updates.yml`, which runs ShellCheck every Monday.

Once enabled, `ci.yml` lints, checks the types and builds on every push and pull request; `updates.yml` checks every Monday for vulnerable and outdated dependencies; and `publish.yml` releases the games, as described under [Releases](#releases). The header of each file lists what has to be set up first.

## License

Released under the [MIT License](LICENSE).
