# Product

<!-- impeccable:product-schema 1 -->

## Platform

macOS desktop (SketchyBar v2.22 status bar, replaces the native menu bar). Not web; rendered by SketchyBar items, brackets, popups and fonts.

## Users

One user (the owner), a developer on a 13" MacBook with a notch (1470×956pt logical), running AeroSpace tiling with 6 named workspaces (1 code/Ghostty, 2 browser, 3 study, 4 entertainment, 5 misc, 6 AI). The bar is glanced at constantly, a few seconds at a time, while coding.

## Product Purpose

Answer at a glance: where am I (workspace + front app), what is open where (apps per workspace), and is anything wrong or upcoming (battery, network, volume, load, next meeting, media). Success: the focused workspace and any urgent state are readable in under a second; nothing else competes for attention.

## Constraints

- Notch occupies the top center; nothing may sit there.
- Must stay event-driven (AeroSpace `exec-on-workspace-change`, SketchyBar events); no tight polling loops.
- Fonts available: SF Pro, Hack Nerd Font Mono, Fira Sans, sketchybar-app-font.
- Terminal (Ghostty) and Neovim use Gruvbox Dark today (inferred from config; the user chose a new visual world for the bar, so Gruvbox is evidence, not a commitment).

## Scope (confirmed 2026-12-22)

- Visual world: replace the current Gruvbox pill look.
- Widgets: workspaces with app icons per space, front app, battery, clock, now playing, volume, Wi-Fi, CPU/memory, next calendar event.
