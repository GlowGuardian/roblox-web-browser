# Roblox Web Browser (Educational Demo)

This repo contains a simple Roblox Studio setup that simulates a lightweight web browser inside a Roblox game. It **does not** render the actual web like Chrome; Roblox does not expose a full browser engine to games. Instead, this project:

- Lets a player enter a URL.
- Fetches the page contents with `HttpService`.
- Returns raw HTML (optional) and displays a cleaned, readable text preview.
- Supports basic back/forward history.

> ⚠️ For safety, Roblox games should use an allowlist of URLs or a proxy service. This project includes an allowlist check that you can customize.

## How to Use in Roblox Studio

1. Open Roblox Studio and create a new **Baseplate**.
2. Enable **HTTP Requests** in **Game Settings → Security**.
3. In **Explorer**, create the following objects:
   - **ReplicatedStorage**
     - **ModuleScript** named `BrowserConfig`
     - **ModuleScript** named `BrowserService`
     - **RemoteFunction** named `BrowserRequest`
   - **ServerScriptService**
     - **Script** named `BrowserServer`
   - **StarterPlayer → StarterPlayerScripts**
     - **LocalScript** named `BrowserClient`
4. Copy the scripts from `src/` into the corresponding objects.
5. Play the game and use the in-game UI to browse the allowlisted sites.

## Files

- `src/BrowserConfig.lua`: URL allowlist, HTML return toggle, and text cleanup settings.
- `src/BrowserService.lua`: Server-side HTTP fetching + sanitization.
- `src/BrowserServer.lua`: Server-side RemoteFunction handler.
- `src/BrowserClient.lua`: Client UI and browsing interactions.

## Notes

- This is a **text-only** browser. Roblox games cannot render arbitrary websites or run JavaScript.
- Set `BrowserConfig.ReturnRawHtml` to `true` if you want the server to return raw HTML so you can parse/construct UI in Roblox.
- Consider hosting a safe proxy API if you need to transform HTML into a readable format.
