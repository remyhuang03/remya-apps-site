import { Fragment } from "react";
import Image from "next/image";
import Link from "next/link";
import {
  apps,
  archiveUrl,
  checksumsUrl,
  formatReleaseDate,
  releaseTagUrl,
  releasesUrl,
} from "./apps-data";
import { InstallCommand } from "./install-command";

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
            <a className="primary-button" href="#install">Install &amp; download <span aria-hidden="true">↓</span></a>
            <a className="text-link" href="#apps">Explore the apps <span aria-hidden="true">↓</span></a>
            <Link className="text-link" href="/docs">Read the docs <span aria-hidden="true">→</span></Link>
          </div>
        </div>
        <DesktopPreview />
      </section>

      <section className="install-section" id="install" aria-labelledby="install-title">
        <div className="install-intro">
          <p className="eyebrow">Arch Linux · x86_64</p>
          <h2 id="install-title">Install from AUR or archive.</h2>
          <p>
            Every app installs independently with Remy&apos;a Core as the sole shared
            requirement. Tagged source AUR packages (<code>remya-core</code>,{" "}
            <code>remya-bar</code>, <code>remya-screen-capture</code>) are also available.
          </p>
          <Link className="text-link" href="/docs/getting-started">
            Install guide &amp; XDG setup <span aria-hidden="true">→</span>
          </Link>
        </div>
        <div className="install-commands">
          <InstallCommand
            label="Beta suite · Core, Bar, Screen Capture"
            command="paru -S remya-core-bin remya-bar-bin remya-screen-capture-bin"
          />
          <InstallCommand
            label="Dev previews · Launcher, Settings"
            command="paru -S remya-core-bin remya-launcher-git remya-settings-git"
          />
        </div>

        <div className="install-versions">
          <h3 id="versions-table-title">Current versions &amp; downloads</h3>
          <div
            tabIndex={0}
            role="region"
            aria-labelledby="versions-table-title"
            className="table-wrapper"
          >
            <table className="versions-table" aria-labelledby="versions-table-title">
              <thead>
                <tr>
                  <th scope="col">Application</th>
                  <th scope="col">Stage</th>
                  <th scope="col">Version</th>
                  <th scope="col">Arch AUR</th>
                  <th scope="col">Direct download (x86_64)</th>
                  <th scope="col">Docs</th>
                </tr>
              </thead>
              <tbody>
                {apps.map((app) => {
                  const archive = archiveUrl(app);
                  const checksums = checksumsUrl(app);
                  const releases = releasesUrl(app);
                  const notes = app.version ? releaseTagUrl(app, app.version) : null;

                  return (
                    <tr key={app.slug}>
                      <th scope="row">{app.name}</th>
                      <td>
                        <span className="stage-badge" data-stage={app.stage.toLowerCase()}>
                          {app.stage}
                        </span>
                      </td>
                      <td>
                        {app.version && app.releaseDate ? (
                          <span className="version-cell">
                            <code>{app.version}</code>
                            <time dateTime={app.releaseDate}>
                              {formatReleaseDate(app.releaseDate)}
                            </time>
                          </span>
                        ) : (
                          <span className="table-muted">UI preview</span>
                        )}
                      </td>
                      <td>
                        {app.aurPackages.length > 0 ? (
                          <span className="aur-list">
                            {app.aurPackages.map((pkg, index) => (
                              <Fragment key={pkg}>
                                {index > 0 ? <span className="visually-hidden">, </span> : null}
                                <code>{pkg}</code>
                              </Fragment>
                            ))}
                          </span>
                        ) : (
                          <span className="table-muted">Pending</span>
                        )}
                      </td>
                      <td>
                        {archive && checksums && releases ? (
                          <span className="download-links">
                            <a href={archive} aria-label={`.tar.zst archive for ${app.name}`}>
                              .tar.zst
                            </a>
                            <span aria-hidden="true">·</span>
                            <a href={checksums} aria-label={`SHA256SUMS for ${app.name}`}>
                              SHA256SUMS
                            </a>
                            <span aria-hidden="true">·</span>
                            <a
                              href={notes ?? releases}
                              aria-label={`Notes for ${app.name} ${app.version ?? ""}`.trim()}
                            >
                              Notes
                            </a>
                          </span>
                        ) : (
                          <span className="table-muted">Preview only — no release yet</span>
                        )}
                      </td>
                      <td>
                        <Link
                          className="table-link"
                          href={`/docs/${app.slug}`}
                          aria-label={`Docs for ${app.name}`}
                        >
                          Docs <span aria-hidden="true">→</span>
                        </Link>
                      </td>
                    </tr>
                  );
                })}
              </tbody>
            </table>
          </div>
          <div className="install-links">
            <Link className="text-link" href="/docs/changelog">
              Full changelog <span aria-hidden="true">→</span>
            </Link>
            <Link className="text-link" href="/docs/roadmap">
              Development roadmap <span aria-hidden="true">→</span>
            </Link>
          </div>
        </div>
      </section>

      <section className="catalog" id="apps" aria-labelledby="apps-title">
        <h2 id="apps-title">Meet the apps.</h2>
        <div className="app-grid">
          {apps.map((app) => {
            const releases = releasesUrl(app);

            return (
              <article className="app-card" key={app.slug}>
                <div className="app-card-top">
                  <Image src={app.icon} alt="" width={50} height={50} unoptimized />
                  <span className="stage-badge" data-stage={app.stage.toLowerCase()}>
                    {app.stage}
                  </span>
                </div>
                <h3>{app.name}</h3>
                <p className="app-card-meta">
                  {app.version && app.releaseDate
                    ? `${app.version} · ${formatReleaseDate(app.releaseDate)}`
                    : "UI preview · Private dev"}
                </p>
                <p>{app.tagline}</p>
                <p className="app-card-stack">
                  {app.coreRequirement ? `Requires Core ${app.coreRequirement} · ` : ""}
                  {app.techStack}
                </p>
                <div className="app-card-actions">
                  <Link
                    className="card-link"
                    href={`/docs/${app.slug}`}
                    aria-label={`Docs for ${app.name}`}
                  >
                    Docs <span aria-hidden="true">→</span>
                  </Link>
                  {releases ? (
                    <a
                      className="card-link"
                      href={releases}
                      aria-label={`Releases for ${app.name}`}
                    >
                      Releases <span aria-hidden="true">↗</span>
                    </a>
                  ) : (
                    <span className="card-status">Public release pending</span>
                  )}
                </div>
              </article>
            );
          })}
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
