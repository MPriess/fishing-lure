const { test, expect, KEY, click, saved, design, importJSON, readDownload, expectMsg } = require("./helpers");

test.beforeEach(({ page }) => page.goto("/"));

test("Speichern behält alle Entwürfe, auch über 24", async ({ page }) => {
  const d = await design(page);
  await page.evaluate(([k, d]) => localStorage.setItem(k, JSON.stringify(
    Array.from({ length: 24 }, (_, i) => ({ ...d, name: "Alt " + i })))), [KEY, d]);
  await click(page, "save");
  const names = (await saved(page)).map((x) => x.name);
  expect(names).toHaveLength(25);
  expect(names[0]).toBe(d.name);
  expect(names).toContain("Alt 23");
  await page.click("#dopenb");
  await expect(page.locator("#saved .card")).toHaveCount(25);
});

test("Gleicher Name ersetzt den gespeicherten Entwurf", async ({ page }) => {
  await click(page, "save");
  await click(page, "save");
  expect(await saved(page)).toHaveLength(1);
});

test("Voller Speicher wird gemeldet, vorhandene Entwürfe bleiben", async ({ page }) => {
  await click(page, "save");
  const before = await saved(page);
  await page.fill("#nm", "Zu viel");
  await page.evaluate(() => {
    Storage.prototype.setItem = () => { throw new DOMException("voll", "QuotaExceededError"); };
  });
  await click(page, "save");
  await expectMsg(page, "Not saved");
  await importJSON(page, before[0]);
  await expectMsg(page, "Not imported");
  expect(await saved(page)).toEqual(before);
});

test("Vorschaubild gespeicherter Entwürfe wird gezeichnet", async ({ page }) => {
  await click(page, "save");
  await page.click("#dopenb");
  await expect.poll(() => page.locator("#saved canvas").first().evaluate((c) =>
    c.getContext("2d").getImageData(0, 0, c.width, c.height).data.some((v, i) => i % 4 === 0 && v > 0 && v < 200),
  )).toBe(true);
});

test("Import begrenzt Werte außerhalb des erlaubten Bereichs", async ({ page }) => {
  const d = await design(page);
  await importJSON(page, { ...d, name: "Kaputt", len: 99999, joints: 50, hr: "abc", fremd: 1 });
  await expectMsg(page, "Kaputt imported");
  const now = await design(page);
  expect(now.len).toBe(305);
  expect([0, 1, 2, 3, 4]).toContain(Number(now.joints));
  expect(typeof now.hr).toBe("number");
  const [s] = await saved(page);
  expect(s.len).toBe(305);
  expect(s).not.toHaveProperty("fremd");
});

test("Import ergänzt fehlende Felder", async ({ page }) => {
  await importJSON(page, { len: 180 });
  await expectMsg(page, "imported");
  const [s] = await saved(page);
  expect(s.name).toBe("");
  for (const [k, v] of Object.entries(s)) expect(v, k).not.toBeNull();
  await page.click("#dopenb");
  await expect(page.locator("#saved .card")).toHaveCount(1);
});

test("Import überspringt unbrauchbare Einträge", async ({ page }) => {
  const d = await design(page);
  await importJSON(page, { designs: [null, 5, { len: -1 }, { ...d, name: "A" }, { ...d, name: "B" }] });
  await expectMsg(page, "2 designs imported");
  expect((await saved(page)).map((x) => x.name).sort()).toEqual(["A", "B"]);
});

for (const [label, text] of [["kein JSON", "hallo"], ["leere Liste", "[]"], ["fremdes JSON", '{"a":1}']])
  test(`Import lehnt ab: ${label}`, async ({ page }) => {
    await importJSON(page, text);
    await expectMsg(page, "not a design backup");
    expect(await saved(page)).toEqual([]);
  });

test("Export aller Entwürfe lässt sich unverändert importieren", async ({ page }) => {
  await click(page, "save");
  await page.fill("#nm", "Zweiter");
  await click(page, "save");
  const before = await saved(page);
  const [dl] = await Promise.all([page.waitForEvent("download"), click(page, "expsaved")]);
  const file = (await readDownload(dl)).toString();
  await page.evaluate((k) => localStorage.removeItem(k), KEY);
  await importJSON(page, file);
  await expectMsg(page, "2 designs imported");
  const sort = (l) => l.sort((a, b) => a.name.localeCompare(b.name));
  expect(sort(await saved(page))).toEqual(sort(before));
});
