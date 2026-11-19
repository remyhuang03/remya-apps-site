#import "../components.typ": *

= Getting started

Remy'a Apps is a collection of desktop tools built for Linux and Hyprland. These instructions currently target Arch Linux on x86_64.

== Requirements

- Arch Linux or a compatible distribution
- A running Hyprland desktop
- An AUR helper such as paru

#note[
  Available packages and maturity vary by app. Check the individual project releases before installing development builds.
]

== Install

To install Remy'a Bar and Screen Capture from the AUR, run:

#raw("paru -S remya-core-bin remya-bar-bin remya-screen-capture-bin", block: true, lang: "fish")

For the development build of Remy'a Settings:

#raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")

== Explore the apps

- #link("/docs/bar")[Bar] — desktop status and controls.
- #link("/docs/screen-capture")[Screen Capture] — screenshots, annotation, and recording.
- #link("/docs/settings")[Settings] — app configuration and shared appearance.
- #link("/docs/launcher")[Launcher] — an application launcher in development.

== Get help

Bug reports and feature requests are tracked in each application's GitHub repository. Check #link("https://github.com/remyhuang03")[the Remy'a GitHub profile] for the latest releases and source code.
