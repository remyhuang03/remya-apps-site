#import "/components.typ": *

#title[Screenshots & editing]

= Take a screenshot

Press your screenshot shortcut. The screen freezes right away, so open menus and hover effects stay exactly as they were. Then choose what to capture:

- *Region*: drag to select any area.
- *Window*: pick a single window.
- *Full screen*: capture the whole display.
- *Scrolling*: capture a long page; Screen Capture scrolls down for you and joins the parts into one tall image.

To fine-tune a selection, move its edges by 1 pixel with the arrow keys, or by 10 pixels with #kbd("Shift") + arrow keys.

= Annotate and crop

After capturing, the image opens in the built-in editor. Draw annotations, crop, then copy the result to the clipboard or save it to your Pictures folder.

#table(
  columns: 2,
  table.header([Shortcut], [Action]),
  [#kbd("Ctrl") + #kbd("Z") / #kbd("Ctrl") + #kbd("Y")], [Undo / redo an annotation or crop.],
  [#kbd("Ctrl") + #kbd("C") / #kbd("Ctrl") + #kbd("S")], [Copy the image / save it to Pictures.],
  [#kbd("Ctrl") + #kbd("D")], [Duplicate the selection.],
  [#kbd("[") / #kbd("]")], [Make the brush or stroke smaller / larger.],
  [#kbd("Ctrl") + #kbd("+") / #kbd("-") / #kbd("0") / #kbd("1")], [Zoom in, zoom out, fit to window, or show at 100%.],
  [#kbd("Space") + drag], [Move around a zoomed image.],
  [#kbd("Enter") / #kbd("Delete")], [Apply the crop / delete the selected annotation.],
  [#kbd("Esc")], [Cancel the current tool or close the editor.],
)
