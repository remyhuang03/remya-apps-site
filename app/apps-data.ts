import appsData from "../docs/apps.json";

export type AppStage = "Beta" | "Dev" | "Preview" | "Release";

export type AppRelease = {
  version: string;
  date: string;
  stage: AppStage;
  summary: string;
};

export type AppEntry = {
  slug: string;
  name: string;
  shortName: string;
  icon: string;
  stage: AppStage;
  version: string | null;
  releaseDate: string | null;
  coreRequirement: string | null;
  repository: string | null;
  aurPackages: string[];
  installCommand: string | null;
  archiveName: string | null;
  techStack: string;
  license: string;
  tagline: string;
  releases: AppRelease[];
};

export const GITHUB_OWNER = appsData.githubOwner;
export const apps = appsData.apps as AppEntry[];
// Core is the shared background service, not an app people choose.
export const products = apps.filter((app) => app.slug !== "core");

export function appBySlug(slug: string): AppEntry | undefined {
  return apps.find((entry) => entry.slug === slug);
}

export function repoUrl(app: AppEntry): string | null {
  return app.repository ? `${GITHUB_OWNER}/${app.repository}` : null;
}

export function releasesUrl(app: AppEntry): string | null {
  return app.repository ? `${GITHUB_OWNER}/${app.repository}/releases` : null;
}

export function releaseTagUrl(app: AppEntry, version: string): string | null {
  return app.repository
    ? `${GITHUB_OWNER}/${app.repository}/releases/tag/${version}`
    : null;
}

export function archiveUrl(app: AppEntry): string | null {
  return app.repository && app.version && app.archiveName
    ? `${GITHUB_OWNER}/${app.repository}/releases/download/${app.version}/${app.archiveName}`
    : null;
}

export function checksumsUrl(app: AppEntry): string | null {
  return app.repository && app.version
    ? `${GITHUB_OWNER}/${app.repository}/releases/download/${app.version}/SHA256SUMS`
    : null;
}

const dateFormatter = new Intl.DateTimeFormat("en", {
  dateStyle: "medium",
  timeZone: "UTC",
});

export function formatReleaseDate(isoDate: string): string {
  return dateFormatter.format(new Date(isoDate));
}
