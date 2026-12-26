const zlib = require("zlib");
const { test, expect, design, click, expectMsg } = require("./helpers");

const pack = (o) => zlib.deflateRawSync(JSON.stringify(o)).toString("base64url");

test("Geteilter Link öffnet denselben Entwurf", async ({ page, context }) => {
  await context.grantPermissions(["clipboard-read", "clipboard-write"]);
  await page.goto("/");
  await page.fill("#nm", "Geteilt");
  const before = await design(page);
  await click(page, "share");
  await expectMsg(page, "Link copied");
  const link = await page.evaluate(() => navigator.clipboard.readText());
  await page.evaluate(() => localStorage.clear());
  await page.goto("about:blank");
  await page.goto(link);
  await expectMsg(page, "Geteilt opened");
  expect(await design(page)).toEqual(before);
});

test("Geteilter Link begrenzt Werte", async ({ page }) => {
  await page.goto("/#d=" + pack({ name: "Fremd", len: 99999, joints: 50 }));
  await expectMsg(page, "Fremd opened");
  const d = await design(page);
  for (const [k, v] of Object.entries(d)) expect(v, k).not.toBeNull();
  expect(d.len).toBe(305);
  expect([0, 1, 2, 3, 4]).toContain(Number(d.joints));
});

test("Beschädigter Link wird gemeldet", async ({ page }) => {
  await page.goto("/#d=kaputt");
  await expectMsg(page, "damaged");
});
