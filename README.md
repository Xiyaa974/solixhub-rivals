# SolixHub Rivals Premium — standalone build

Minified standalone build of the Rivals Premium menu (12,883,832 bytes).
No SolixHub license key, PolSec check, or loader session required.

## Loadstring

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Xiyaa974/solixhub-rivals/main/SolixHub-Rivals.lua"))()
```

Run inside Rivals in your executor.

## How it works

- Loader checks key. Payload does not.
- Read loader. See key check. PolSec SDK.
- Get readable payload. Public dump. Devirtualized. Stubs = bugs.
- Find loader deps. `fetch_cdn_file`. `queue_on_teleport`. `script_key`.
- Patch. Embed 3 libs. Serve local. Skip token. Kill teleport reload. Add credit.
- Minify. Test mock. Host raw.
- Gate lives in loader. Payload runs standalone. Cloud configs still need key.

## Details

- Credit `xiya974 on discord` 

- Online Cloud Configs publishing still uses the original `solixhub.com` API and
  needs a real `script_key`; the rest works without one.

SHA-256: `abbd698f12d6fa1fb3bd1308242b03cf4bb3f5ed849eb7350f816e058d133d6e`
