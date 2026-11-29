import type { AppStage } from "../apps-data";

export type PolicyParagraphPart =
  | { type: "text"; value: string }
  | { type: "code"; value: string }
  | { type: "strong"; value: string }
  | { type: "link"; label: string; href: string; external?: boolean };

export type PolicyListItem = {
  lead: string;
  parts: PolicyParagraphPart[];
};

export type PolicySection = {
  heading: string;
  paragraphs?: PolicyParagraphPart[][];
  items?: PolicyListItem[];
};

export type Messages = {
  meta: {
    siteName: string;
    titleTemplate: string;
    siteDescription: string;
    homeTitle: string;
    homeDescription: string;
    docsTitle: string;
    docsDescription: string;
    privacyTitle: string;
    privacyDescription: string;
    termsTitle: string;
    termsDescription: string;
    notFoundTitle: string;
    notFoundDescription: string;
  };
  nav: {
    skipToContent: string;
    mainAriaLabel: string;
    brandName: string;
    apps: string;
    install: string;
    docs: string;
  };
  footer: {
    tagline: string;
    ariaLabel: string;
    privacy: string;
    terms: string;
    contact: string;
  };
  theme: {
    legend: string;
    system: string;
    light: string;
    dark: string;
  };
  locale: {
    ariaLabel: string;
    menuAriaLabel: string;
  };
  stage: Record<AppStage, string>;
  copy: {
    button: string;
    copied: string;
    failed: string;
    ariaLabelTemplate: string;
  };
  home: {
    heroBadge: string;
    heroTitlePrefix: string;
    heroTitleAccent: string;
    heroSubtitle: string;
    getStarted: string;
    browseApps: string;
    previewCaption: string;
    featuredPreviewAlt: string;
    appsHeading: string;
    appsSubtitle: string;
    notReleasedYet: string;
    learnMore: string;
    learnMoreAriaTemplate: string;
    installButton: string;
    installAriaTemplate: string;
    installHeading: string;
    installSubtitleBeforeCode: string;
    installSubtitleAfterCode: string;
    stepByStepGuide: string;
    releaseNotesLink: string;
    betaInstallLabel: string;
    devInstallLabel: string;
    latestReleasesHeading: string;
    noPublicReleaseYet: string;
    notesLabel: string;
    notesAriaTemplate: string;
    downloadArchiveAriaTemplate: string;
    calendarHeading: string;
    calendarBody1: string;
    calendarBody2BeforeLink: string;
    calendarPrivacyLink: string;
    calendarBody2AfterLink: string;
  };
  apps: Record<
    "core" | "bar" | "screen-capture" | "launcher" | "settings" | "screen-locker",
    {
      tagline: string;
    }
  >;
  docs: {
    brandLabel: string;
    hubTitle: string;
    hubSubtitle: string;
    appsHeading: string;
    uiPreview: string;
    platformHeading: string;
    platformSubtitle: string;
    docsFor: string;
    switchDocumentation: string;
    allDocumentationAriaLabel: string;
    collectionNavAriaLabel: string;
    searchButton: string;
    searchDialogAriaLabel: string;
    searchPlaceholder: string;
    closeSearch: string;
    noMatches: string;
    breadcrumbAriaLabel: string;
    breadcrumbDocs: string;
    prevNextAriaLabel: string;
    previous: string;
    next: string;
    onThisPage: string;
    codeCopy: string;
    codeCopied: string;
    codeCopyFailed: string;
    codeCopyAriaTemplate: string;
    dataTableAriaLabel: string;
    tabDefaultTemplate: string;
  };
  privacy: {
    title: string;
    intro: PolicyParagraphPart[];
    sections: PolicySection[];
  };
  terms: {
    title: string;
    intro: PolicyParagraphPart[];
    sections: PolicySection[];
  };
  notFound: {
    eyebrow: string;
    title: string;
    description: string;
    backHome: string;
    browseDocs: string;
  };
};
