const { defineConfig } = require("@playwright/test");
const PORT = 8137;

module.exports = defineConfig({
  testDir: ".",
  fullyParallel: true,
  workers: process.env.CI ? 2 : 3,
  timeout: 90_000,
  forbidOnly: !!process.env.CI,
  reporter: "list",
  use: {
    baseURL: `http://127.0.0.1:${PORT}/`,
    viewport: { width: 1280, height: 800 },
    // Ohne Bewegung steht die Simulation still; das spart auf Rechnern ohne Grafikkarte viel Zeit.
    contextOptions: { reducedMotion: "reduce" },
    screenshot: "only-on-failure",
  },
  webServer: {
    command: `python3 -m http.server ${PORT} --bind 127.0.0.1 --directory ..`,
    url: `http://127.0.0.1:${PORT}/`,
    stdout: "ignore",
    stderr: "ignore",
  },
});
