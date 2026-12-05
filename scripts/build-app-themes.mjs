import { readFile, writeFile } from "node:fs/promises";
import {
  Hct,
  SchemeTonalSpot,
  Score,
  argbFromRgb,
  hexFromArgb,
} from "@material/material-color-utilities";
import sharp from "sharp";

const { apps } = JSON.parse(await readFile("docs/apps.json", "utf8"));
const tokens = [...new Set((await readFile("app/globals.css", "utf8")).match(/(?<=var\()--md-[a-z-]+(?=\))/g))];

const themes = await Promise.all(apps.filter((app) => app.published !== false).map(async ({ slug, icon }) => {
  const pixels = await sharp(`public${icon}`).resize(96, 96).ensureAlpha().raw().toBuffer();
  // Score a deterministic histogram so the same SVG produces the same palette.
  const populations = new Map();
  for (let i = 0; i < pixels.length; i += 4) {
    if (pixels[i + 3] < 255) continue;
    const color = argbFromRgb(pixels[i], pixels[i + 1], pixels[i + 2]);
    populations.set(color, (populations.get(color) ?? 0) + 1);
  }
  const [seed] = Score.score(populations, { desired: 1 });
  const scheme = (dark) => new SchemeTonalSpot(Hct.fromInt(seed), dark, 0, "2025");
  const declarations = (colors, indent) => tokens.map((token) => {
    const role = token.slice(5).replace(/-([a-z])/g, (_, letter) => letter.toUpperCase());
    if (!Number.isInteger(colors[role])) throw new Error(`Unknown Material color role: ${role}`);
    return `${indent}${token}: ${hexFromArgb(colors[role])};`;
  }).join("\n");

  console.log(`App theme: ${slug} ${hexFromArgb(seed)}`);
  const pageSelector = slug === "core" ? ":root" : `:root:has([data-page-theme="${slug}"])`;
  return `  [data-app-theme="${slug}"], ${pageSelector} {
${declarations(scheme(false), "    ")}
    @variant dark {
${declarations(scheme(true), "      ")}
    }
  }`;
}));

await writeFile("app/app-themes.generated.css", `@layer base {\n${themes.join("\n")}\n}\n`);
