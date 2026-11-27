// Shared components used by every Remy'a Docs page.
// Content stays semantic in HTML. PDF has a legible fallback.

#let _apps-data = json("/apps.json")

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

#let badge(stage, label) = context {
  if target() == "html" {
    html.elem(
      "span",
      attrs: (class: "stage-badge", "data-stage": lower(stage)),
      label,
    )
  } else {
    "[" + label + "]"
  }
}

#let release-date(date) = context {
  if target() == "html" {
    html.elem("time", attrs: (class: "docs-release-date", datetime: date), date)
  } else {
    date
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

#let _find-app(slug) = {
  let matches = _apps-data.apps.filter(item => item.slug == slug)
  if matches.len() == 0 {
    panic("Unknown app slug in apps.json: " + slug)
  }
  matches.at(0)
}

#let app-meta(slug) = context {
  let app = _find-app(slug)
  let owner = _apps-data.githubOwner

  if target() == "html" {
    let version-text = if app.version != none {
      app.version + if app.releaseDate != none { " · " + app.releaseDate } else { "" }
    } else {
      "UI preview · No public release yet"
    }

    let meta-items = (
      html.elem("div", attrs: (class: "docs-app-meta-badges"), (
        badge(app.stage, app.stage),
        html.elem("span", attrs: (class: "docs-app-version"), version-text),
        ..if app.coreRequirement != none {
          (html.elem("span", attrs: (class: "docs-app-req"), "Requires Core " + app.coreRequirement),)
        } else { () },
      ).join([ ])),
      html.elem("dl", attrs: (class: "docs-app-facts"), {
        html.elem("dt", "License")
        html.elem("dd", app.license)
        if app.aurPackages.len() > 0 {
          html.elem("dt", "Arch AUR")
          html.elem("dd", app.aurPackages.map(pkg => html.elem("code", pkg)).join([ ]))
        }
      }),
    )

    let links = if app.repository != none {
      let repo = owner + "/" + app.repository
      let action-links = (
        ..if app.version != none and app.archiveName != none {
          let tag-url = repo + "/releases/tag/" + app.version
          let archive-url = repo + "/releases/download/" + app.version + "/" + app.archiveName
          let sha-url = repo + "/releases/download/" + app.version + "/SHA256SUMS"
          (
            link(archive-url)[Download archive (.tar.zst)],
            link(sha-url)[SHA256SUMS],
            link(tag-url)[Release notes (#app.version)],
          )
        } else { () },
        link(repo)[GitHub repository],
        link(repo + "/issues")[Issue tracker],
      )
      html.elem("div", attrs: (class: "docs-app-actions"), action-links.join([ ]))
    } else {
      html.elem(
        "p",
        attrs: (class: "docs-app-private"),
        "Private development preview — public source repository, AUR recipes, and release archives are pending.",
      )
    }

    html.elem(
      "section",
      attrs: (class: "docs-app-meta", "aria-label": "Release and download information"),
      meta-items.join() + links,
    )
  } else {
    [*Stage:* #app.stage | *License:* #app.license]
  }
}

#let release-table() = {
  let owner = _apps-data.githubOwner
  table(
    columns: 5,
    table.header([App], [Stage], [Latest version], [Arch AUR], [Direct download]),
    .._apps-data.apps.map(app => (
      [#link("/docs/" + app.slug)[#app.shortName]],
      [#badge(app.stage, app.stage)],
      if app.version != none { [#raw(app.version) (#app.releaseDate)] } else { [Preview only] },
      if app.aurPackages.len() > 0 {
        app.aurPackages.map(pkg => raw(pkg)).join([, ])
      } else { [Pending] },
      if app.repository != none and app.version != none and app.archiveName != none {
        let base = owner + "/" + app.repository + "/releases/download/" + app.version
        [#link(base + "/" + app.archiveName)[.tar.zst] · #link(base + "/SHA256SUMS")[SHA256SUMS]]
      } else { [No release yet] },
    )).flatten()
  )
}
