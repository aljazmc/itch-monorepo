# Starter

A minimal [React Three Fiber](https://r3f.docs.pmnd.rs/) scene, two spinning boxes that light up when pointed at and grow when clicked, and the template for new games of itch-monorepo.

`yarn b:starter` bundles three.js and React into `dist/`, which needs no network: zip it and upload it to itch.io.

## A new game from it

1. Copy `packages/starter` to `packages/<name>` and rename the package in its `package.json` to `@aljazmc/<name>`, with its own `description` and `repository.directory`.
2. Add `b:<name>`, `ct:<name>` and `s:<name>` scripts to the root `package.json`, and the package to the `references` of the root `tsconfig.json`.
