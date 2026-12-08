# Liuguang Control · Noctalia Plugin

[中文](README.md) | **English**

A control panel for the [Liuguang](https://github.com/suluoMISS/liuguang) live-wallpaper
engine inside the [Noctalia](https://github.com/noctalia-dev/noctalia) shell: one bar
capsule plus a five-page console panel.

> This is a standalone integration. It does not link against Liuguang's source; it only
> relies on the `liuguangctl` CLI and its JSON output.
> Many thanks to the author and contributors of
> [suluoMISS/liuguang](https://github.com/suluoMISS/liuguang).

## Features

- **Bar capsule**: state dot + media name + fps; left click opens the panel, right click pauses/resumes
- **Overview**: FPS / presented / dropped·failed telemetry, media, decoder, output, uptime; pause/resume, next, refresh
- **Library**: scans Liuguang's `[library].root`, ffmpeg thumbnails, paged grid, click to apply
- **Outputs**: `liuguangctl outputs`
- **Settings**: transitions, config reload, rescan
- **Workshop**: browse the Steam Workshop (type / sort / search / paging), subscribe, unsubscribe, steamcmd download

## Requirements

| Dependency | Purpose |
| --- | --- |
| `liuguangctl` | Required. Control CLI shipped by the Liuguang project |
| `ffmpeg` | Library thumbnails |
| `python3` | Workshop page parsing |
| `steamcmd` | Optional; workshop downloads (subscription works with the Steam client running) |

## Install

Add this repository as a Noctalia plugin source, or copy it into the local plugin directory:

```sh
git clone https://github.com/lovesion/liuguang-noctalia-plugin
./liuguang-noctalia-plugin/install.sh --reload
```

Then:

1. `noctalia msg plugins enable lovesion/liuguang`
2. Add the `Liuguang Control` capsule from **Settings → Bar**

## Workshop

- **Subscribe / unsubscribe** uses the Steam Web API (`IPublishedFileService`) and needs
  an [API key](https://steamcommunity.com/dev/apikey) for your account in `steam_api_key`.
  - Subscribed items download automatically while the Steam client runs; unsubscribing also
    removes the local workshop directory
- **steamcmd download**: log in once with `steamcmd +login <account>`; the token is cached,
  after which the panel can download directly
- Downloaded items are detected automatically and can be applied with one click

> Note: Liuguang only plays video/image media. Workshop Scene / Web items cannot be applied
> even after download.

## Settings

| Key | Default | Description |
| --- | --- | --- |
| `poll_interval` | 2 | Status polling interval (seconds) |
| `glyph` | `movie` | Fallback capsule icon |
| `show_media` / `show_fps` | true | Show file name / fps on the capsule |
| `steamcmd_path` | `~/.local/share/steamcmd/steamcmd.sh` | steamcmd path |
| `steam_user` | empty | steamcmd download account |
| `steam_password` / `steam_guard` | empty (advanced) | Optional; usually unnecessary once the token is cached |
| `steam_api_key` | empty (advanced) | Steam Web API key for subscribe/unsubscribe (stored in plain text; revoke anytime) |

## Known limitations

- The workshop is fixed at 30 items per page (Steam limitation)
- The embedded fetch script may need updating if the workshop page structure changes
- Thumbnail caches are not cleaned automatically

## License

MIT, following [Liuguang](https://github.com/suluoMISS/liuguang). See [LICENSE](LICENSE).

## Credits

- [Liuguang](https://github.com/suluoMISS/liuguang) — the live-wallpaper engine and its `liuguangctl` CLI
- [Noctalia](https://github.com/noctalia-dev/noctalia) — plugin runtime and shell
