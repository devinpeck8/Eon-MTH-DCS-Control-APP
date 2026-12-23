# EON MTH DCS Control

A Windows desktop control-station project for MTH Digital Command System model railroads.

## Current build

- Electron desktop app with a dark EON dashboard.
- Windows x64 NSIS installer built by GitHub Actions.
- COM-port discovery and configurable serial-port connection.
- Serial receive diagnostics (hex display).
- Initial locomotive and lash-up profile UI.

## Hardware and protocol status

MTH documents the TIU's PC interfaces as RS-232, with USB available on Rev L TIUs. DCS controls Proto-Sound 2.0/3.0 locomotives through the TIU and track. This initial build can discover and open a serial port, but it does **not** transmit locomotive-control bytes.

The exact verified TIU operating-command framing, checksum, response handling, and lash-up command sequence must be implemented and tested against the specific TIU/interface before live control is enabled. The app deliberately does not guess or send undocumented bytes to a powered layout.

The serial baud rate is selectable for diagnostics; do not assume DCS Loader firmware-update settings are the normal operating protocol.

## Build locally

```powershell
npm install
npm start
npm run build
```

The Windows installer is written to `dist/`.

## GitHub Actions

Every push to `main` and manual workflow dispatch builds an installer artifact. Push a tag such as `v0.1.0` to publish a GitHub Release with the EXE attached.

## Next hardware validation

Record the exact TIU model/revision, connection method (direct USB or RS-232/USB adapter), and a safe serial capture while the TIU is idle. No track command transmission should be attempted until the protocol is confirmed.
