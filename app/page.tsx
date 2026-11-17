import Link from "next/link";

const apps = [
  {
    name: "Bar",
    repository: "remya-bar",
    description: "See workspaces, system status, media and quick controls in a desktop bar.",
  },
  {
    name: "Launcher",
    repository: "remya-launcher",
    description: "Find and launch apps, work with clipboard history and do quick calculations.",
  },
  {
    name: "Screen Capture",
    repository: "remya-screen-capture",
    description: "Capture screenshots and record your desktop, then edit your captures.",
  },
  {
    name: "Settings",
    repository: "remya-settings",
    description: "Manage supported desktop settings and customize the Remy’a apps theme.",
  },
];

export default function Home() {
  return (
    <>
      <section className="hero">
        <h1>Desktop apps for Linux and Hyprland</h1>
        <p>
          Remy&apos;a Apps brings a desktop bar, an app launcher, screen capture
          and desktop settings to Hyprland. The apps share a theme and settings
          through <a href="https://github.com/remyhuang03/remya-core">Remy&apos;a Core</a>.
        </p>
      </section>
      <section className="catalog">
        <h2>Explore the apps</h2>
        <div className="app-grid">
          {apps.map((app) => (
            <article className="app-card" key={app.repository}>
              <h3>
                <a href={`https://github.com/remyhuang03/${app.repository}`}>
                  Remy&apos;a {app.name}
                </a>
              </h3>
              <p>{app.description}</p>
            </article>
          ))}
        </div>
      </section>
      <section className="account">
        <h2>Google account connection</h2>
        <p>
          Remy&apos;a Bar previews an optional Google account connection in its
          Account settings. Google Calendar and Tasks features are in development.
          See the <Link href="/privacy">Privacy policy</Link> for details.
        </p>
      </section>
    </>
  );
}
