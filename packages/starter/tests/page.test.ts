/** The tests of starter. */
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { test } from "node:test";

const page = readFileSync("packages/starter/src/index.html", "utf8");

test("the page loads the script and the styles of the build", () => {
    assert.match(page, /<script type="module" src="index\.js"><\/script>/);
    assert.match(page, /<link rel="stylesheet" href="index\.css">/);
});

test("the page has the element the script renders into", () => {
    assert.match(page, /<div id="root"><\/div>/);
});
