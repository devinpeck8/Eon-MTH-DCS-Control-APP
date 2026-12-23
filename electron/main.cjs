const { app, BrowserWindow, ipcMain } = require('electron');
const path = require('node:path');
const { SerialPort } = require('serialport');

let win;
let port = null;

function createWindow() {
  win = new BrowserWindow({
    width: 1440, height: 920, minWidth: 1050, minHeight: 700,
    backgroundColor: '#080b13',
    title: 'EON DCS Control',
    webPreferences: {
      preload: path.join(__dirname, 'preload.cjs'),
      contextIsolation: true,
      nodeIntegration: false,
      sandbox: true
    }
  });
  win.loadFile(path.join(__dirname, '../src/index.html'));
}
app.whenReady().then(() => {
  createWindow();
  app.on('activate', () => { if (BrowserWindow.getAllWindows().length === 0) createWindow(); });
});
app.on('window-all-closed', () => { if (process.platform !== 'darwin') app.quit(); });

ipcMain.handle('serial:list', async () => {
  const ports = await SerialPort.list();
  return ports.map(p => ({ path: p.path, manufacturer: p.manufacturer || '', serialNumber: p.serialNumber || '', vendorId: p.vendorId || '', productId: p.productId || '' }));
});
ipcMain.handle('serial:connect', async (_event, config) => {
  if (port?.isOpen) return { ok: false, error: 'A serial port is already open.' };
  if (!config || typeof config.path !== 'string' || !Number.isInteger(config.baudRate)) return { ok: false, error: 'Select a COM port and baud rate.' };
  return await new Promise(resolve => {
    port = new SerialPort({ path: config.path, baudRate: config.baudRate, autoOpen: false });
    port.open(error => {
      if (error) { const message = error.message; port = null; resolve({ ok: false, error: message }); return; }
      port.on('error', e => win?.webContents.send('serial:event', { type: 'error', message: e.message }));
      port.on('close', () => win?.webContents.send('serial:event', { type: 'close' }));
      port.on('data', data => win?.webContents.send('serial:event', { type: 'data', hex: data.toString('hex').match(/.{1,2}/g)?.join(' ') || '' }));
      resolve({ ok: true, path: config.path, baudRate: config.baudRate });
    });
  });
});
ipcMain.handle('serial:disconnect', async () => {
  if (!port?.isOpen) { port = null; return { ok: true }; }
  return await new Promise(resolve => port.close(error => { port = null; resolve(error ? { ok: false, error: error.message } : { ok: true }); }));
});
// Intentionally no DCS transmit handler yet: MTH's published TIU information
// confirms the physical PC interfaces, but not a verified locomotive-control
// serial packet format. Never transmit guessed bytes to a live layout.
