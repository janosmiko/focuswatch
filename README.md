# focuswatch

Find out which macOS app steals your keyboard focus.

`focuswatch` listens to `NSWorkspace` notifications and prints one line for every
application activation, deactivation, launch, and exit. Each line carries a
millisecond timestamp, the bundle identifier, the PID, and the parent process.
The parent tells you which process started the app that took the focus.

## Build

```
make build
```

Requires the Xcode command line tools.

## Run

```
make run          # background, logs to ~/focus.log
make stop
```

Or run it in the foreground:

```
./focuswatch
```

## Output

```
06:12:03.117  START     Ghostty
06:12:41.453  ACTIVATE    LogiPluginService  [com.logi.pluginservice] pid=74836 parent=1 /Applications/Utilities/LogiPluginService.app/Contents/MacOS/LogiPluginService
06:12:41.456  deactivate  Ghostty  [com.mitchellh.ghostty] pid=972 parent=1 /Applications/Ghostty.app/Contents/MacOS/ghostty
```

The `ACTIVATE` line names the thief. If a `launch` line comes first, a
background job started the app and pulled the focus with it.

## Targets

| Target | Action |
|---|---|
| `build` | Compile the binary |
| `install` | Copy the binary to `$PREFIX` (default `~/bin`) |
| `run` | Start in the background, log to `$LOG` (default `~/focus.log`) |
| `stop` | Stop the running watcher |
| `clean` | Delete the binary |

## License

MIT
