"use client";

import { useEffect, useRef } from "react";

type Theme = "system" | "light" | "dark";

const key = "remya-theme";
const choices = [
  { value: "system", name: "System theme", path: "M3 4h18v13H3zM12 17v4m-4 0h8" },
  { value: "light", name: "Light theme", path: "M12 3v2m0 14v2M3 12h2m14 0h2M5.6 5.6 7 7m10 10 1.4 1.4M5.6 18.4 7 17M17 7l1.4-1.4M16 12a4 4 0 1 1-8 0 4 4 0 0 1 8 0z" },
  { value: "dark", name: "Dark theme", path: "M21 13.4a9 9 0 1 1-10.4-10.4 7.5 7.5 0 0 0 10.4 10.4z" },
] as const;

function themeFrom(value: string | null): Theme {
  return value === "light" || value === "dark" ? value : "system";
}

function applyTheme(theme: Theme) {
  const root = document.documentElement;
  if (theme === "system") delete root.dataset.theme;
  else root.dataset.theme = theme;
  document
    .querySelector('meta[name="color-scheme"]')
    ?.setAttribute("content", theme === "system" ? "light dark" : theme);
}

export function ThemeControl() {
  const group = useRef<HTMLFieldSetElement>(null);

  useEffect(() => {
    const controls = group.current;
    if (!controls) return;
    function reflect(theme: Theme) {
      const selected = controls?.querySelector<HTMLInputElement>(`input[value="${theme}"]`);
      if (selected) selected.checked = true;
    }
    reflect(themeFrom(document.documentElement.dataset.theme ?? null));
    controls.disabled = false;

    function syncTheme(event: StorageEvent) {
      if (event.key !== key && event.key !== null) return;
      const theme = themeFrom(event.newValue);
      applyTheme(theme);
      reflect(theme);
    }

    window.addEventListener("storage", syncTheme);
    return () => window.removeEventListener("storage", syncTheme);
  }, []);

  return (
    <fieldset ref={group} className="m-0 flex min-w-0 justify-self-end gap-[0.12rem] rounded-full border border-line bg-panel p-[0.2rem] disabled:invisible [@media(width<=620px)]:col-start-2 [@media(width<=620px)]:row-start-1" disabled>
      <legend className="sr-only">Color theme</legend>
      {choices.map(({value, name, path}) => (
        <label className="group relative cursor-pointer" title={name} key={value}>
          <input
            className="peer sr-only"
            type="radio"
            name="theme"
            value={value}
            aria-label={name}
            defaultChecked={value === "system"}
            onChange={() => {
              applyTheme(value);
              try {
                if (value === "system") localStorage.removeItem(key);
                else localStorage.setItem(key, value);
              } catch {
                // The theme still applies when browser storage is blocked.
              }
            }}
          />
          <span
            className="grid size-9 place-items-center rounded-full text-muted group-hover:text-ink peer-checked:bg-ink peer-checked:text-paper peer-focus-visible:outline-2 peer-focus-visible:outline-offset-2 peer-focus-visible:outline-ink forced-colors:peer-checked:border-2 forced-colors:peer-checked:border-[Highlight] forced-colors:peer-checked:text-[Highlight] [@media(width<=510px)]:size-[2.05rem]"
            aria-hidden="true"
          >
            <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor"
              strokeWidth="1.65" strokeLinecap="round" strokeLinejoin="round">
              <path d={path} />
            </svg>
          </span>
        </label>
      ))}
    </fieldset>
  );
}
