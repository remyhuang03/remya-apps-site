import { Fragment } from "react";
import Image from "next/image";
import Link from "next/link";
import {
  type AppEntry,
  apps,
  archiveUrl,
  checksumsUrl,
  formatReleaseDate,
  releaseTagUrl,
  releasesUrl,
} from "./apps-data";
import { InstallCommand } from "./install-command";
import { StageBadge } from "./stage-badge";

const eyebrow = "flex items-center gap-[0.55rem] text-[0.7rem] font-[680] tracking-[0.13em] text-muted uppercase";
const accentDot = "inline-block size-[0.55rem] shrink-0 rounded-full border border-[#678e3b] bg-accent";
const actionLink = "inline-flex min-h-11 items-center gap-[0.6rem] text-[0.875rem] font-[670]";
const textLink = `${actionLink} decoration-line`;
const sectionHeading = "text-[clamp(2rem,4vw,3.3rem)] font-[720]";
const inlineCode = "rounded-[0.32rem] border border-line bg-paper px-[0.35rem] py-[0.12rem] font-mono text-[0.8rem] leading-[1.4]";
const previewImage = "block h-auto max-h-[83%] object-contain";

function DesktopPreview() {
  return (
    <figure className="min-w-0 [@media(width<=850px)]:max-w-[42rem]">
      <div className="relative isolate aspect-[1.48] overflow-hidden rounded-[1.1rem] border border-[#353832] bg-[#252725] shadow-[0_14px_30px_-22px_#0009] scheme-dark" aria-hidden="true">
        <Image className="-z-10 object-cover" src="/art/coast.webp" alt=""
          fill unoptimized preload sizes="(max-width: 850px) 100vw, 57vw" />
        <div className="absolute inset-x-[3%] top-[4%] z-1 grid h-[8%] grid-cols-[1fr_auto_1fr] items-center rounded-full border border-[#ffffff29] bg-[#18181be8] px-[1.25%] [@media(width<=510px)]:h-[9%]">
          <div className="flex items-center gap-[clamp(2px,0.35vw,6px)] text-[clamp(0.48rem,0.85vw,0.69rem)] font-[650] text-[#f9f9f7] *:grid *:aspect-square *:min-w-[clamp(0.75rem,1.4vw,1.2rem)] *:place-items-center *:rounded-full">
            <span className="bg-[#d7f497] text-[#252e19]">1</span><span>2</span><span>3</span>
          </div>
          <Image className={`${previewImage} w-[clamp(3.5rem,8vw,7rem)]`} src="/art/clock.webp" alt="" width={75} height={13} unoptimized />
          <Image className={`${previewImage} w-[clamp(1.65rem,4.5vw,3.4rem)] justify-self-end`} src="/art/controls.webp" alt="" width={46} height={22} unoptimized />
        </div>
        <Image className="absolute top-[20%] left-[17%] h-auto w-[35%] object-contain" src="/art/agenda.webp" alt=""
          width={640} height={910} unoptimized />
        <Image className="absolute top-[12%] right-[3%] h-auto w-[36%] object-contain" src="/art/sidebar.webp" alt=""
          width={640} height={977} unoptimized />
      </div>
      <figcaption className="mt-[0.72rem] flex items-center gap-[0.46rem] text-[0.72rem] font-semibold text-muted">
        <span className={accentDot} /> Remy&apos;a Bar desktop preview
      </figcaption>
    </figure>
  );
}

function AppCard({ app }: { app: AppEntry }) {
  const releases = releasesUrl(app);
  const cardLink = "inline-flex min-h-11 items-center gap-[0.35rem] text-[0.83rem] font-[650] decoration-line";

  return (
    <article className="flex min-h-[13.65rem] flex-col items-start rounded-[0.85rem] border border-line bg-panel p-[clamp(0.95rem,2vw,1.45rem)]">
      <div className="mb-[0.8rem] flex w-full items-center justify-between gap-2">
        <Image className="block size-[50px] shrink-0 object-contain" src={app.icon} alt="" width={50} height={50} unoptimized />
        <StageBadge stage={app.stage} />
      </div>
      <h3 className="text-[clamp(1.02rem,1.75vw,1.28rem)] tracking-[-0.045em]">{app.name}</h3>
      <p className="mt-[0.3rem] text-[0.78rem] font-semibold text-muted">
        {app.version && app.releaseDate
          ? `${app.version} · ${formatReleaseDate(app.releaseDate)}`
          : "UI preview · Private dev"}
      </p>
      <p className="mt-[0.6rem] mb-3 text-[0.875rem] text-muted">{app.tagline}</p>
      <p className="mb-[0.85rem] text-[0.75rem] leading-[1.45] text-muted">
        {app.coreRequirement ? `Requires Core ${app.coreRequirement} · ` : ""}
        {app.techStack}
      </p>
      <div className="mt-auto flex w-full flex-wrap items-center gap-x-[1.1rem] gap-y-1">
        <Link className={cardLink} href={`/docs/${app.slug}`} aria-label={`Docs for ${app.name}`}>
          Docs <span aria-hidden="true">→</span>
        </Link>
        {releases ? (
          <a className={cardLink} href={releases} aria-label={`Releases for ${app.name}`}>
            Releases <span aria-hidden="true">↗</span>
          </a>
        ) : (
          <span className="inline-flex min-h-11 items-center gap-[0.35rem] text-[0.72rem] font-semibold text-muted before:size-[0.43rem] before:rounded-full before:bg-current before:content-['']">
            Public release pending
          </span>
        )}
      </div>
    </article>
  );
}

function VersionCell({ label, children }: { label: string; children: React.ReactNode }) {
  return (
    <td className="border-be border-line px-[0.85rem] py-[0.72rem] text-start align-middle @max-[640px]:block @max-[640px]:px-[0.9rem] @max-[640px]:py-[0.55rem] @max-[640px]:last:border-be-0" role="cell">
      <span className="hidden font-[650] text-muted @max-[640px]:inline" aria-hidden="true">
        {label}:{" "}
      </span>
      {children}
    </td>
  );
}

function VersionsTable() {
  const columnHeading = "border-be border-line bg-panel px-[0.85rem] py-[0.72rem] text-start align-middle text-[0.75rem] font-[680] tracking-[0.04em] whitespace-nowrap text-muted uppercase";
  const versionLink = "inline-flex items-center gap-1 font-[620] decoration-line";
  const downloadLink = `min-h-[1.85rem] ${versionLink}`;

  return (
    <div
      tabIndex={0}
      role="region"
      aria-labelledby="versions-table-title"
      className="@container max-w-full overflow-auto rounded-[0.6rem] focus-visible:outline-offset-2"
    >
      <table className="w-full border-separate border-spacing-0 text-start text-[0.875rem] @max-[640px]:block" aria-labelledby="versions-table-title" role="table">
        <thead className="sticky top-0 z-1 bg-panel @max-[640px]:sr-only" role="rowgroup">
          <tr role="row">
            <th className={`sticky start-0 z-2 first:ps-[0.45rem] first:pe-[0.9rem] ${columnHeading}`} scope="col" role="columnheader">Application</th>
            <th className={columnHeading} scope="col" role="columnheader">Stage</th>
            <th className={columnHeading} scope="col" role="columnheader">Version</th>
            <th className={columnHeading} scope="col" role="columnheader">Arch AUR</th>
            <th className={columnHeading} scope="col" role="columnheader">Direct download (x86_64)</th>
            <th className={columnHeading} scope="col" role="columnheader">Docs</th>
          </tr>
        </thead>
        <tbody className="@max-[640px]:block" role="rowgroup">
          {apps.map((app) => {
            const archive = archiveUrl(app);
            const checksums = checksumsUrl(app);
            const releases = releasesUrl(app);
            const notes = app.version ? releaseTagUrl(app, app.version) : null;

            return (
              <tr className="@max-[640px]:mb-[0.85rem] @max-[640px]:block @max-[640px]:rounded-xl @max-[640px]:border @max-[640px]:border-line @max-[640px]:bg-panel @max-[640px]:last:mb-0" key={app.slug} role="row">
                <th className="sticky start-0 z-1 border-be border-line bg-panel py-[0.72rem] ps-[0.45rem] pe-[0.9rem] text-start align-middle font-[650] whitespace-nowrap @max-[640px]:start-auto @max-[640px]:top-0 @max-[640px]:z-2 @max-[640px]:block @max-[640px]:rounded-t-[0.7rem] @max-[640px]:bg-paper @max-[640px]:px-[0.9rem] @max-[640px]:py-[0.7rem] @max-[640px]:text-[0.95rem]" scope="row" role="rowheader">{app.name}</th>
                <VersionCell label="Stage">
                  <StageBadge stage={app.stage} />
                </VersionCell>
                <VersionCell label="Version">
                  {app.version && app.releaseDate ? (
                    <span className="inline-flex flex-col items-start gap-[0.2rem] @max-[640px]:flex-row @max-[640px]:flex-wrap @max-[640px]:items-baseline @max-[640px]:gap-x-2 @max-[640px]:gap-y-1">
                      <code className={inlineCode}>{app.version}</code>
                      <time className="text-[0.78rem] whitespace-nowrap text-muted" dateTime={app.releaseDate}>
                        {formatReleaseDate(app.releaseDate)}
                      </time>
                    </span>
                  ) : (
                    <span className="text-[0.82rem] text-muted">UI preview</span>
                  )}
                </VersionCell>
                <VersionCell label="Arch AUR">
                  {app.aurPackages.length > 0 ? (
                    <span className="inline-flex flex-wrap gap-[0.3rem]">
                      {app.aurPackages.map((pkg, index) => (
                        <Fragment key={pkg}>
                          {index > 0 ? <span className="sr-only">, </span> : null}
                          <code className={inlineCode}>{pkg}</code>
                        </Fragment>
                      ))}
                    </span>
                  ) : (
                    <span className="text-[0.82rem] text-muted">Pending</span>
                  )}
                </VersionCell>
                <VersionCell label="Download">
                  {archive && checksums && releases ? (
                    <span className="inline-flex flex-wrap items-center gap-x-[0.45rem] gap-y-[0.2rem] whitespace-nowrap @max-[640px]:whitespace-normal">
                      <a className={downloadLink} href={archive} aria-label={`.tar.zst archive for ${app.name}`}>
                        .tar.zst
                      </a>
                      <span aria-hidden="true">·</span>
                      <a className={downloadLink} href={checksums} aria-label={`SHA256SUMS for ${app.name}`}>
                        SHA256SUMS
                      </a>
                      <span aria-hidden="true">·</span>
                      <a
                        className={downloadLink}
                        href={notes ?? releases}
                        aria-label={`Notes for ${app.name} ${app.version ?? ""}`.trim()}
                      >
                        Notes
                      </a>
                    </span>
                  ) : (
                    <span className="text-[0.82rem] text-muted">Preview only — no release yet</span>
                  )}
                </VersionCell>
                <VersionCell label="Docs">
                  <Link
                    className={`min-h-9 whitespace-nowrap ${versionLink}`}
                    href={`/docs/${app.slug}`}
                    aria-label={`Docs for ${app.name}`}
                  >
                    Docs <span aria-hidden="true">→</span>
                  </Link>
                </VersionCell>
              </tr>
            );
          })}
        </tbody>
      </table>
    </div>
  );
}

export default function Home() {
  return (
    <>
      <section className="grid grid-cols-[minmax(0,0.86fr)_minmax(0,1.14fr)] items-center gap-[clamp(1.75rem,4vw,4.5rem)] pt-[clamp(3rem,7vw,6.25rem)] pb-[clamp(2.25rem,5vw,4.75rem)] [@media(width<=850px)]:grid-cols-1">
        <div>
          <p className={eyebrow}><span className={accentDot} /> Built for Hyprland</p>
          <h1 className="mt-[1.05rem] mb-[1.35rem] text-[clamp(2.75rem,5.75vw,5.3rem)] leading-[0.98] font-[760] tracking-[-0.069em] [@media(width<=850px)]:text-[clamp(3rem,10vw,5.3rem)]">Make Linux<br />feel like yours.</h1>
          <p className="max-w-[36ch] text-[clamp(1rem,1.4vw,1.15rem)] text-muted">
            Desktop apps for Linux and Hyprland. Launch apps, capture your screen
            and keep system controls within reach.
          </p>
          <div className="mt-7 flex flex-wrap items-center gap-x-5 gap-y-[0.65rem]">
            <a className={`${actionLink} rounded-[0.55rem] border border-[#9ac65d] bg-accent px-4 py-[0.7rem] text-accent-ink no-underline hover:bg-[#d6ffa0]`} href="#install">Install &amp; download <span aria-hidden="true">↓</span></a>
            <a className={textLink} href="#apps">Explore the apps <span aria-hidden="true">↓</span></a>
            <Link className={textLink} href="/docs">Read the docs <span aria-hidden="true">→</span></Link>
          </div>
        </div>
        <DesktopPreview />
      </section>

      <section className="mb-[clamp(2.1rem,5vw,4.4rem)] grid scroll-mt-5 grid-cols-[minmax(12rem,0.76fr)_minmax(0,1.24fr)] items-start gap-x-[clamp(1.6rem,4vw,3.5rem)] gap-y-[clamp(1.6rem,3.5vw,2.75rem)] rounded-2xl border border-line bg-panel p-[clamp(1.2rem,3.8vw,2.9rem)] [@media(width<=850px)]:grid-cols-1" id="install" aria-labelledby="install-title">
        <div className="min-w-0">
          <p className={eyebrow}>Arch Linux · x86_64</p>
          <h2 id="install-title" className={`mt-2 mb-[0.65rem] ${sectionHeading}`}>Install from AUR or archive.</h2>
          <p className="max-w-[40ch] text-muted">
            Every app installs independently with Remy&apos;a Core as the sole shared
            requirement. Tagged source AUR packages (<code className={inlineCode}>remya-core</code>,{" "}
            <code className={inlineCode}>remya-bar</code>, <code className={inlineCode}>remya-screen-capture</code>) are also available.
          </p>
          <Link className={`mt-2 ${textLink}`} href="/docs/getting-started">
            Install guide &amp; XDG setup <span aria-hidden="true">→</span>
          </Link>
        </div>
        <div className="grid min-w-0 gap-4">
          <InstallCommand
            label="Beta suite · Core, Bar, Screen Capture"
            command="paru -S remya-core-bin remya-bar-bin remya-screen-capture-bin"
          />
          <InstallCommand
            label="Dev previews · Launcher, Settings"
            command="paru -S remya-core-bin remya-launcher-git remya-settings-git"
          />
        </div>

        <div className="col-span-full min-w-0 border-bs border-line pt-[clamp(1.4rem,3vw,2.2rem)]">
          <h3 id="versions-table-title" className="mb-4 text-[clamp(1.15rem,2vw,1.45rem)] tracking-[-0.04em]">Current versions &amp; downloads</h3>
          <VersionsTable />
          <div className="mt-[1.1rem] flex flex-wrap items-center gap-x-6 gap-y-[0.4rem]">
            <Link className={textLink} href="/docs/changelog">
              Full changelog <span aria-hidden="true">→</span>
            </Link>
            <Link className={textLink} href="/docs/roadmap">
              Development roadmap <span aria-hidden="true">→</span>
            </Link>
          </div>
        </div>
      </section>

      <section className="scroll-mt-5 border-bs border-line pt-[clamp(1.9rem,4vw,3.5rem)] pb-[clamp(3rem,6vw,5rem)]" id="apps" aria-labelledby="apps-title">
        <h2 id="apps-title" className={`mb-[1.3rem] ${sectionHeading}`}>Meet the apps.</h2>
        <div className="grid grid-cols-3 gap-[0.85rem] [@media(560px<width<=960px)]:grid-cols-2 [@media(width<=560px)]:grid-cols-1">
          {apps.map((app) => <AppCard key={app.slug} app={app} />)}
        </div>
      </section>

      <section className="mt-[0.55rem] mb-[clamp(3rem,6vw,5rem)] scroll-mt-5 rounded-[0.85rem] border border-line p-[clamp(1rem,3vw,1.8rem)]" aria-labelledby="account-title">
        <h2 id="account-title" className="mb-2 text-[1.2rem] tracking-[-0.035em]">Google Calendar in Remy&apos;a Bar</h2>
        <p className="max-w-[65ch] text-[0.9rem] text-muted">
          Connect Google Calendar in Bar Settings → Calendar to choose calendars
          and see upcoming events in the clock&apos;s month, week and agenda views.
          Calendar access is optional and read-only. Creating or editing an
          event opens Google Calendar in your browser.
        </p>
        <p className="max-w-[65ch] text-[0.9rem] text-muted">
          Availability depends on your Bar version and Google authorization.
          Read the <Link href="/privacy">privacy policy</Link> to learn what
          Google data Bar uses and how to disconnect.
        </p>
      </section>
    </>
  );
}
