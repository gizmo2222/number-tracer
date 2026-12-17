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
| prefs | index.html | `loadPrefs` | 684-694 | Reads and validates saved settings from localStorage |
| prefs | index.html | `savePrefs` | 696-703 | Saves settings; ignores storage errors |
| setup | index.html | `guideCanvas` | 706-710 | Canvas and context handles, capped device pixel ratio |
| setup | index.html | `init` | 713-754 | Start-up: prefs, theme, picker, listeners for resize, touch, mouse, keyboard |
| setup | index.html | `pickRandom` | 763-765 | A random item of a list (messages, confetti) |
| setup | index.html | `syncControls` | 772-785 | Sets button labels and states from the globals |
| setup | index.html | `resize` | 788-805 | Resizes canvases to the wrap, redraws keeping ink |
| geometry | index.html | `getLetter` | 808-810 | The number on screen, as a string |
| geometry | index.html | `hitRadius` | 817-820 | Finger reach in canvas px: a share of the number's size, between `DETECT_MIN` and `DETECT_RADIUS` |
| geometry | index.html | `letterTransform` | 823-827 | Scale and offset from the 0-100 square to canvas px |
| geometry | index.html | `toLetterSpace` | 829-832 | Canvas px to the 0-100 square |
| geometry | index.html | `fromLetterSpace` | 834-837 | The 0-100 square to canvas px |
| render | index.html | `renderLetter` | 842-862 | Clears and redraws the number, guide and (optionally) the logged ink |
| render | index.html | `updateLetterDisplay` | 864-868 | The number at the top and its label |
| render | index.html | `resetCoverage` | 870-875 | Resets stroke progress, buckets and on/off ink counts |
| render | index.html | `replayInk` | 877-886 | Redraws logged ink after a resize or theme change, without celebrating |
| render | index.html | `drawGuide` | 888-891 | Picks the line or block guide |
| lines mode | index.html | `buildStrokes` | 894-923 | Samples points along each sub-path with a hidden SVG path |
| lines mode | index.html | `drawLineGuide` | 925-958 | Draws strokes, highlights the current one, places the start dot |
| lines mode | index.html | `drawDirectionArrow` | 962-980 | Arrow showing which way the current stroke goes |
| lines mode | index.html | `markCoverageLine` | 1073-1132 | Advances the current stroke's frontier when the finger is near the next points, in order |
| blocks mode | index.html | `buildPixelMap` | 983-1013 | Rasterises the solid number into grid buckets for coverage |
| blocks mode | index.html | `solidAt` | 1016-1018 | Whether the solid number covers a canvas pixel |
| blocks mode | index.html | `drawBlockGuide` | 1020-1043 | Draws the solid number to colour in |
| blocks mode | index.html | `blockStartPoint` | 1047-1060 | Start dot just inside the top of the solid number |
| blocks mode | index.html | `toBucket` | 1062-1064 | Canvas px to a grid bucket key |
| blocks mode | index.html | `markCoverageBlock` | 1134-1162 | Marks buckets under the brush as covered |
| scoring | index.html | `markCoverage` | 1069-1071 | Dispatches to the line or block coverage |
| scoring | index.html | `getCoverage` | 1165-1175 | Share done: strokes traced, or buckets covered |
| scoring | index.html | `isComplete` | 1177-1180 | Whether the number counts as finished |
| scoring | index.html | `accuracy` | 1183-1186 | Share of ink length that landed on the number |
| input | index.html | `canvasPos` | 1190-1193 | A mouse event or a Touch to canvas CSS px |
| input | index.html | `startDraw` | 1203-1209 | Starts a finger stroke and a new ink-log entry |
| input | index.html | `contDraw` | 1211-1215 | Continues the stroke |
| input | index.html | `endDraw` | 1219-1224 | Ends the stroke; the star (or "try again") is judged here, on the finger lifting |
| input | index.html | `paintSegment` | 1226-1256 | Draws one segment on/off colour, counts ink on / off, marks coverage, updates progress |
| input | index.html | `onTouchStart` | 1259-1277 | Touch handlers (prevent scrolling) |
| feedback | index.html | `updateProgress` | 1280-1287 | Progress bar; celebrates when complete and accurate, but not mid-stroke |
| feedback | index.html | `showMessage` | 1292-1303 | Celebration or retry message overlay; hides the ten frame |
| feedback | index.html | `celebrate` | 1309-1318 | Star, confetti, a message and the ten frame; the number stays (the child moves on) |
| feedback | index.html | `showCount` | 1321-1332 | Counting: fills the ten frame with as many dots as the number |
| feedback | index.html | `tryAgain` | 1335-1342 | "Stay on the line" path: message, then a fresh number |
| feedback | index.html | `cancelRetry` | 1344-1349 | Cancels a pending retry timer |
| feedback | index.html | `spawnConfetti` | 1351-1374 | Confetti DOM pieces |
| feedback | index.html | `placeStartHintAt` | 1379-1395 | Positions the pulsing (numbered) start dot |
| controls | index.html | `toggleMode` | 1398-1403 | Lines / Blocks |
| controls | index.html | `prevLetter` | 1407-1411 | Previous / next number (wraps round 0-9) |
| controls | index.html | `adjustSize` | 1418-1423 | Number size step |
| controls | index.html | `pickLetter` | 1425-1430 | Choose a number from the picker |
| controls | index.html | `buildLetterGrid` | 1433-1442 | Builds the ten picker buttons |
| controls | index.html | `openGrid` | 1444-1450 | Opens the picker with the current number marked |
