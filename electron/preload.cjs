const { contextBridge, ipcRenderer } = require('electron');
contextBridge.exposeInMainWorld('eon', {
  listPorts: () => ipcRenderer.invoke('serial:list'),
  connect: config => ipcRenderer.invoke('serial:connect', config),
  disconnect: () => ipcRenderer.invoke('serial:disconnect'),
  onSerialEvent: callback => {
    const listener = (_event, payload) => callback(payload);
    ipcRenderer.on('serial:event', listener);
    return () => ipcRenderer.removeListener('serial:event', listener);
  }
});