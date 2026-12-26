const { test, expect, click, design, saved, importJSON, expectMsg } = require("./helpers");

// Auf mehrere Tests verteilt, damit sie nebeneinander laufen.
const PARTS = 6;
for (let part = 0; part < PARTS; part++)
  test(`Alle Modelle laden und überstehen den Import, Teil ${part + 1}/${PARTS}`, async ({ page }) => {
    await page.goto("/");
    const names = await page.locator("#presets .card .t").allTextContents();
    expect(names).toHaveLength(57);
    for (let i = part; i < names.length; i += PARTS)
      await test.step(names[i], async () => {
        await page.evaluate((i) => document.querySelectorAll("#presets .card")[i].click(), i);
        await expectMsg(page, names[i] + " loaded");
        // Zwei Bilder abwarten: dann sind Zeichnung und Kennwerte neu gerechnet.
        await page.evaluate(() => new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(r))));
        const d = await design(page);
        expect(d.name).toBe(names[i]);
        const text = await page.evaluate(() =>
          ["specs", "clist"].map((id) => document.getElementById(id).textContent).join(" ") +
          document.getElementById("scad").value);
        expect(text.length).toBeGreaterThan(1000);
        expect(text).not.toMatch(/\bNaN\b|\bundefined\b|\bInfinity\b/);
        await importJSON(page, d);
        await expectMsg(page, names[i] + " imported");
        expect((await saved(page))[0]).toEqual(d);
      });
  });

test("Zufallsentwürfe liefern gültige Werte", async ({ page }) => {
  await page.goto("/");
  for (let i = 0; i < 15; i++) {
    await click(page, "dice");
    await page.evaluate(() => new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(r))));
    const d = await design(page);
    const text = await page.locator("#specs").textContent() + await page.locator("#scad").inputValue();
    expect(text, JSON.stringify(d)).not.toMatch(/\bNaN\b|\bundefined\b|\bInfinity\b/);
  }
});
