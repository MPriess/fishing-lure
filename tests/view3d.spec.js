const { test, expect } = require("./helpers");

test.use({ webgl: true });

test("3D-Ansicht zeichnet den Köder", async ({ page }) => {
  await page.goto("/");
  await page.getByRole("button", { name: "3D", exact: true }).click();
  await expect(page.locator("#v3d")).toBeVisible();
  // Bildschirmfoto statt Puffer: der WebGL-Puffer ist nach dem Zeichnen leer.
  await expect.poll(async () => {
    const png = await page.locator("#v3d").screenshot();
    return page.evaluate(async (src) => {
      const img = new Image();
      img.src = src;
      await img.decode();
      const c = document.createElement("canvas");
      c.width = img.width; c.height = img.height;
      const x = c.getContext("2d");
      x.drawImage(img, 0, 0);
      const p = x.getImageData(0, 0, c.width, c.height).data;
      let n = 0;
      for (let i = 0; i < p.length; i += 4) if (p[i] > 60 && p[i] < 190) n++;
      return n / (p.length / 4);
    }, "data:image/png;base64," + png.toString("base64"));
  }, { timeout: 40_000 }).toBeGreaterThan(0.05);
});
