import Image from "next/image";
import Link from "next/link";
import {
  type AppEntry,
  appBySlug,
  archiveUrl,
  formatReleaseDate,
  products,
  releaseTagUrl,
  releasesUrl,
} from "./apps-data";
import { Icon } from "./icons";
import { InstallCommand } from "./install-command";
import { Shape, type ShapeName } from "./shape";
import { StageBadge } from "./stage-badge";

const previewImage = "block h-auto max-h-[83%] object-contain";
const sectionTitle = "text-[clamp(2.25rem,5vw,3.5rem)] leading-[1.05] font-semibold tracking-[-0.02em]";

// Each app gets its own expressive shape and container color behind its icon.
const appLooks: Record<string, { shape: ShapeName; tint: string }> = {
  core: { shape: "cookie", tint: "text-primary-container" },
  bar: { shape: "sunny", tint: "text-primary-container" },
  "screen-capture": { shape: "clover", tint: "text-tertiary-container" },
  launcher: { shape: "flower", tint: "text-secondary-container" },
  settings: { shape: "cookie", tint: "text-surface-container-highest" },
  "screen-locker": { shape: "puffy", tint: "text-secondary-container" },
};

function AppIcon({ app, size = "size-16" }: { app: AppEntry; size?: string }) {
  const look = appLooks[app.slug] ?? appLooks.core;
  return (
    <span className={`relative grid shrink-0 place-items-center ${size}`}>
      <Shape name={look.shape} className={`absolute inset-0 size-full ${look.tint} transition-transform duration-600 ease-spatial group-hover:rotate-45`} />
      <Image className="relative block size-[62%] object-contain" src={app.icon} alt="" width={48} height={48} unoptimized />
    </span>
  );
}

function DesktopPreview() {
  return (
    <figure className="relative min-w-0">
      <Shape name="burst" className="absolute -top-[8%] -right-[6%] -z-1 w-[46%] text-primary-container" />
      <Shape name="clover" className="absolute top-[52%] -left-[6%] -z-1 w-[22%] rotate-12 text-tertiary-container" />
      <div className="relative isolate aspect-[1.48] overflow-hidden rounded-xli bg-[#252725] shadow-3 scheme-dark" aria-hidden="true">
        <Image className="-z-10 object-cover" src="/art/coast.webp" alt=""
          fill unoptimized preload sizes="(max-width: 900px) 100vw, 55vw" />
        <div className="absolute inset-x-[3%] top-[4%] z-1 grid h-[8%] grid-cols-[1fr_auto_1fr] items-center rounded-full bg-[#18181be8] px-[1.25%] max-[520px]:h-[9%]">
          <div className="flex items-center gap-[clamp(2px,0.35vw,6px)] text-[clamp(0.48rem,0.85vw,0.69rem)] font-semibold text-[#f9f9f7] *:grid *:aspect-square *:min-w-[clamp(0.75rem,1.4vw,1.2rem)] *:place-items-center *:rounded-full">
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
      <figcaption className="mt-3 text-body-s text-on-surface-variant">Remy&apos;a Bar with its calendar and Quick Settings open</figcaption>
    </figure>
  );
}

function AppCard({ app, featured = false }: { app: AppEntry; featured?: boolean }) {
  return (
    <article className={`group flex flex-col gap-4 rounded-xl bg-surface-container-low p-6 transition-[border-radius,background-color] duration-450 ease-spatial hover:rounded-xli hover:bg-surface-container ${featured ? "lg:col-span-2 lg:flex-row lg:items-center lg:gap-8 lg:p-8" : ""}`}>
      <div className="flex min-w-0 flex-1 flex-col gap-4">
        <div className="flex items-start justify-between gap-3">
          <AppIcon app={app} size={featured ? "size-20" : "size-16"} />
          <StageBadge stage={app.stage} />
        </div>
        <div>
          <h3 className={`${featured ? "text-headline-m" : "text-title-l"} font-semibold`}>{app.name}</h3>
          <p className="mt-1 text-label-m text-on-surface-variant">
            {app.version && app.releaseDate
              ? `${app.version} · ${formatReleaseDate(app.releaseDate)}`
              : "Design preview · not released yet"}
          </p>
        </div>
        <p className={`text-on-surface-variant ${featured ? "text-body-l" : "text-body-m"}`}>{app.tagline}</p>
        <div className="mt-auto flex flex-wrap gap-2 pt-2">
          <Link className="btn btn-tonal" href={`/docs/${app.slug}`} aria-label={`Learn more about ${app.name}`}>
            Learn more <Icon name="arrow" />
          </Link>
          {app.version ? (
            <Link className="btn btn-text" href={`/docs/${app.slug}/install`} aria-label={`Install ${app.name}`}>
              Install
            </Link>
          ) : null}
        </div>
      </div>
      {featured ? (
        <Image className="hidden h-auto w-[32%] max-w-64 self-center rounded-xl lg:block" src="/art/sidebar.webp" alt="Remy'a Bar Quick Settings panel"
          width={640} height={977} unoptimized />
      ) : null}
    </article>
  );
}

const coreBenefits = [
  { icon: "palette", title: "One theme everywhere", text: "Pick your Material colors once and every app follows." },
  { icon: "person", title: "Your profile picture", text: "Set it in one app and see it in all of them." },
  { icon: "tune", title: "Preferences kept safe", text: "Each app's settings are saved in one place and never overwrite each other." },
] as const;

function CoreSection() {
  const core = appBySlug("core");
  return (
    <section className="relative isolate grid gap-10 overflow-hidden rounded-2xl bg-surface-container-high p-[clamp(1.5rem,5vw,4rem)] lg:grid-cols-[1fr_1.1fr] lg:items-center" aria-labelledby="core-title">
      <Shape name="cookie" className="absolute -right-24 -bottom-28 -z-1 w-96 text-surface-container-highest" />
      <div className="flex flex-col items-start gap-4">
        {core ? <AppIcon app={core} /> : null}
        <h2 id="core-title" className={sectionTitle}>One foundation for every app.</h2>
        <p className="max-w-[46ch] text-body-l text-on-surface-variant">
          Each app installs on its own, together with Remy&apos;a Core: a small background
          service with nothing to open. It quietly keeps your apps in step with each other.
        </p>
        <Link className="btn btn-outlined mt-2" href="/docs/core">How Core works <Icon name="arrow" /></Link>
      </div>
      <ul className="m-0 grid list-none gap-2 p-0">
        {coreBenefits.map(({ icon, title, text }) => (
          <li key={title} className="flex items-start gap-4 rounded-lg bg-surface-container-lowest/70 p-5 first:rounded-t-xl last:rounded-b-xl">
            <span className="grid size-12 shrink-0 place-items-center rounded-full bg-primary-container text-on-primary-container">
              <Icon name={icon} />
            </span>
            <span>
              <strong className="block text-title-m font-medium">{title}</strong>
              <span className="text-body-m text-on-surface-variant">{text}</span>
            </span>
          </li>
        ))}
      </ul>
    </section>
  );
}

function LatestReleases() {
  return (
    <div className="min-w-0 rounded-xl bg-surface-container-low p-2">
      <h3 id="releases-title" className="px-4 pt-4 pb-2 text-title-m font-medium">Latest releases</h3>
      <ul className="m-0 list-none p-0" aria-labelledby="releases-title">
        {products.map((app) => {
          const archive = archiveUrl(app);
          const notes = app.version ? releaseTagUrl(app, app.version) ?? releasesUrl(app) : null;
          return (
            <li key={app.slug} className="flex flex-wrap items-center gap-x-4 gap-y-1 rounded-lg px-4 py-3 hover:bg-surface-container">
              <AppIcon app={app} size="size-10" />
              <span className="min-w-0 flex-1">
                <span className="block text-body-l font-medium">{app.name}</span>
                <span className="block text-body-s text-on-surface-variant">
                  {app.version && app.releaseDate ? (
                    <>
                      {app.version} · <time dateTime={app.releaseDate}>{formatReleaseDate(app.releaseDate)}</time>
                    </>
                  ) : "No public release yet"}
                </span>
              </span>
              <StageBadge stage={app.stage} />
              <span className="flex gap-1 max-[520px]:w-full max-[520px]:ps-14">
                {notes ? (
                  <a className="btn btn-text" href={notes} aria-label={`Release notes for ${app.name} ${app.version}`}>
                    Notes <Icon name="external" />
                  </a>
                ) : null}
                {archive ? (
                  <a className="btn btn-text" href={archive} aria-label={`Download the ${app.name} archive`}>
                    <Icon name="download" /> .tar.zst
                  </a>
                ) : null}
              </span>
            </li>
          );
        })}
      </ul>
    </div>
  );
}

export default function Home() {
  const [bar, ...others] = products;

  return (
    <div className="flex flex-col gap-[clamp(4rem,9vw,7.5rem)]">
      <section className="grid items-center gap-[clamp(2.5rem,5vw,5rem)] pt-[clamp(2.5rem,7vw,6rem)] lg:grid-cols-[0.9fr_1.1fr]">
        <div className="flex flex-col items-start gap-6">
          <p className="inline-flex h-8 items-center gap-2 rounded-sm bg-surface-container-high px-3 text-label-l font-medium text-on-surface-variant">
            <Shape name="sunny" className="size-4 text-primary" /> Made for Hyprland on Arch Linux
          </p>
          <h1 className="text-[clamp(3.25rem,8vw,6.25rem)] leading-[0.92] font-semibold tracking-[-0.035em] [font-stretch:110%]">
            Make Linux feel like <span className="text-primary">yours.</span>
          </h1>
          <p className="max-w-[38ch] text-[clamp(1.0625rem,1.6vw,1.375rem)] leading-[1.45] text-on-surface-variant">
            Desktop apps for Linux and Hyprland. A status bar, screen capture, a launcher
            and settings, all in Material&nbsp;3 Expressive. Install only the ones you want.
          </p>
          <div className="flex flex-wrap gap-3 pt-2">
            <Link className="btn btn-m btn-filled" href="/docs/start">Get started <Icon name="arrow" /></Link>
            <a className="btn btn-m btn-tonal" href="#apps">Browse apps <Icon name="down" /></a>
          </div>
        </div>
        <DesktopPreview />
      </section>

      <section className="scroll-mt-24" id="apps" aria-labelledby="apps-title">
        <div className="mb-8 flex flex-col gap-3">
          <h2 id="apps-title" className={sectionTitle}>Meet the apps.</h2>
          <p className="max-w-[52ch] text-body-l text-on-surface-variant">Every app works on its own. Pick the ones you need and add more later.</p>
        </div>
        <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
          {bar ? <AppCard app={bar} featured /> : null}
          {others.map((app) => <AppCard key={app.slug} app={app} />)}
        </div>
      </section>

      <CoreSection />

      <section className="grid scroll-mt-24 gap-8 lg:grid-cols-[0.85fr_1.15fr]" id="install" aria-labelledby="install-title">
        <div className="flex flex-col items-start gap-4">
          <h2 id="install-title" className={sectionTitle}>Install in one line.</h2>
          <p className="max-w-[42ch] text-body-l text-on-surface-variant">
            Use an AUR helper such as <code className="rounded-xs bg-surface-container-high px-1.5 py-0.5 text-body-m">paru</code>.
            Each command already includes Remy&apos;a Core.
          </p>
          <div className="flex flex-wrap gap-2 pt-2">
            <Link className="btn btn-tonal" href="/docs/start/install"><Icon name="book" /> Step-by-step guide</Link>
            <Link className="btn btn-text" href="/docs/start/release-notes">Release notes</Link>
          </div>
        </div>
        <div className="grid min-w-0 gap-4">
          <InstallCommand
            label="Bar and Screen Capture (beta)"
            command="paru -S remya-core-bin remya-bar-bin remya-screen-capture-bin"
          />
          <InstallCommand
            label="Launcher and Settings (dev previews)"
            command="paru -S remya-core-bin remya-launcher-git remya-settings-git"
          />
          <LatestReleases />
        </div>
      </section>

      <section className="flex flex-col gap-6 rounded-2xl bg-surface-container-low p-[clamp(1.5rem,5vw,3.5rem)] md:flex-row md:items-start" aria-labelledby="account-title">
        <span className="grid size-16 shrink-0 place-items-center rounded-xl bg-tertiary-container text-on-tertiary-container">
          <Icon name="calendar" className="size-8" />
        </span>
        <div className="flex flex-col gap-3">
          <h2 id="account-title" className="text-headline-s font-semibold">Google Calendar in Remy&apos;a Bar</h2>
          <p className="max-w-[68ch] text-body-l text-on-surface-variant">
            Connect Google Calendar in Bar Settings → Calendar to choose calendars
            and see upcoming events in the clock&apos;s month, week and agenda views.
            Calendar access is optional and read-only. Creating or editing an
            event opens Google Calendar in your browser.
          </p>
          <p className="max-w-[68ch] text-body-l text-on-surface-variant">
            Availability depends on your Bar version and Google authorization.
            Read the <Link className="text-primary" href="/privacy">privacy policy</Link> to learn what
            Google data Bar uses and how to disconnect.
          </p>
        </div>
      </section>
    </div>
  );
}
