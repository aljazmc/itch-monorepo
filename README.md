# itch-monorepo

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![itch.io: HTML5](https://img.shields.io/badge/itch.io-HTML5-fa5c5c?logo=itchdotio&logoColor=white)](https://itch.io/)
[![three.js: 0.187](https://img.shields.io/badge/three.js-0.187-black?logo=threedotjs)](https://threejs.org/)
[![TypeScript: 7](https://img.shields.io/badge/TypeScript-7-3178c6?logo=typescript&logoColor=white)](https://www.typescriptlang.org/)
[![CI: local, act](https://img.shields.io/badge/CI-local%2C%20act-6b4fbb?logo=githubactions&logoColor=white)](#ci)

Browser games for [itch.io](https://itch.io/), one Yarn 4 workspace a game in `packages/`, built with esbuild into a folder that itch.io serves as an HTML5 game.

| Package                     | Game                                                                 |
| --------------------------- | -------------------------------------------------------------------- |
| [starter](packages/starter) | Two spinning boxes in React Three Fiber, the template for new games. |

## Running things

Node and Yarn run in Docker, in [`aljazmc/node-debian`](https://hub.docker.com/r/aljazmc/node-debian), the image of the CI, nothing is installed on the host:

```sh
./project.sh install          # install the packages
./project.sh serve starter    # dev server on http://localhost:8000, until Ctrl-C
./project.sh check            # lint, check the formatting and the types
./project.sh fix              # write the fixes of the linter and the formatter
./project.sh build            # build every game into packages/<game>/dist/
./project.sh yarn <args>      # any yarn command, e.g. ./project.sh yarn b:starter
./project.sh clean [-n]       # remove the packages and the builds (-n only lists it)
./project.sh shell            # a shell in the container
```

`clean` removes only what git ignores and does not track, so never a committed file or a secret, works from whichever directory it is run, and prints nothing unless something fails.

`docker-compose.yml` runs them as the host user on the repository, and keeps the packages in `.yarn/cache`. `GAME_PORT=8001 ./project.sh serve starter` uses another port. A new game adds its `s:<game>` script to the root `package.json`, like `s:starter`.

## CI

The CI is local only, run from the root with `gh act --trust-project-actrc` ([act](https://github.com/nektos/act)), never on GitHub. It reads `.actrc`; act ignores its container options, which mount the volume, without `--trust-project-actrc`. `.actrc`, which runs `.github/act/ci.yml` in `aljazmc/node-debian`. It lints, checks the types, builds every game and copies each `dist/` into the `itch-monorepo-ci` Docker volume, under `build/<game>/`. Zip that folder and upload it to itch.io as an HTML5 game.

`.github/workflows/` has the same for GitHub, commented out until the accounts on the websites are ready, but for the job `scripts` of `ci.yml`, which already runs ruff and ShellCheck, and the jobs `lint` of `publish.yml` and `updates.yml`, ShellCheck, the first by hand before publishing, the second every Monday with the ShellCheck of the runner: `ci.yml` lints, checks the types and builds on every push and pull request, `updates.yml` checks every Monday for vulnerable and newer packages, and `publish.yml` publishes a game to itch.io with butler, by hand. The head of each file says what to set up first.

## License

[MIT](LICENSE)
