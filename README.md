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

Node and Yarn run in Docker, nothing is installed on the host:

```sh
docker run --rm -it -u "$(id -u):$(id -g)" -v "$PWD:/w" -w /w -p 8000:8000 aljazmc/node-debian:26.15.0-20261217 bash
yarn install
yarn s:starter     # dev server on http://localhost:8000
yarn l:all         # lint and check the formatting
yarn lw:all        # write the fixes
yarn ct:all        # check the types
yarn b:all         # build every game into packages/<game>/dist/
```

## CI

The CI is local only, run from the root with `gh act --trust-project-actrc` ([act](https://github.com/nektos/act)), never on GitHub. It reads `.actrc`; act ignores its container options, which mount the volume, without `--trust-project-actrc`. `.actrc`, which runs `.github/act/ci.yml` in `aljazmc/node-debian`. It lints, checks the types, builds every game and copies each `dist/` into the `itch-monorepo-ci` Docker volume, under `build/<game>/`. Zip that folder and upload it to itch.io as an HTML5 game.

## License

[MIT](LICENSE)
