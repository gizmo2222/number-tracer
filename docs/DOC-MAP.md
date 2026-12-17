# Doc map

One row per key symbol. Everything lives in `index.html`: CSS in `<style>`, markup in `<body>`, and one
classic `<script>`, so every function below is a global. "Letter" in a name means the number on screen
(names kept from letter-tracer). Check the ranges with `& $HOME\.claude\tools\Test-DocMap.ps1 -Fix`.

| Area | File | Symbol | Lines | What it does |
|---|---|---|---|---|
| styles | index.html | `style` | 9-446 | All CSS: layout, bars, overlays, ten frame, themes via CSS variables (incl. start dot, ten-frame cells, overlay headings), landscape-phone celebration, confetti |
| markup | index.html | `body` | 463-521 | Top bar, two stacked canvases, bottom bar, picker / celebration (with `#count-frame`) / theme overlays |
| config | index.html | `DIGITS` | 525-537 | Tuning constants (thresholds, radii, messages, storage key) |
| numbers | index.html | `PATHS_DG` | 546-557 | Number paths 0-9, 0-100 space; each `M` is one stroke, in writing order (HWT) |
| themes | index.html | `THEMES` | 560-601 | Colour sets for Night, Paper, Chalk, Candy |
| themes | index.html | `applyThemeVars` | 607-617 | Writes a theme's colours to CSS variables and `themeColors` |
| themes | index.html | `applyTheme` | 619-623 | Switches theme, saves, redraws keeping ink |
| themes | index.html | `buildThemeOptions` | 625-648 | Builds the swatches in the theme overlay |
| controls | index.html | `openOverlay` | 658-664 | Opens an overlay (picker, themes) and moves focus in; `closeOverlay` puts it back; Escape closes both |
| state | index.html | `digitIndex` | 674-701 | Global state: number, mode, size, stars, strokes, block buckets, ink log |
| prefs | index.html | `loadPrefs` | 706-716 | Reads and validates saved settings from localStorage |
| prefs | index.html | `savePrefs` | 718-725 | Saves settings; ignores storage errors |
| setup | index.html | `guideCanvas` | 728-732 | Canvas and context handles, capped device pixel ratio |
| setup | index.html | `init` | 735-776 | Start-up: prefs, theme, picker, listeners for resize, touch, mouse, keyboard |
| setup | index.html | `pickRandom` | 785-787 | A random item of a list (messages, confetti) |
| setup | index.html | `syncControls` | 794-807 | Sets button labels and states from the globals |
| setup | index.html | `resize` | 810-827 | Resizes canvases to the wrap, redraws keeping ink |
| geometry | index.html | `getLetter` | 830-832 | The number on screen, as a string |
| geometry | index.html | `hitRadius` | 839-842 | Finger reach in canvas px: a share of the number's size, between `DETECT_MIN` and `DETECT_RADIUS` |
| geometry | index.html | `letterTransform` | 845-849 | Scale and offset from the 0-100 square to canvas px |
| geometry | index.html | `toLetterSpace` | 851-854 | Canvas px to the 0-100 square |
| geometry | index.html | `fromLetterSpace` | 856-859 | The 0-100 square to canvas px |
| render | index.html | `renderLetter` | 864-888 | Clears and redraws the number, guide and (optionally) the logged ink; a fresh start also ends a stroke in progress and hides the message and ten frame |
| render | index.html | `updateLetterDisplay` | 891-895 | The number at the top and its label |
| render | index.html | `resetCoverage` | 897-902 | Resets stroke progress, buckets and on/off ink counts |
| render | index.html | `replayInk` | 904-913 | Redraws logged ink after a resize or theme change, without celebrating |
| render | index.html | `drawGuide` | 915-918 | Picks the line or block guide |
| lines mode | index.html | `buildStrokes` | 921-950 | Samples points along each sub-path with a hidden SVG path |
| lines mode | index.html | `drawLineGuide` | 952-985 | Draws strokes, highlights the current one, places the start dot |
| lines mode | index.html | `drawDirectionArrow` | 990-1014 | Arrow showing which way the current stroke goes, 13 units past its start; returns its centre |
| lines mode | index.html | `markCoverageLine` | 1097-1156 | Advances the current stroke's frontier when the finger is near the next points, in order |
| blocks mode | index.html | `buildPixelMap` | 1017-1047 | Strokes the number's path `BLOCK_WIDTH` thick into a map and grid buckets for coverage |
| blocks mode | index.html | `blockWidth` | 1044-1046 | The solid number's thickness (and the Blocks brush width) in canvas px |
| blocks mode | index.html | `strokeBlock` | 1049-1057 | Strokes the number's path thick, round ends and joins |
| blocks mode | index.html | `solidAt` | 1060-1062 | Whether the solid number covers a canvas pixel |
| blocks mode | index.html | `drawBlockGuide` | 1064-1077 | Draws the solid number to colour in |
| blocks mode | index.html | `blockStartPoint` | 1080-1084 | Start dot where the number's first stroke starts |
| blocks mode | index.html | `toBucket` | 1086-1088 | Canvas px to a grid bucket key |
| blocks mode | index.html | `markCoverageBlock` | 1158-1186 | Marks buckets under the brush as covered |
| scoring | index.html | `markCoverage` | 1093-1095 | Dispatches to the line or block coverage |
| scoring | index.html | `getCoverage` | 1189-1199 | Share done: strokes traced, or buckets covered |
| scoring | index.html | `isComplete` | 1201-1204 | Whether the number counts as finished |
| scoring | index.html | `accuracy` | 1207-1210 | Share of ink length that landed on the number |
| input | index.html | `canvasPos` | 1214-1217 | A mouse event or a Touch to canvas CSS px |
| input | index.html | `startDraw` | 1227-1233 | Starts a finger stroke and a new ink-log entry |
| input | index.html | `contDraw` | 1235-1239 | Continues the stroke |
| input | index.html | `endDraw` | 1243-1248 | Ends the stroke; the star (or "try again") is judged here, on the finger lifting |
| input | index.html | `paintSegment` | 1250-1280 | Draws one segment on/off colour, counts ink on / off, marks coverage, updates progress |
| input | index.html | `onTouchStart` | 1283-1301 | Touch handlers (prevent scrolling) |
| feedback | index.html | `updateProgress` | 1304-1311 | Progress bar; celebrates when complete and accurate, but not mid-stroke |
| feedback | index.html | `showMessage` | 1316-1327 | Celebration or retry message overlay; hides the ten frame |
| feedback | index.html | `celebrate` | 1334-1343 | Star, confetti, a message and the ten frame; the number stays (the child moves on) |
| feedback | index.html | `showCount` | 1346-1357 | Counting: fills the ten frame with as many dots as the number |
| feedback | index.html | `tryAgain` | 1360-1367 | "Stay on the line" path: message, then a fresh number |
| feedback | index.html | `cancelRetry` | 1369-1374 | Cancels a pending retry timer |
| feedback | index.html | `spawnConfetti` | 1376-1399 | Confetti DOM pieces |
| feedback | index.html | `placeStartHintAt` | 1404-1420 | Positions the pulsing (numbered) start dot |
| controls | index.html | `toggleMode` | 1423-1428 | Lines / Blocks |
| controls | index.html | `prevLetter` | 1432-1436 | Previous / next number (wraps round 0-9) |
| controls | index.html | `adjustSize` | 1443-1448 | Number size step |
| controls | index.html | `pickLetter` | 1450-1455 | Choose a number from the picker |
| controls | index.html | `buildLetterGrid` | 1458-1467 | Builds the ten picker buttons |
| controls | index.html | `openGrid` | 1469-1475 | Opens the picker with the current number marked |
