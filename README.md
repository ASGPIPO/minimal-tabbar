# minimal-tabbar

A Tern plugin: kitty-style minimal top bar. The tab strip keeps the whole
bar's row; everything else in it — host avatar, session switcher, new tab,
block launchers, tools, inbox and the window controls — is hidden.

Tabs grow to 220 px each and stay left-aligned; when the strip overflows,
they split the row evenly and shrink, like kitty's. The active-tab pill and
per-tab close button go away (their sizing breaks under the stretch), so
close tabs with `Ctrl+Shift+W`.

## Install

```
tern plugin install github.com/ASGPIPO/minimal-tabbar
```

`tern plugin reload minimal-tabbar` picks up changes while Tern runs.
