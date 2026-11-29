import Image from "next/image";
import Link from "next/link";
import {
  type AppEntry,
  archiveUrl,
  formatReleaseDate,
  products,
  releaseTagUrl,
  releasesUrl,
} from "../apps-data";
import { getMessages, localizeHref, type Locale, type Messages } from "../i18n";
import { Icon } from "../icons";
import { InstallCommand } from "../install-command";
import { Shape, type ShapeName } from "../shape";
import { StageBadge } from "../stage-badge";

const previewImage = "block h-auto max-h-[83%] object-contain";
const sectionTitle =
  "text-[clamp(2.25rem,5vw,3.5rem)] leading-[1.05] font-semibold tracking-[-0.02em]";

const appShapes: Record<string, ShapeName> = {
  core: "cookie",
  bar: "sunny",
  "screen-capture": "clover",
  launcher: "flower",
  settings: "cookie",
  "screen-locker": "puffy",
};

function AppIcon({ app, size = "size-16" }: { app: AppEntry; size?: string }) {
  const shape = appShapes[app.slug] ?? appShapes.core;
  return (
    <span className={`relative grid shrink-0 place-items-center ${size}`}>
      <Shape
        name={shape}
        className="absolute inset-0 size-full text-primary-container transition-transform duration-600 ease-spatial group-hover:rotate-45"
      />
      <Image
        className="relative block size-[62%] object-contain"
        src={app.icon}
        alt=""
        width={48}
        height={48}
        unoptimized
      />
    </span>
  );
}

function DesktopPreview({ caption }: { caption: string }) {
  return (
    <figure className="relative min-w-0">
      <Shape
        name="burst"
        className="absolute -top-[8%] -right-[6%] -z-1 w-[46%] text-primary-container"
      />
      <Shape
        name="clover"
        className="absolute top-[52%] -left-[6%] -z-1 w-[22%] rotate-12 text-tertiary-container"
      />
      <div
        className="relative isolate aspect-[1.48] overflow-hidden rounded-xli bg-[#252725] shadow-3 scheme-dark"
        aria-hidden="true"
      >
        <Image
          className="-z-10 object-cover"
          src="/art/coast.webp"
          alt=""
          fill
          unoptimized
          preload
          sizes="(max-width: 900px) 100vw, 55vw"
        />
        <div className="absolute inset-x-[3%] top-[4%] z-1 grid h-[8%] grid-cols-[1fr_auto_1fr] items-center rounded-full bg-[#18181be8] px-[1.25%] max-[520px]:h-[9%]">
          <div className="flex items-center gap-[clamp(2px,0.35vw,6px)] text-[clamp(0.48rem,0.85vw,0.69rem)] font-semibold text-[#f9f9f7] *:grid *:aspect-square *:min-w-[clamp(0.75rem,1.4vw,1.2rem)] *:place-items-center *:rounded-full">
            <span className="bg-[#d7f497] text-[#252e19]">1</span>
            <span>2</span>
            <span>3</span>
          </div>
          <Image
            className={`${previewImage} w-[clamp(3.5rem,8vw,7rem)]`}
            src="/art/clock.webp"
            alt=""
            width={75}
            height={13}
            unoptimized
          />
          <Image
            className={`${previewImage} w-[clamp(1.65rem,4.5vw,3.4rem)] justify-self-end`}
            src="/art/controls.webp"
            alt=""
            width={46}
            height={22}
            unoptimized
          />
        </div>
        <Image
          className="absolute top-[20%] left-[17%] h-auto w-[35%] object-contain"
          src="/art/agenda.webp"
          alt=""
          width={640}
          height={910}
          unoptimized
        />
        <Image
          className="absolute top-[12%] right-[3%] h-auto w-[36%] object-contain"
          src="/art/sidebar.webp"
          alt=""
          width={640}
          height={977}
          unoptimized
        />
      </div>
      <figcaption className="mt-3 text-body-s text-on-surface-variant">
        {caption}
      </figcaption>
    </figure>
  );
}

function AppCard({
  app,
  locale,
  t,
  featured = false,
}: {
  app: AppEntry;
  locale: Locale;
  t: Messages;
  featured?: boolean;
}) {
  const localizedTagline =
    t.apps[app.slug as keyof Messages["apps"]]?.tagline ?? app.tagline;

  return (
    <article
      data-app-theme={app.slug}
      className={`group flex flex-col gap-4 rounded-xl bg-surface-container-low p-6 text-on-surface transition-[border-radius,background-color] duration-450 ease-spatial hover:rounded-xli hover:bg-surface-container ${featured ? "lg:col-span-2 lg:flex-row lg:items-center lg:gap-8 lg:p-8" : ""}`}
    >
      <div className="flex min-w-0 flex-1 flex-col gap-4">
        <div className="flex items-start justify-between gap-3">
          <AppIcon app={app} size={featured ? "size-20" : "size-16"} />
          <StageBadge stage={app.stage} label={t.stage[app.stage]} />
        </div>
        <div>
          <h3 className={`${featured ? "text-headline-m" : "text-title-l"} font-semibold`}>
            {app.name}
          </h3>
          <p className="mt-1 text-label-m text-on-surface-variant">
            {app.version && app.releaseDate
              ? `${app.version} · ${formatReleaseDate(app.releaseDate, locale)}`
              : t.home.notReleasedYet}
          </p>
        </div>
        <p className={`text-on-surface-variant ${featured ? "text-body-l" : "text-body-m"}`}>
          {localizedTagline}
        </p>
        <div className="mt-auto flex flex-wrap gap-2 pt-2">
          <Link
            className="btn btn-tonal"
            href={localizeHref(locale, `/docs/${app.slug}`)}
            aria-label={t.home.learnMoreAriaTemplate.replace("{name}", app.name)}
          >
            {t.home.learnMore} <Icon name="arrow" />
          </Link>
          {app.version ? (
            <Link
              className="btn btn-text"
              href={localizeHref(locale, `/docs/${app.slug}/install`)}
              aria-label={t.home.installAriaTemplate.replace("{name}", app.name)}
            >
              {t.home.installButton}
            </Link>
          ) : null}
        </div>
      </div>
      {featured ? (
        <Image
          className="hidden h-auto w-[32%] max-w-64 self-center rounded-xl lg:block"
          src="/art/sidebar.webp"
          alt={t.home.featuredPreviewAlt}
          width={640}
          height={977}
          unoptimized
        />
      ) : null}
    </article>
  );
}

function LatestReleases({ locale, t }: { locale: Locale; t: Messages }) {
  return (
    <div className="min-w-0 rounded-xl bg-surface-container-low p-2">
      <h3 id="releases-title" className="px-4 pt-4 pb-2 text-title-m font-medium">
        {t.home.latestReleasesHeading}
      </h3>
      <ul className="m-0 list-none p-0" aria-labelledby="releases-title">
        {products.map((app) => {
          const archive = archiveUrl(app);
          const notes = app.version
            ? (releaseTagUrl(app, app.version) ?? releasesUrl(app))
            : null;
          return (
            <li
              key={app.slug}
              data-app-theme={app.slug}
              className="flex flex-wrap items-center gap-x-4 gap-y-1 rounded-lg px-4 py-3 text-on-surface hover:bg-surface-container"
            >
              <AppIcon app={app} size="size-10" />
              <span className="min-w-0 flex-1">
                <span className="block text-body-l font-medium">{app.name}</span>
                <span className="block text-body-s text-on-surface-variant">
                  {app.version && app.releaseDate ? (
                    <>
                      {app.version} ·{" "}
                      <time dateTime={app.releaseDate}>
                        {formatReleaseDate(app.releaseDate, locale)}
                      </time>
                    </>
                  ) : (
                    t.home.noPublicReleaseYet
                  )}
                </span>
              </span>
              <StageBadge stage={app.stage} label={t.stage[app.stage]} />
              <span className="flex gap-1 max-[520px]:w-full max-[520px]:ps-14">
                {notes ? (
                  <a
                    className="btn btn-text"
                    href={notes}
                    aria-label={t.home.notesAriaTemplate
                      .replace("{name}", app.name)
                      .replace("{version}", app.version ?? "")}
                  >
                    {t.home.notesLabel} <Icon name="external" />
                  </a>
                ) : null}
                {archive ? (
                  <a
                    className="btn btn-text"
                    href={archive}
                    aria-label={t.home.downloadArchiveAriaTemplate.replace(
                      "{name}",
                      app.name,
                    )}
                  >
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

export function HomeView({ locale }: { locale: Locale }) {
  const t = getMessages(locale);
  const [bar, ...others] = products;

  return (
    <div className="flex flex-col gap-[clamp(4rem,9vw,7.5rem)]">
      <section className="grid items-center gap-[clamp(2.5rem,5vw,5rem)] pt-[clamp(2.5rem,7vw,6rem)] lg:grid-cols-[0.9fr_1.1fr]">
        <div className="flex flex-col items-start gap-6">
          <p className="inline-flex h-8 items-center gap-2 rounded-sm bg-surface-container-high px-3 text-label-l font-medium text-on-surface-variant">
            <Shape name="sunny" className="size-4 text-primary" /> {t.home.heroBadge}
          </p>
          <h1 className="text-[clamp(3.25rem,8vw,6.25rem)] leading-[0.92] font-semibold tracking-[-0.035em] [font-stretch:110%]">
            {t.home.heroTitlePrefix}
            <span className="text-primary">{t.home.heroTitleAccent}</span>
          </h1>
          <p className="max-w-[38ch] text-[clamp(1.0625rem,1.6vw,1.375rem)] leading-[1.45] text-on-surface-variant">
            {t.home.heroSubtitle}
          </p>
          <div className="flex flex-wrap gap-3 pt-2">
            <Link
              className="btn btn-m btn-filled"
              href={localizeHref(locale, "/docs/start")}
            >
              {t.home.getStarted} <Icon name="arrow" />
            </Link>
            <a className="btn btn-m btn-tonal" href="#apps">
              {t.home.browseApps} <Icon name="down" />
            </a>
          </div>
        </div>
        <DesktopPreview caption={t.home.previewCaption} />
      </section>

      <section className="scroll-mt-24" id="apps" aria-labelledby="apps-title">
        <div className="mb-8 flex flex-col gap-3">
          <h2 id="apps-title" className={sectionTitle}>
            {t.home.appsHeading}
          </h2>
          <p className="max-w-[52ch] text-body-l text-on-surface-variant">
            {t.home.appsSubtitle}
          </p>
        </div>
        <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
          {bar ? <AppCard app={bar} locale={locale} t={t} featured /> : null}
          {others.map((app) => (
            <AppCard key={app.slug} app={app} locale={locale} t={t} />
          ))}
        </div>
      </section>

      <section
        className="grid scroll-mt-24 gap-8 lg:grid-cols-[0.85fr_1.15fr]"
        id="install"
        aria-labelledby="install-title"
      >
        <div className="flex flex-col items-start gap-4">
          <h2 id="install-title" className={sectionTitle}>
            {t.home.installHeading}
          </h2>
          <p className="max-w-[42ch] text-body-l text-on-surface-variant">
            {t.home.installSubtitleBeforeCode}
            <code className="rounded-xs bg-surface-container-high px-1.5 py-0.5 text-body-m">
              paru
            </code>
            {t.home.installSubtitleAfterCode}
          </p>
          <div className="flex flex-wrap gap-2 pt-2">
            <Link
              className="btn btn-tonal"
              href={localizeHref(locale, "/docs/start/install")}
            >
              <Icon name="book" /> {t.home.stepByStepGuide}
            </Link>
            <Link
              className="btn btn-text"
              href={localizeHref(locale, "/docs/start/release-notes")}
            >
              {t.home.releaseNotesLink}
            </Link>
          </div>
        </div>
        <div className="grid min-w-0 gap-4">
          <InstallCommand
            label={t.home.betaInstallLabel}
            command="paru -S remya-core-bin remya-bar-bin remya-screen-capture-bin"
            copyLabel={t.copy.button}
            copiedLabel={t.copy.copied}
            copyFailedLabel={t.copy.failed}
            copyAriaLabel={t.copy.ariaLabelTemplate.replace(
              "{label}",
              t.home.betaInstallLabel,
            )}
          />
          <InstallCommand
            label={t.home.devInstallLabel}
            command="paru -S remya-core-bin remya-launcher-git remya-settings-git"
            copyLabel={t.copy.button}
            copiedLabel={t.copy.copied}
            copyFailedLabel={t.copy.failed}
            copyAriaLabel={t.copy.ariaLabelTemplate.replace(
              "{label}",
              t.home.devInstallLabel,
            )}
          />
          <LatestReleases locale={locale} t={t} />
        </div>
      </section>

      <section
        className="flex flex-col gap-6 rounded-2xl bg-surface-container-low p-[clamp(1.5rem,5vw,3.5rem)] md:flex-row md:items-start"
        aria-labelledby="account-title"
      >
        <span className="grid size-16 shrink-0 place-items-center rounded-xl bg-tertiary-container text-on-tertiary-container">
          <Icon name="calendar" className="size-8" />
        </span>
        <div className="flex flex-col gap-3">
          <h2 id="account-title" className="text-headline-s font-semibold">
            {t.home.calendarHeading}
          </h2>
          <p className="max-w-[68ch] text-body-l text-on-surface-variant">
            {t.home.calendarBody1}
          </p>
          <p className="max-w-[68ch] text-body-l text-on-surface-variant">
            {t.home.calendarBody2BeforeLink}
            <Link
              className="text-primary"
              href={localizeHref(locale, "/privacy")}
            >
              {t.home.calendarPrivacyLink}
            </Link>
            {t.home.calendarBody2AfterLink}
          </p>
        </div>
      </section>
    </div>
  );
}
