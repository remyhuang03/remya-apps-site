// Shared components used by every Remy'a Docs page.
// Content stays semantic in HTML. PDF has a legible fallback.
#show raw.where(block: true): it => context {
  if target() == "html" {
    html.elem("div", attrs: (class: "docs-code"), it)
  } else {
    it
  }
}

#let callout(kind, body) = context {
  if target() == "html" {
    html.elem("aside", attrs: (class: "docs-callout", "data-kind": kind), body)
  } else {
    block(inset: 10pt, stroke: 0.6pt + gray, body)
  }
}

#let note(body) = callout("note", body)
#let tip(body) = callout("tip", body)
#let warning(body) = callout("warning", body)

#let kbd(value) = context {
  if target() == "html" {
    html.elem("kbd", value)
  } else {
    raw(value)
  }
}

// JavaScript progressively enhances the semantic tab panels in HTML.
#let tab(label, body) = (label: label, body: body)
#let tabs(..items) = context {
  let panels = items.pos()
  if target() == "html" {
    html.elem(
      "div",
      attrs: (class: "docs-tabs"),
      panels.map(panel => html.elem(
        "section",
        attrs: ("data-tab-label": panel.label),
        panel.body,
      )).join(),
    )
  } else {
    panels.map(panel => panel.body).join()
  }
}
