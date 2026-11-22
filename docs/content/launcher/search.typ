#import "/components.typ": *

#title[Search & launch]

Launcher is split into *scopes*. Switch between them with #kbd("Ctrl") + a number, or start typing with a prefix character, so your hands never leave the main typing row.

#table(
  columns: 3,
  table.header([Scope], [Shortcut], [Prefix]),
  [All & Apps (default)], [#kbd("Ctrl") + #kbd("2")], [—],
  [Files], [#kbd("Ctrl") + #kbd("3")], [`/` or `~`],
  [Web], [#kbd("Ctrl") + #kbd("4")], [`?`],
  [#link("/docs/launcher/calculator")[Calculator]], [#kbd("Ctrl") + #kbd("5")], [`=`],
  [#link("/docs/launcher/clipboard")[Clipboard]], [#kbd("Ctrl") + #kbd("6")], [`;`],
  [Windows], [#kbd("Ctrl") + #kbd("7")], [`#`],
  [#link("/docs/launcher/emoji")[Emoji & symbols]], [—], [`:`],
)

= All & Apps

The default scope searches installed apps and also shows quick calculations, the top 3 files, the top 3 web results, and opens URLs you type directly. If no app matches, it suggests packages you could install.

- #kbd("Enter") launches the app.
- #kbd("Ctrl") + #kbd("Right") shows the app's open windows and extra actions.

= Files

- Search by file name, and press #kbd("Tab") to complete paths.
- #kbd("Ctrl") + #kbd("G") searches inside file contents.
- Narrow results with filters such as `ext:md` or `in:~/Documents`.
- See a live preview of the selected file, and press #kbd("Ctrl") + #kbd("K") for actions.
- Optionally include recently used files from Launcher's own history, your desktop's recent files list, `zoxide` or `memy`.

= Web

- Search your Firefox and Chromium bookmarks and history. This is off until you choose which browser profiles to include in #link("/docs/launcher/settings")[Settings].
- Open frequent sites with #kbd("Alt") + #kbd("1")–#kbd("6").
- Type an engine keyword such as `gh `, `aw ` or `yt ` to search that site.
- #kbd("Tab") completes URLs and #kbd("Ctrl") + #kbd("Enter") searches the web.
- #kbd("Ctrl") + #kbd("K") offers actions: open in a private window, copy the URL or a Markdown link, pin, or hide.

= Windows

Filter open Hyprland windows by title or app.

- #kbd("Enter") focuses the window.
- #kbd("Ctrl") + #kbd("Enter") moves it to your current workspace.
