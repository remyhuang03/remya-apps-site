"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { useEffect, useRef, useState } from "react";

type PageLink = {
  slug: string; title: string; description: string; section: string;
};
type SearchEntry = PageLink & { text: string };

export function DocsNavigation({
  sections, pages,
}: { sections: string[]; pages: PageLink[] }) {
  const pathname = usePathname();
  return (
    <nav aria-label="Documentation pages" className="docs-navigation">
      {sections.map((section) => (
        <div className="docs-nav-group" key={section}>
          <p className="docs-nav-heading">{section}</p>
          {pages.filter((page) => page.section === section).map((page) => (
            <Link key={page.slug} className="docs-nav-link"
              href={"/docs/" + page.slug}
              aria-current={pathname === "/docs/" + page.slug ? "page" : undefined}>
              {page.title}
            </Link>
          ))}
        </div>
      ))}
    </nav>
  );
}

export function DocsSearch({ documents }: { documents: SearchEntry[] }) {
  const [query, setQuery] = useState("");
  const dialogRef = useRef<HTMLDialogElement>(null);
  const inputRef = useRef<HTMLInputElement>(null);

  useEffect(() => {
    function onKeyDown(event: KeyboardEvent) {
      if ((event.ctrlKey || event.metaKey) && event.key.toLowerCase() === "k") {
        event.preventDefault();
        const dialog = dialogRef.current;
        if (!dialog) return;
        if (dialog.open) {
          dialog.close();
        } else {
          dialog.showModal();
          inputRef.current?.focus();
        }
      }
    }
    window.addEventListener("keydown", onKeyDown);
    return () => window.removeEventListener("keydown", onKeyDown);
  }, []);

  useEffect(() => {
    const dialog = dialogRef.current;
    if (!dialog || "closedBy" in HTMLDialogElement.prototype) return;
    let pressedOutside = false;
    const isOutside = (event: PointerEvent) => {
      const rect = dialog.getBoundingClientRect();
      return (
        event.clientX < rect.left ||
        event.clientX > rect.right ||
        event.clientY < rect.top ||
        event.clientY > rect.bottom
      );
    };
    function onPointerDown(event: PointerEvent) {
      pressedOutside = isOutside(event);
    }
    function onPointerUp(event: PointerEvent) {
      if (dialog?.open && pressedOutside && isOutside(event)) {
        dialog.close();
      }
      pressedOutside = false;
    }
    dialog.addEventListener("pointerdown", onPointerDown);
    dialog.addEventListener("pointerup", onPointerUp);
    return () => {
      dialog.removeEventListener("pointerdown", onPointerDown);
      dialog.removeEventListener("pointerup", onPointerUp);
    };
  }, []);

  const terms = query.toLocaleLowerCase().trim().split(/\s+/).filter(Boolean);
  const matches = (terms.length ? documents.filter((doc) => {
    const search = [doc.title, doc.description, doc.section, doc.text]
      .join(" ").toLocaleLowerCase();
    return terms.every((word) => search.includes(word));
  }) : documents).slice(0, 12);

  return (
    <>
      <button
        className="docs-search-trigger"
        type="button"
        onClick={() => {
          dialogRef.current?.showModal();
          inputRef.current?.focus();
        }}
        aria-haspopup="dialog"
      >
        <span aria-hidden="true">⌕</span> Search docs
        <kbd>Ctrl K</kbd>
      </button>
      <dialog
        ref={dialogRef}
        className="docs-search-dialog"
        aria-label="Search documentation"
        onClose={() => setQuery("")}
        {...({ closedby: "any" } as Record<string, string>)}
      >
        <div className="docs-search-input-row">
          <label className="visually-hidden" htmlFor="docs-search-input">Search docs</label>
          <input
            id="docs-search-input"
            ref={inputRef}
            value={query}
            onChange={(event) => setQuery(event.target.value)}
            placeholder="Search documentation…"
            autoComplete="off"
          />
          <button type="button" onClick={() => dialogRef.current?.close()} aria-label="Close search">
            Esc
          </button>
        </div>
        <div className="docs-search-results" aria-live="polite">
          {matches.length ? matches.map((doc) => (
            <Link
              key={doc.slug}
              href={"/docs/" + doc.slug}
              onClick={() => dialogRef.current?.close()}
            >
              <small>{doc.section}</small>
              <strong>{doc.title}</strong>
              <span>{doc.description}</span>
            </Link>
          )) : <p>No matching pages. Try another term.</p>}
        </div>
      </dialog>
    </>
  );
}

export function DocsEnhancements() {
  useEffect(() => {
    const article = document.querySelector(".docs-typst-content");
    if (!article) return;

    // Progressive enhancement: preserve the Typst-generated semantic <pre>.
    article.querySelectorAll<HTMLPreElement>("pre").forEach((pre) => {
      if (pre.dataset.docsEnhanced) return;
      pre.dataset.docsEnhanced = "true";
      const code = pre.querySelector("code");
      const lang = code?.getAttribute("data-lang") || pre.getAttribute("data-lang") || "text";
      const frame = document.createElement("div");
      frame.className = "docs-code-frame";
      const toolbar = document.createElement("div");
      toolbar.className = "docs-code-toolbar";
      const label = document.createElement("span");
      label.textContent = lang;
      const button = document.createElement("button");
      button.type = "button";
      button.textContent = "Copy";
      button.setAttribute("aria-label", "Copy " + lang + " code");
      button.addEventListener("click", async () => {
        try {
          await navigator.clipboard.writeText(code?.textContent ?? pre.textContent ?? "");
          button.textContent = "Copied!";
        } catch {
          button.textContent = "Copy failed";
        }
        window.setTimeout(() => { button.textContent = "Copy"; }, 1600);
      });
      toolbar.append(label, button);
      pre.replaceWith(frame);
      frame.append(toolbar, pre);
    });

    // Progressive enhancement: wrap tables in a keyboard-scrollable region.
    article.querySelectorAll<HTMLTableElement>("table").forEach((table) => {
      if (table.closest(".docs-table-wrap")) return;
      const wrap = document.createElement("div");
      wrap.className = "docs-table-wrap";
      wrap.tabIndex = 0;
      wrap.setAttribute("role", "region");
      wrap.setAttribute("aria-label", "Data table");
      table.replaceWith(wrap);
      wrap.append(table);
    });

    // The HTML is useful without JS: all panels are readable until enhanced.
    article.querySelectorAll<HTMLElement>(".docs-tabs").forEach((group, groupIndex) => {
      if (group.dataset.enhanced) return;
      const panes = Array.from(group.querySelectorAll<HTMLElement>(
        ":scope > section[data-tab-label]",
      ));
      if (panes.length < 2) return;
      group.dataset.enhanced = "true";
      const tabList = document.createElement("div");
      tabList.className = "docs-tab-list";
      tabList.setAttribute("role", "tablist");
      const buttons: HTMLButtonElement[] = [];
      panes.forEach((pane, index) => {
        const button = document.createElement("button");
        const prefix = "docs-tab-" + groupIndex + "-" + index;
        button.id = prefix;
        button.type = "button";
        button.setAttribute("role", "tab");
        button.setAttribute("aria-controls", prefix + "-panel");
        button.textContent = pane.dataset.tabLabel || "Tab " + (index + 1);
        pane.id = prefix + "-panel";
        pane.setAttribute("role", "tabpanel");
        pane.setAttribute("aria-labelledby", prefix);
        buttons.push(button);
        tabList.append(button);
      });
      function select(index: number, focus = false) {
        panes.forEach((pane, n) => { pane.hidden = n !== index; });
        buttons.forEach((button, n) => {
          button.setAttribute("aria-selected", String(n === index));
          button.tabIndex = n === index ? 0 : -1;
        });
        if (focus) buttons[index]?.focus();
      }
      buttons.forEach((button, index) => {
        button.addEventListener("click", () => select(index));
        button.addEventListener("keydown", (event) => {
          let next = index;
          if (event.key === "ArrowRight") next = (index + 1) % buttons.length;
          else if (event.key === "ArrowLeft") next = (index + buttons.length - 1) % buttons.length;
          else if (event.key === "Home") next = 0;
          else if (event.key === "End") next = buttons.length - 1;
          else return;
          event.preventDefault();
          select(next, true);
        });
      });
      group.prepend(tabList);
      select(0);
    });
  }, []);
  return null;
}
