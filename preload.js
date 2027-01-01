// Ledgerly preload script.
// The app itself is intentionally dependency-free and runs entirely from
// index.html with localStorage for persistence. This bridge only exposes
// harmless platform info if the UI ever wants it.
const { contextBridge } = require("electron");

contextBridge.exposeInMainWorld("ledgerly", {
  platform: process.platform,
  versions: {
    electron: process.versions.electron,
    chrome: process.versions.chrome
  },
  isDesktop: true
});
