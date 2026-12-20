# SolixHub Rivals Premium — standalone build

Minified standalone build of the Rivals Premium menu (12,497,984 bytes).
No SolixHub license key, PolSec check, or loader session required.

## Loadstring

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Xiyaa974/solixhub-rivals/main/SolixHub_Rivals_Premium_Cracked.min.lua"))()
```

Fallback loader (tries GitHub raw, then Catbox, then Pastefy chunks):

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Xiyaa974/solixhub-rivals/main/Loader.lua"))()
```

Run inside Rivals in your executor.

## Details

- Credit `xiya974 on discord` in **Settings → Menu → Credits**.
- `LibraryV2.luau`, `esp.luau`, and `drawinglib.luau` are embedded in the script;
  no CDN fetch or handshake token is needed for the UI/ESP/drawing modules.
- Online Cloud Configs publishing still uses the original `solixhub.com` API and
  needs a real `script_key`; the rest works without one.

SHA-256: `abbd698f12d6fa1fb3bd1308242b03cf4bb3f5ed849eb7350f816e058d133d6e`
