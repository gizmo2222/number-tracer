# Doc map

One row per key symbol. Everything lives in `index.html`: CSS in `<style>`, markup in `<body>`, and one
classic `<script>`, so every function below is a global. "Letter" in a name means the number on screen
(names kept from letter-tracer). Check the ranges with `& $HOME\.claude\tools\Test-DocMap.ps1 -Fix`.

| Area | File | Symbol | Lines | What it does |
|---|---|---|---|---|
| styles | index.html | `style` | 9-446 | All CSS: layout, bars, overlays, ten frame, themes via CSS variables, confetti |
| markup | index.html | `body` | 448-506 | Top bar, two stacked canvases, bottom bar, picker / celebration (with `#count-frame`) / theme overlays |
| config | index.html | `DIGITS` | 510-522 | Tuning constants (thresholds, radii, messages, storage key) |
| numbers | index.html | `PATHS_DG` | 528-539 | Number paths 0-9, 0-100 space; each `M` is one stroke, in writing order (HWT) |
| themes | index.html | `THEMES` | 542-579 | Colour sets for Night, Paper, Chalk, Candy |
| themes | index.html | `applyThemeVars` | 585-595 | Writes a theme's colours to CSS variables and `themeColors` |
| themes | index.html | `applyTheme` | 597-601 | Switches theme, saves, redraws keeping ink |
| themes | index.html | `buildThemeOptions` | 603-626 | Builds the swatches in the theme overlay |
| controls | index.html | `openOverlay` | 636-642 | Opens an overlay (picker, themes) and moves focus in; `closeOverlay` puts it back; Escape closes both |
| state | index.html | `digitIndex` | 652-679 | Global state: number, mode, size, stars, strokes, block buckets, ink log |
| prefs | index.html | `loadPrefs` | 683-693 | Reads and validates saved settings from localStorage |
| prefs | index.html | `savePrefs` | 695-702 | Saves settings; ignores storage errors |
| setup | index.html | `guideCanvas` | 705-709 | Canvas and context handles, capped device pixel ratio |
| setup | index.html | `init` | 712-753 | Start-up: prefs, theme, picker, listeners for resize, touch, mouse, keyboard |
| setup | index.html | `pickRandom` | 762-764 | A random item of a list (messages, confetti) |
| setup | index.html | `syncControls` | 771-784 | Sets button labels and states from the globals |
| setup | index.html | `resize` | 787-804 | Resizes canvases to the wrap, redraws keeping ink |
| geometry | index.html | `getLetter` | 807-809 | The number on screen, as a string |
| geometry | index.html | `hitRadius` | 816-819 | Finger reach in canvas px: a share of the number's size, between `DETECT_MIN` and `DETECT_RADIUS` |
| geometry | index.html | `letterTransform` | 822-826 | Scale and offset from the 0-100 square to canvas px |
| geometry | index.html | `toLetterSpace` | 828-831 | Canvas px to the 0-100 square |
| geometry | index.html | `fromLetterSpace` | 833-836 | The 0-100 square to canvas px |
| render | index.html | `renderLetter` | 841-861 | Clears and redraws the number, guide and (optionally) the logged ink |
| render | index.html | `updateLetterDisplay` | 863-867 | The number at the top and its label |
| render | index.html | `resetCoverage` | 869-874 | Resets stroke progress, buckets and on/off ink counts |
| render | index.html | `replayInk` | 876-885 | Redraws logged ink after a resize or theme change, without celebrating |
| render | index.html | `drawGuide` | 887-890 | Picks the line or block guide |
| lines mode | index.html | `buildStrokes` | 893-922 | Samples points along each sub-path with a hidden SVG path |
| lines mode | index.html | `drawLineGuide` | 924-957 | Draws strokes, highlights the current one, places the start dot |
| lines mode | index.html | `drawDirectionArrow` | 961-979 | Arrow showing which way the current stroke goes |
| lines mode | index.html | `markCoverageLine` | 1072-1131 | Advances the current stroke's frontier when the finger is near the next points, in order |
| blocks mode | index.html | `buildPixelMap` | 982-1012 | Rasterises the solid number into grid buckets for coverage |
| blocks mode | index.html | `solidAt` | 1015-1017 | Whether the solid number covers a canvas pixel |
| blocks mode | index.html | `drawBlockGuide` | 1019-1042 | Draws the solid number to colour in |
| blocks mode | index.html | `blockStartPoint` | 1046-1059 | Start dot just inside the top of the solid number |
| blocks mode | index.html | `toBucket` | 1061-1063 | Canvas px to a grid bucket key |
| blocks mode | index.html | `markCoverageBlock` | 1133-1161 | Marks buckets under the brush as covered |
| scoring | index.html | `markCoverage` | 1068-1070 | Dispatches to the line or block coverage |
| scoring | index.html | `getCoverage` | 1164-1174 | Share done: strokes traced, or buckets covered |
| scoring | index.html | `isComplete` | 1176-1179 | Whether the number counts as finished |
| scoring | index.html | `accuracy` | 1182-1185 | Share of ink length that landed on the number |
| input | index.html | `canvasPos` | 1189-1192 | A mouse event or a Touch to canvas CSS px |
| input | index.html | `startDraw` | 1202-1208 | Starts a finger stroke and a new ink-log entry |
| input | index.html | `contDraw` | 1210-1214 | Continues the stroke |
| input | index.html | `endDraw` | 1218-1223 | Ends the stroke; the star (or "try again") is judged here, on the finger lifting |
| input | index.html | `paintSegment` | 1225-1255 | Draws one segment on/off colour, counts ink on / off, marks coverage, updates progress |
| input | index.html | `onTouchStart` | 1258-1276 | Touch handlers (prevent scrolling) |
| feedback | index.html | `updateProgress` | 1279-1286 | Progress bar; celebrates when complete and accurate, but not mid-stroke |
| feedback | index.html | `showMessage` | 1291-1302 | Celebration or retry message overlay; hides the ten frame |
| feedback | index.html | `celebrate` | 1308-1317 | Star, confetti, a message and the ten frame; the number stays (the child moves on) |
| feedback | index.html | `showCount` | 1320-1331 | Counting: fills the ten frame with as many dots as the number |
| feedback | index.html | `tryAgain` | 1334-1341 | "Stay on the line" path: message, then a fresh number |
| feedback | index.html | `cancelRetry` | 1343-1348 | Cancels a pending retry timer |
| feedback | index.html | `spawnConfetti` | 1350-1373 | Confetti DOM pieces |
| feedback | index.html | `placeStartHintAt` | 1378-1394 | Positions the pulsing (numbered) start dot |
| controls | index.html | `toggleMode` | 1397-1402 | Lines / Blocks |
| controls | index.html | `prevLetter` | 1406-1410 | Previous / next number (wraps round 0-9) |
| controls | index.html | `adjustSize` | 1417-1422 | Number size step |
| controls | index.html | `pickLetter` | 1424-1429 | Choose a number from the picker |
| controls | index.html | `buildLetterGrid` | 1432-1441 | Builds the ten picker buttons |
| controls | index.html | `openGrid` | 1443-1449 | Opens the picker with the current number marked |
