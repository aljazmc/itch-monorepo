# Starter

A minimal [React Three Fiber](https://r3f.docs.pmnd.rs/) scene, with two spinning boxes that light up when pointed at and grow when clicked, which also serves as the template for new games in itch-monorepo.

`yarn b:starter` bundles three.js and React into `dist/`, which runs without network access: compress it into a ZIP archive and upload it to itch.io.

## Creating a new game from the template

1. Copy `packages/starter` to `packages/<name>` and rename the package in its `package.json` to `@aljazmc/<name>`, giving it its own `description` and `repository.directory`.
2. Add `b:<name>`, `ct:<name>` and `s:<name>` scripts to the root `package.json`, and the package to the `references` of the root `tsconfig.json`.
