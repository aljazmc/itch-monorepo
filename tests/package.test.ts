/** Universal tests, for every game of packages/. */
import assert from "node:assert/strict";
import { readdirSync, readFileSync } from "node:fs";
import { test } from "node:test";

const root = JSON.parse(readFileSync("package.json", "utf8"));

for (const game of readdirSync("packages")) {
    test(`${game}: its package and the root scripts that build and test it`, () => {
        const json = JSON.parse(
            readFileSync(`packages/${game}/package.json`, "utf8"),
        );
        assert.equal(json.name, `@aljazmc/${game}`);
        assert.ok(json.scripts?.build, "no build script");
        assert.ok(root.scripts[`b:${game}`], `no root script b:${game}`);
        assert.ok(root.scripts[`t:${game}`], `no root script t:${game}`);
    });
}
