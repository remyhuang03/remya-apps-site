#import "/components.typ": *

#title[Screenshots & editing]

= Take a screenshot

Press your screenshot shortcut. The screen freezes right away, so open menus and hover effects stay exactly as they were. Then choose what to capture:

- *Region*: left-drag to select any area (stays confined to the starting display), or click to capture the full screen. Pointer hints appear beside the color loupe.
- *Window*: pick a single window (press #kbd("Tab") to switch between Region and Window modes).
- *Scrolling*: select a region, then choose *Scrolling*; Screen Capture scrolls down for you and joins the parts into one tall image.

After left-dragging a region, choose *Copy* (#kbd("Ctrl") + #kbd("C")), *Edit* (#kbd("Enter")), or *Scrolling*.

To fine-tune a selection, hold #kbd("Shift") while dragging to keep the aspect ratio, move its edges by 1 pixel with the arrow keys, or by 10 pixels with #kbd("Shift") + arrow keys.

= Selection tools & QR scan

Right-drag a region (or right-click a window) to open selection tools instead of copying or editing:

- *Scan QR* (#kbd("Enter")): decodes QR codes in the selected area, copies the decoded text to the clipboard, and offers an *Open* button when the result is a single `http` or `https` link.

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
