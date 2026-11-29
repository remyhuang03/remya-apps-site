"use client";

import { useEffect, useRef } from "react";

type Theme = "system" | "light" | "dark";

const key = "remya-theme";
const iconPaths = {
  system: "M3 4h18v13H3zM12 17v4m-4 0h8",
  light:
    "M12 3v2m0 14v2M3 12h2m14 0h2M5.6 5.6 7 7m10 10 1.4 1.4M5.6 18.4 7 17M17 7l1.4-1.4M16 12a4 4 0 1 1-8 0 4 4 0 0 1 8 0z",
  dark: "M21 13.4a9 9 0 1 1-10.4-10.4 7.5 7.5 0 0 0 10.4 10.4z",
} as const;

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

export function ThemeControl({
  labels,
}: {
  labels: { legend: string; system: string; light: string; dark: string };
}) {
  const group = useRef<HTMLFieldSetElement>(null);
  const choices = [
    { value: "system" as const, name: labels.system, path: iconPaths.system },
    { value: "light" as const, name: labels.light, path: iconPaths.light },
    { value: "dark" as const, name: labels.dark, path: iconPaths.dark },
  ];

  useEffect(() => {
    const controls = group.current;
    if (!controls) return;
    function reflect(theme: Theme) {
      const selected = controls?.querySelector<HTMLInputElement>(
        `input[value="${theme}"]`,
      );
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
    <fieldset
      ref={group}
      className="m-0 flex min-w-0 gap-0.5 border-0 p-0 disabled:invisible"
      disabled
    >
      <legend className="sr-only">{labels.legend}</legend>
      {choices.map(({ value, name, path }) => (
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
            className="state-layer grid h-10 w-11 place-items-center rounded-sm bg-surface-container-high text-on-surface-variant transition-[border-radius,background-color] duration-360 ease-spatial-fast group-first-of-type:rounded-s-full group-last-of-type:rounded-e-full group-active:rounded-xs peer-checked:rounded-full peer-checked:bg-secondary peer-checked:text-on-secondary peer-focus-visible:outline-3 peer-focus-visible:outline-offset-2 peer-focus-visible:outline-secondary forced-colors:peer-checked:border-2 forced-colors:peer-checked:border-[Highlight] forced-colors:peer-checked:text-[Highlight] max-[480px]:h-9 max-[480px]:w-10"
            aria-hidden="true"
          >
            <svg
              width="17"
              height="17"
              viewBox="0 0 24 24"
              fill="none"
              stroke="currentColor"
              strokeWidth="1.8"
              strokeLinecap="round"
              strokeLinejoin="round"
            >
              <path d={path} />
            </svg>
          </span>
        </label>
      ))}
    </fieldset>
  );
}
