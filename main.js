// Ledgerly — Personal Finance (Electron main process)
// Launches the local, self-contained index.html app in a desktop window.
const { app, BrowserWindow, dialog, shell } = require("electron");
const path = require("path");

let autoUpdater = null;
try {
  ({ autoUpdater } = require("electron-updater"));
} catch (error) {
  console.warn("electron-updater is unavailable; automatic updates are disabled.", error);
}

function setupAutoUpdates(win) {
  if (!autoUpdater || !app.isPackaged) return;

  autoUpdater.autoDownload = true;
  autoUpdater.autoInstallOnAppQuit = true;
  autoUpdater.allowPrerelease = false;
  // Newer electron-updater versions require this callback. It prevents
  // update credentials/headers from being forwarded to other origins.
  autoUpdater.crossOriginHeaders = () => [];

  autoUpdater.on("error", (error) => {
    console.error("Automatic update failed:", error);
  });

  autoUpdater.on("update-downloaded", async (info) => {
    const { response } = await dialog.showMessageBox(win, {
      type: "info",
      buttons: ["Restart now", "Later"],
      defaultId: 0,
      cancelId: 1,
      title: "Ledgerly update ready",
      message: `Version ${info.version} has been downloaded.`,
      detail: "Restart Ledgerly to finish installing the update. Your finance data stays on this device."
    });

    if (response === 0) autoUpdater.quitAndInstall(false, true);
  });

  autoUpdater.checkForUpdatesAndNotify().catch((error) => {
    console.error("Automatic update check failed:", error);
  });
}

function createWindow() {
  const win = new BrowserWindow({
    width: 1320,
    height: 860,
    minWidth: 900,
    minHeight: 600,
    title: "Ledgerly — Personal Finance",
    backgroundColor: "#f3f5f8",
    autoHideMenuBar: true,
    icon: path.join(__dirname, "icon.png"),
    webPreferences: {
      preload: path.join(__dirname, "preload.js"),
      contextIsolation: true,
      nodeIntegration: false,
      sandbox: true
    }
  });

  // Open any external links in the system browser, not inside the app.
  win.webContents.setWindowOpenHandler(({ url }) => {
    if (url.startsWith("http://") || url.startsWith("https://")) {
      shell.openExternal(url);
      return { action: "deny" };
    }
    return { action: "allow" };
  });

  win.loadFile("index.html");
  return win;
}

app.whenReady().then(() => {
  const win = createWindow();
  setupAutoUpdates(win);
  app.on("activate", () => {
    if (BrowserWindow.getAllWindows().length === 0) createWindow();
  });
});

app.on("window-all-closed", () => {
  if (process.platform !== "darwin") app.quit();
});
