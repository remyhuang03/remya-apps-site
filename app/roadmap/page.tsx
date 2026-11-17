import type { Metadata } from "next";

export const metadata: Metadata = {
  title: "Roadmap",
  description: "What’s in development and what’s planned for Remy’a Apps.",
};

export default function Roadmap() {
  return (
    <article className="editorial-page">
      <h1>Roadmap</h1>
      <p className="editorial-intro">
        Upcoming features and apps for Hyprland.
      </p>

      <ul className="editorial-list">
        <li className="editorial-entry">
          <div className="entry-meta">
            <span className="stage-badge">Planned</span>
          </div>
          <div className="entry-copy">
            <h2>Google Calendar and Tasks in Bar</h2>
            <p>View calendar events and manage tasks from the Bar.</p>
          </div>
        </li>
        <li className="editorial-entry">
          <div className="entry-meta">
            <span className="stage-badge" data-stage="dev">In development</span>
          </div>
          <div className="entry-copy">
            <h2>Launcher</h2>
            <p>Find apps and windows, run calculations, and revisit your clipboard history from the keyboard.</p>
          </div>
        </li>
        <li className="editorial-entry">
          <div className="entry-meta">
            <span className="stage-badge" data-stage="dev">In development</span>
          </div>
          <div className="entry-copy">
            <h2>Settings coverage</h2>
            <p>
              Enable more desktop and device settings as their integrations are
              implemented and verified. The{" "}
              <a href="https://github.com/remyhuang03/remya-settings#settings-catalog--coverage">
                settings catalog
              </a>{" "}
              tracks what’s available.
            </p>
          </div>
        </li>
      </ul>
    </article>
  );
}
