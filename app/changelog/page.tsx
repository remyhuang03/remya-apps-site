import type { Metadata } from "next";

export const metadata: Metadata = {
  title: "Changelog",
  description: "Release notes for Remy’a Bar, Screen Capture, and Settings.",
};

const releases = [
  {
    app: "Screen Capture",
    version: "v0.2.0",
    date: "2026-11-14",
    stage: "beta",
    repo: "remya-screen-capture",
    summary: "Added a dedicated settings window and moved recording and color picker preferences into the shared settings service. Screen capture now freezes the desktop while the overlay loads.",
  },
  {
    app: "Bar",
    version: "v0.1.0",
    date: "2026-11-14",
    stage: "beta",
    repo: "remya-bar",
    summary: "Added a dedicated settings window with a shared theme. Volume and brightness displays now update when system controls change.",
  },
  {
    app: "Settings",
    version: "v0.1.0-dev.20261114.0",
    date: "2026-11-14",
    stage: "dev",
    repo: "remya-settings",
    summary: "Introduced the shared settings window and an app list that opens the preferences for each installed Remy’a app.",
  },
  {
    app: "Screen Capture",
    version: "v0.1.0",
    date: "2026-11-13",
    stage: "beta",
    repo: "remya-screen-capture",
    summary: "First beta with scrolling screenshots, image annotation, screen recording with trim and export, and a color picker.",
  },
  {
    app: "Bar",
    version: "v0.1.0-dev.20261111.0",
    date: "2026-11-11",
    stage: "dev",
    repo: "remya-bar",
    summary: "Added persistent notification history and CodexBar AI usage details, and improved recovery after display disconnects and system resume.",
  },
] as const;

const formatDate = new Intl.DateTimeFormat("en", {
  dateStyle: "medium",
  timeZone: "UTC",
});

export default function Changelog() {
  return (
    <article className="editorial-page">
      <h1>Changelog</h1>
      <p className="editorial-intro">
        Changes in recent beta releases and development previews.
      </p>

      <ol className="editorial-list">
        {releases.map(({ app, version, date, stage, repo, summary }) => (
          <li className="editorial-entry" key={`${repo}-${version}`}>
            <div className="entry-meta">
              <time dateTime={date}>{formatDate.format(new Date(date))}</time>
              <span className="stage-badge" data-stage={stage}>
                {stage === "beta" ? "Beta" : "Dev preview"}
              </span>
            </div>
            <div className="entry-copy">
              <h2>
                <a href={`https://github.com/remyhuang03/${repo}/releases/tag/${version}`}>
                  {app} {version}
                </a>
              </h2>
              <p>{summary}</p>
            </div>
          </li>
        ))}
      </ol>
    </article>
  );
}
