---
name: Card Catalogue
description: A SketchyBar status bar built as a library card-catalogue drawer front, with oak ground, manila slips, brass frames and stamp ink.
colors:
  oak: "#2b211b"
  oak-track: "#5a4a3c"
  manila: "#e9dcc0"
  manila-filed: "#d8c9a8"
  manila-pulled: "#f3e8cf"
  ink: "#2b211b"
  ink-dim: "#a8977a"
  brass: "#b08d57"
  margin-red: "#b23a2e"
  margin-red-text: "#e8705b"
  stamp-violet: "#5b4a8a"
  stamp-violet-ink: "#b3a3e6"
  stamp-violet-rule: "#7a64b8"
typography:
  title:
    fontFamily: "American Typewriter"
    fontSize: "13px"
    fontWeight: 700
  label:
    fontFamily: "American Typewriter"
    fontSize: "11px"
    fontWeight: 600
  app-glyphs:
    fontFamily: "sketchybar-app-font"
    fontSize: "15px"
    fontWeight: 400
rounded:
  rule: "0px"
  frame: "3px"
spacing:
  bar-height: "36px"
  bar-inset-left: "10px"
  bar-inset-right: "26px"
  item-gap: "4px"
  slip-gap: "3px"
  slip-height: "24px"
  stamp-height: "20px"
  stamp-inset: "7px"
  level-width: "46px"
components:
  bar:
    backgroundColor: "{colors.oak}"
    rounded: "{rounded.rule}"
    height: "{spacing.bar-height}"
  slip-empty:
    textColor: "{colors.ink-dim}"
    typography: "{typography.title}"
    rounded: "{rounded.frame}"
    height: "{spacing.slip-height}"
    padding: "0 8px"
  slip-filed:
    backgroundColor: "{colors.manila-filed}"
    textColor: "{colors.ink}"
    typography: "{typography.title}"
    rounded: "{rounded.frame}"
    height: "{spacing.slip-height}"
    padding: "0 8px"
  slip-pulled:
    backgroundColor: "{colors.manila-pulled}"
    textColor: "{colors.margin-red}"
    typography: "{typography.title}"
    rounded: "{rounded.frame}"
    height: "{spacing.slip-height}"
    padding: "0 8px"
  front-app:
    textColor: "{colors.manila-pulled}"
    typography: "{typography.title}"
  level:
    textColor: "{colors.ink-dim}"
    typography: "{typography.label}"
    width: "{spacing.level-width}"
  stamp-due:
    textColor: "{colors.stamp-violet-ink}"
    typography: "{typography.label}"
    rounded: "{rounded.frame}"
    height: "{spacing.stamp-height}"
    padding: "0 7px"
  stamp-due-imminent:
    backgroundColor: "{colors.stamp-violet}"
    textColor: "{colors.manila-pulled}"
    typography: "{typography.label}"
    rounded: "{rounded.frame}"
    height: "{spacing.stamp-height}"
    padding: "0 7px"
  stamp-battery-low:
    textColor: "{colors.margin-red-text}"
    typography: "{typography.label}"
    rounded: "{rounded.frame}"
    height: "{spacing.stamp-height}"
    padding: "0 7px"
  stamp-battery-critical:
    backgroundColor: "{colors.margin-red}"
    textColor: "{colors.manila-pulled}"
    typography: "{typography.label}"
    rounded: "{rounded.frame}"
    height: "{spacing.stamp-height}"
    padding: "0 7px"
  clock:
    textColor: "{colors.manila-pulled}"
    typography: "{typography.title}"
  agenda-popup:
    backgroundColor: "{colors.oak}"
    textColor: "{colors.manila}"
    typography: "{typography.label}"
    rounded: "{rounded.frame}"
---

# Design System: Card Catalogue

## Overview

**Creative North Star: "The Card Catalogue Drawer Front"**

The bar is the front of a library card-catalogue cabinet. The ground is flat dark oak. Each AeroSpace workspace is a brass-framed drawer label; drawers that hold windows carry a manila slip with the apps typed on it, and the focused drawer's card is pulled out: taller (30pt against 24pt), the brightest manila, frameless, printed in ink. Upcoming and urgent things arrive as rubber stamps (violet for what is due, red for what needs action now). Everything else is printed at half ink.

Density is that of a glanced instrument: one line, 36pt tall, read in under a second. Quantity is carried by length (a value-length underline under each level label), not by numbers alone. State changes snap in a short two-step linear move rather than easing. The world is flat colour only: no textures, no images, no blur, no translucency, no shadows. It replaces, and refuses, the category default of rounded translucent pills with a coloured focus dot.

The bar sits on a notched display (1470pt wide). Nothing occupies the notch; the left cluster lives left of it, the right cluster right of it, and the right cluster must end with at least 10pt to spare before the notch's right edge (about 830pt from the left).

**Key Characteristics:**
- Flat oak ground, manila slips, brass frames; no blur, image or texture.
- One family (American Typewriter) at two sizes; app glyphs from sketchybar-app-font.
- Focus is the pulled card (taller, brightest manila, frameless), never a dot, glow, or colour ring.
- Length carries quantity: 2pt underlines sized to the value.
- Stamps for time and urgency: violet DUE, red battery.
- One named state vocabulary, two-step snaps (about 100ms).

## Colors

A warm, low-key cabinet palette: oak and manila neutrals, brass as the structural line, and two ink colours (red and violet) reserved for meaning.

### Primary
- **Margin Red** (margin-red): the fill of the critical battery stamp. It marks "act now", nothing else.
- **Margin Red Text** (margin-red-text): the legible red for text and outlines on oak: low-battery stamp, NO WIFI, CPU/MEM above 90%.

### Secondary
- **Stamp Violet Ink** (stamp-violet-ink): text of the DUE stamp and the time column in the agenda popup (7:1 on oak).
- **Stamp Violet Rule** (stamp-violet-rule): the DUE stamp's outline (3.3:1, non-text only).
- **Stamp Violet** (stamp-violet): fill of the DUE stamp when the event starts within 10 minutes.

### Neutral
- **Oak** (oak): bar ground and popup ground. Flat, opaque, edge to edge.
- **Oak Track** (oak-track): the empty run of a level underline and the frame of an empty drawer.
- **Manila** (manila): default text, used in the agenda popup rows.
- **Manila Filed** (manila-filed): slip of a drawer that holds windows.
- **Manila Pulled** (manila-pulled): slip of the focused drawer; the full-ink text of the front app name and the clock; text on filled stamps; CPU/MEM above 70%.
- **Ink** (ink): numerals and app glyphs printed on a slip (same value as oak, by design: slips are printed with the cabinet's own colour).
- **Ink Dim** (ink-dim): half-ink secondary text on oak (5.5:1): level labels and their filled run, quiet battery, media, empty drawer numerals.
- **Brass** (brass): the 2pt frame of every slip and the popup border (5.1:1).

### Named Rules
**The Two Inks Rule.** Red means act now; violet means time. Neither appears decoratively, and no third accent is introduced.

**The Half Ink Rule.** At rest, everything right of the notch except the clock is ink-dim. An item rises to manila-pulled or a red tone only when its value crosses a threshold (70% / 90% load, 20% / 10% battery, link down).

## Typography

**Display Font:** American Typewriter (macOS bundled)
**Label/Mono Font:** American Typewriter Semibold
**App glyphs:** sketchybar-app-font (app icons only)

**Character:** A typewritten index card: slab-serifed, slightly irregular, upper-case for labels and stamps, so the bar reads as typed onto slips rather than rendered by a UI kit.

### Hierarchy
- **Title** (Bold 700, 13pt): workspace numerals, front app name, clock. The things read first.
- **Label** (Semibold 600, 11pt, upper case for system values): level labels (VOL 50, CPU 15, MEM 42, WIFI), stamps (DUE 14:30 · QUARTER…, BATT 12%), agenda rows.
- **App glyphs** (15pt): app icons on slips and before the media title.

### Named Rules
**The Two Sizes Rule.** Type comes in exactly two sizes, 13 and 11. Hierarchy beyond that is carried by ink (pulled, dim, red, violet), never by a third size or a second family.

**The Typed Upper Case Rule.** System values, stamps and the clock are upper case ("00:37 TUE 22 DEC", "DUE 14:30"); names that come from the user's content (front app, track title, agenda titles) keep their own case, except the stamp title, which is upper-cased.

## Layout

One 36pt row, flat to the top edge, insets 10pt left and 26pt right. Items sit 4pt apart (4pt item padding, 4pt icon and label padding), slips 3pt apart.

- **Left of the notch:** six drawer slips, then the front app name 10pt further out.
- **Right of the notch**, read right to left: clock (flush, no trailing pad), battery stamp, the four levels (WIFI, MEM, CPU, VOL), now playing, DUE stamp.
- **Notch clearance:** the right cluster must end at least 10pt short of the notch (notch right edge about 830pt on a 1470pt display). To hold this, the DUE stamp title is cut to 8 characters and the media title to 18, both at a word boundary ending in "…", with trailing spaces and hyphens trimmed. While a DUE stamp shows, media hides entirely: the stamp outranks it.
- **Levels:** each is 46pt wide; the label sits 3pt above centre and registers flush-left with the left end of its underline. The underline is 2pt high at 8pt below centre.

### Named Rules
**The Clear Notch Rule.** Nothing sits in the notch, and the right cluster keeps a 10pt margin from it. When content would push past that margin, shorten or hide by rank, never shrink type.

**The Flush Register Rule.** A level's label and its underline share one left edge. (SketchyBar ignores centre alignment when the label box overlaps the slider via negative padding, so the registration is flush-left by construction.)

## Elevation & Depth

None. The bar has no shadow, no blur, no translucency (bar shadow off, blur radius 0, opaque oak). Depth is conveyed by size and tone only: the focused card is taller and brighter, as a card pulled up out of the drawer toward the reader.

### Named Rules
**The Pulled Card Rule.** The only depth cue is the focused card's extra height (30pt vs 24pt). Do not add shadows, glows or lifts to imply depth.

## Shapes

Frames are 2pt brass borders with a barely softened 3pt corner: the slip, the stamps and the popup all share it. Rules are square (0 radius): the 2pt level underlines. The bar itself is square-cornered, full width, no margin.

## Components

### Drawer Slips (workspaces)
The signature component. Each is 24pt high, 2pt frame, 3pt corners, numeral padded 8pt left and 6pt right (8pt when empty), app glyphs 0pt left and 8pt right, glyphs dropped 1pt.
- **Empty:** no fill, oak-track frame, ink-dim numeral. A bare frame.
- **Filed:** manila-filed fill, brass frame, ink numeral and ink app glyphs.
- **Pulled (focused):** 30pt tall, manila-pulled fill with a matching frame (reads frameless), ink numeral and glyphs, no offset. Height animates with the snap on workspace change.
- **Click:** switches to that workspace.

### Front App
Title type in manila-pulled, no frame. The name of the focused app, 10pt clear of the last slip.

### Levels (VOL, CPU, MEM, WIFI)
Label type in ink-dim over a 2pt underline 46pt wide; the oak-track run is the remainder, the filled run is the value in the label's colour. CPU and MEM tone to manila-pulled above 70% and margin-red-text above 90%. WIFI shows a full run when linked and "NO WIFI" in margin-red-text with an empty run when not. VOL reads "MUTE" with an empty run when muted; its underline is a live slider that sets volume on click.

### Stamps (DUE, battery)
20pt high, 2pt frame, 3pt corners, label type padded 7pt each side.
- **DUE (outlined):** violet-rule frame, violet-ink text: "DUE HH:MM · TITLE…", shown when the next event is within 12 hours; "NOW" once started.
- **DUE imminent (filled):** stamp-violet fill and frame, manila-pulled text, within 10 minutes of start.
- **Battery quiet:** no frame, ink-dim "BATT 64%" or "CHG 64%".
- **Battery low (≤20%, discharging):** outlined in margin-red-text, margin-red-text text.
- **Battery critical (≤10%, discharging):** margin-red fill and frame, manila-pulled text.

### Now Playing
Ink-dim app glyph and ink-dim label-type title (max 18 characters, word-boundary "…"). Hidden when nothing plays and whenever a DUE stamp shows. Click toggles play/pause.

### Clock and Agenda Popup
Clock: title type in manila-pulled, "00:37 TUE 22 DEC". Click opens the agenda: oak ground, 2pt brass frame, 3pt corners, 4pt below the bar, right-aligned. Rows in label type: a 48pt violet-ink time column, then the title in manila; "Nothing else today" when empty. Closes on mouse exit.

### Motion
State changes snap linearly over 6 frames (about 100ms), applied to slips, stamps and levels. No slow easing, no springs.

## Do's and Don'ts

### Do:
- **Do** keep the ground flat opaque oak edge to edge, with bar shadow off and blur 0.
- **Do** mark focus with the pulled card alone: 30pt height, manila-pulled fill and frame, ink type. Keep red out of it.
- **Do** draw an empty drawer as a bare oak-track frame with an ink-dim numeral.
- **Do** carry quantity as a 2pt underline sized to the value, with the label flush-left over its left end.
- **Do** keep the right cluster at least 10pt clear of the notch; shorten text at a word boundary with "…" (DUE title 8, media 18) and hide media while a stamp shows.
- **Do** use exactly two type sizes (13 Bold, 11 Semibold) of American Typewriter.
- **Do** animate state with the two-step linear snap (6 frames).
- **Do** write `"${var}…"` (braced) before any multibyte character in bash 3.2 scripts, and keep suffix-pattern trimming ASCII-only.

### Don't:
- **Don't** use rounded translucent pills or a coloured focus dot.
- **Don't** add blur, transparency, textures, images or shadows to the bar or popup.
- **Don't** use red or violet decoratively; red is focus or act-now, violet is time.
- **Don't** introduce a third type size or a second text family.
- **Don't** place anything in the notch or shrink type to fit beside it.
- **Don't** rely on centre alignment for a label overlapping a slider; SketchyBar renders it flush-left.
