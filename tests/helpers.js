const fs = require("fs");
const path = require("path");
const { test: base, expect } = require("@playwright/test");

const KEY = "bass-swimbait-studio-v1";
const OSC_DIR = path.join(__dirname, "node_modules", "openscad-wasm");
const OSC_URL = "https://cdn.jsdelivr.net/npm/openscad-wasm@0.0.4/";

// Jeder Test schlägt fehl, wenn die Seite einen nicht abgefangenen Fehler wirft.
// Fremde Server werden nicht angesprochen; OpenSCAD kommt aus node_modules.
const test = base.extend({
  // WebGL ohne Grafikkarte ist sehr langsam. Ohne WebGL zeigt die App die gezeichnete
  // Ansicht; nur der 3D-Test schaltet es mit test.use({ webgl: true }) ein.
  webgl: [false, { option: true }],
  page: async ({ page, baseURL, webgl }, use) => {
    await page.addInitScript((webgl) => {
      if (!webgl) {
        const get = HTMLCanvasElement.prototype.getContext;
        HTMLCanvasElement.prototype.getContext = function (type, ...a) {
          return /webgl/.test(type) ? null : get.call(this, type, ...a);
        };
      }
      // Meldungen verschwinden nach 3,5 s; hier werden sie für expectMsg mitgeschrieben.
      window.__msgs = [];
      new MutationObserver((l) => {
        for (const m of l)
          if (m.target.id === "msg") for (const n of m.addedNodes) window.__msgs.push(n.textContent);
      }).observe(document, { childList: true, subtree: true });
    }, webgl);
    const errors = [];
    page.on("pageerror", (e) => errors.push(e.message));
    await page.route((u) => !u.href.startsWith(baseURL), (route) => {
      const url = route.request().url();
      if (!url.startsWith(OSC_URL)) return route.abort();
      return route.fulfill({
        path: path.join(OSC_DIR, url.slice(OSC_URL.length)),
        headers: { "access-control-allow-origin": "*" },
      });
    });
    await use(page);
    expect(errors, "Fehler in der Seite").toEqual([]);
  },
});

const click = (page, id) => page.evaluate((i) => document.getElementById(i).click(), id);
const saved = (page) => page.evaluate((k) => JSON.parse(localStorage.getItem(k) || "[]"), KEY);

// Der aktuelle Entwurf, wie ihn die Oberfläche selbst als Design-Code ausgibt.
const design = async (page) => {
  await click(page, "dopenb");
  const code = await page.evaluate(() => document.getElementById("code").value);
  await click(page, "dopenx");
  return JSON.parse(Buffer.from(code.replace("BSS1:", ""), "base64").toString("utf8"));
};

const importJSON = (page, data, name = "design.json") =>
  page.setInputFiles("#impfile", {
    name,
    mimeType: "application/json",
    buffer: Buffer.from(typeof data === "string" ? data : JSON.stringify(data)),
  });

const expectMsg = (page, text) =>
  expect.poll(() => page.evaluate(() => window.__msgs), { message: `Meldung „${text}“`, timeout: 20_000 })
    .toContainEqual(expect.stringContaining(text));

const readDownload = async (d) => fs.readFileSync(await d.path());

module.exports = { test, expect, KEY, click, saved, design, importJSON, expectMsg, readDownload };
