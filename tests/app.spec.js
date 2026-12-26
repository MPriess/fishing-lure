const { test, expect, design, readDownload, expectMsg } = require("./helpers");

test("Tastenkürzel in der Hilfe gibt es wirklich", async ({ page }) => {
  await page.goto("/");
  await page.click('#menubar [data-m="3"]');
  await page.getByRole("menuitem", { name: "Keyboard shortcuts" }).click();
  await expectMsg(page, "Space play/pause");
  expect((await page.evaluate(() => window.__msgs)).join()).not.toContain("pin as B");
});

test("Rückgängig und Wiederholen", async ({ page }) => {
  await page.goto("/");
  const a = await design(page);
  await page.evaluate(() => document.querySelectorAll("#presets .card")[0].click());
  const b = await design(page);
  expect(b.name).not.toBe(a.name);
  await page.locator("body").press("Control+z");
  expect(await design(page)).toEqual(a);
  await page.locator("body").press("Control+y");
  expect(await design(page)).toEqual(b);
});

test("STL für den Drucker ist gültig und geschlossen", async ({ page }) => {
  await page.goto("/");
  await page.evaluate(() => window.openWiz(2));
  const [dl] = await Promise.all([page.waitForEvent("download"), page.click("#xwstl")]);
  const b = await readDownload(dl);
  const n = b.readUInt32LE(80);
  expect(n).toBeGreaterThan(1000);
  expect(b.length).toBe(84 + 50 * n);
  // Geschlossene Hülle: jede gerichtete Kante hat genauso viele Gegenkanten.
  const ids = new Map(), edges = new Map();
  let bad = 0;
  const id = (o) => {
    const k = b.toString("latin1", o, o + 12);
    if (!ids.has(k)) ids.set(k, ids.size);
    return ids.get(k);
  };
  for (let t = 0; t < n; t++) {
    const o = 84 + 50 * t;
    for (let j = 0; j < 9; j++) if (!Number.isFinite(b.readFloatLE(o + 12 + 4 * j))) bad++;
    const v = [id(o + 12), id(o + 24), id(o + 36)];
    for (let j = 0; j < 3; j++) {
      const p = v[j], q = v[(j + 1) % 3];
      if (p === q) continue;
      const k = p < q ? p * 1e7 + q : q * 1e7 + p;
      edges.set(k, (edges.get(k) || 0) + (p < q ? 1 : -1));
    }
  }
  expect(bad).toBe(0);
  expect([...edges.values()].filter((x) => x !== 0)).toHaveLength(0);
});

test("Handybreite ohne seitliches Scrollen", async ({ page }) => {
  await page.setViewportSize({ width: 390, height: 844 });
  await page.goto("/");
  expect(await page.evaluate(() => document.documentElement.scrollWidth - innerWidth)).toBeLessThanOrEqual(0);
});
