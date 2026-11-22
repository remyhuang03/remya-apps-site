import Image from "next/image";
import Link from "next/link";
import { InstallCommand } from "./install-command";

const github = "https://github.com/remyhuang03";

const apps: ReadonlyArray<{
  name: string;
  file: string;
  description: string;
  stage: "Dev" | "Beta" | "Release";
  repository?: string;
}> = [
  {
    name: "Bar",
    file: "bar",
    stage: "Beta",
    description: "Keep workspaces, media controls and system status within reach.",
    repository: "remya-bar",
  },
  {
    name: "Launcher",
    file: "launcher",
    stage: "Dev",
    description: "Open apps, revisit your clipboard and run quick calculations.",
  },
  {
    name: "Screen Capture",
    file: "screen-capture",
    stage: "Beta",
    description: "Capture, annotate and record your desktop from one tool.",
    repository: "remya-screen-capture",
  },
  {
    name: "Settings",
    file: "settings",
    stage: "Dev",
    description: "Manage your desktop preferences and customize the Remy’a theme.",
    repository: "remya-settings",
  },
];

function DesktopPreview() {
  return (
    <figure className="desktop-preview">
      <div className="desktop-canvas" aria-hidden="true">
        <Image className="desktop-photo" src="/art/coast.webp" alt=""
          fill unoptimized preload sizes="(max-width: 850px) 100vw, 57vw" />
        <div className="desktop-bar">
          <div className="desktop-workspaces"><span>1</span><span>2</span><span>3</span></div>
          <Image src="/art/clock.webp" alt="" width={75} height={13} unoptimized />
          <Image src="/art/controls.webp" alt="" width={46} height={22} unoptimized />
        </div>
        <Image className="desktop-agenda" src="/art/agenda.webp" alt=""
          width={640} height={910} unoptimized />
        <Image className="desktop-sidebar" src="/art/sidebar.webp" alt=""
          width={640} height={977} unoptimized />
      </div>
      <figcaption><span className="accent-dot" /> Remy&apos;a Bar desktop preview</figcaption>
    </figure>
  );
}

export default function Home() {
  return (
    <>
      <section className="hero">
        <div className="hero-copy">
          <p className="eyebrow"><span className="accent-dot" /> Built for Hyprland</p>
          <h1>Make Linux<br />feel like yours.</h1>
          <p className="hero-description">
            Desktop apps for Linux and Hyprland. Launch apps, capture your screen
            and keep system controls within reach.
          </p>
          <div className="hero-actions">
            <a className="primary-button" href="#install">Install from AUR <span aria-hidden="true">↓</span></a>
            <a className="text-link" href="#apps">Explore the apps <span aria-hidden="true">↓</span></a>
          </div>
        </div>
        <DesktopPreview />
      </section>

      <section className="install-section" id="install" aria-labelledby="install-title">
        <div>
          <p className="eyebrow">Arch Linux · x86_64</p>
          <h2 id="install-title">Install from AUR.</h2>
          <p>Run a command with paru. Both include the shared Core dependency.</p>
        </div>
        <div className="install-commands">
          <InstallCommand label="Bar and Screen Capture · Beta"
            command="paru -S remya-core-bin remya-bar-bin remya-screen-capture-bin" />
          <InstallCommand label="Settings · Dev" command="paru -S remya-core-bin remya-settings-git" />
        </div>
      </section>

      <section className="catalog" id="apps" aria-labelledby="apps-title">
        <h2 id="apps-title">Meet the apps.</h2>
        <div className="app-grid">
          {apps.map((app) => (
            <article className="app-card" key={app.file}>
              <div className="app-card-top">
                <Image src={`/art/${app.file}.webp`} alt="" width={50} height={50} unoptimized />
                <span className="stage-badge" data-stage={app.stage.toLowerCase()}>{app.stage}</span>
              </div>
              <h3>{app.name}</h3>
              <p>{app.description}</p>
              {app.repository ? (
                <a className="card-link" href={`${github}/${app.repository}/releases`}
                  aria-label={`${app.name} releases`}>
                  Releases <span aria-hidden="true">↗</span>
                </a>
              ) : <span className="card-status">Public release pending</span>}
            </article>
          ))}
        </div>
      </section>

      <section className="account" aria-labelledby="account-title">
        <h2 id="account-title">Google Calendar in Remy&apos;a Bar</h2>
        <p>
          Connect Google Calendar in Bar Settings → Calendar to choose calendars
          and see upcoming events in the clock&apos;s month, week and agenda views.
          Calendar access is optional and read-only. Creating or editing an
          event opens Google Calendar in your browser.
        </p>
        <p>
          Availability depends on your Bar version and Google authorization.
          Read the <Link href="/privacy">privacy policy</Link> to learn what
          Google data Bar uses and how to disconnect.
        </p>
      </section>
    </>
  );
}
