# Doc map

One row per key symbol. Everything lives in `index.html`: CSS in `<style>`, markup in `<body>`, and one
classic `<script>`, so every function below is a global. "Letter" in a name means the number on screen
(names kept from letter-tracer). Check the ranges with `& $HOME\.claude\tools\Test-DocMap.ps1 -Fix`.

| Area | File | Symbol | Lines | What it does |
|---|---|---|---|---|
| styles | index.html | `style` | 9-446 | All CSS: layout, bars, overlays, ten frame, themes via CSS variables, confetti |
| markup | index.html | `body` | 448-506 | Top bar, two stacked canvases, bottom bar, picker / celebration (with `#count-frame`) / theme overlays |
| config | index.html | `DIGITS` | 510-522 | Tuning constants (thresholds, radii, messages, storage key) |
| numbers | index.html | `PATHS_DG` | 531-542 | Number paths 0-9, 0-100 space; each `M` is one stroke, in writing order (HWT) |
| themes | index.html | `THEMES` | 545-582 | Colour sets for Night, Paper, Chalk, Candy |
| themes | index.html | `applyThemeVars` | 588-598 | Writes a theme's colours to CSS variables and `themeColors` |
| themes | index.html | `applyTheme` | 600-604 | Switches theme, saves, redraws keeping ink |
| themes | index.html | `buildThemeOptions` | 606-629 | Builds the swatches in the theme overlay |
| controls | index.html | `openOverlay` | 639-645 | Opens an overlay (picker, themes) and moves focus in; `closeOverlay` puts it back; Escape closes both |
| state | index.html | `digitIndex` | 655-682 | Global state: number, mode, size, stars, strokes, block buckets, ink log |
| prefs | index.html | `loadPrefs` | 687-697 | Reads and validates saved settings from localStorage |
| prefs | index.html | `savePrefs` | 699-706 | Saves settings; ignores storage errors |
| setup | index.html | `guideCanvas` | 709-713 | Canvas and context handles, capped device pixel ratio |
| setup | index.html | `init` | 716-757 | Start-up: prefs, theme, picker, listeners for resize, touch, mouse, keyboard |
| setup | index.html | `pickRandom` | 766-768 | A random item of a list (messages, confetti) |
| setup | index.html | `syncControls` | 775-788 | Sets button labels and states from the globals |
| setup | index.html | `resize` | 791-808 | Resizes canvases to the wrap, redraws keeping ink |
| geometry | index.html | `getLetter` | 811-813 | The number on screen, as a string |
| geometry | index.html | `hitRadius` | 820-823 | Finger reach in canvas px: a share of the number's size, between `DETECT_MIN` and `DETECT_RADIUS` |
| geometry | index.html | `letterTransform` | 826-830 | Scale and offset from the 0-100 square to canvas px |
| geometry | index.html | `toLetterSpace` | 832-835 | Canvas px to the 0-100 square |
| geometry | index.html | `fromLetterSpace` | 837-840 | The 0-100 square to canvas px |
| render | index.html | `renderLetter` | 845-865 | Clears and redraws the number, guide and (optionally) the logged ink |
| render | index.html | `updateLetterDisplay` | 867-871 | The number at the top and its label |
| render | index.html | `resetCoverage` | 873-878 | Resets stroke progress, buckets and on/off ink counts |
| render | index.html | `replayInk` | 880-889 | Redraws logged ink after a resize or theme change, without celebrating |
| render | index.html | `drawGuide` | 891-894 | Picks the line or block guide |
| lines mode | index.html | `buildStrokes` | 897-926 | Samples points along each sub-path with a hidden SVG path |
| lines mode | index.html | `drawLineGuide` | 928-961 | Draws strokes, highlights the current one, places the start dot |
| lines mode | index.html | `drawDirectionArrow` | 965-983 | Arrow showing which way the current stroke goes |
| lines mode | index.html | `markCoverageLine` | 1066-1125 | Advances the current stroke's frontier when the finger is near the next points, in order |
| blocks mode | index.html | `buildPixelMap` | 986-1016 | Strokes the number's path `BLOCK_WIDTH` thick into a map and grid buckets for coverage |
| blocks mode | index.html | `blockWidth` | 1013-1015 | The solid number's thickness (and the Blocks brush width) in canvas px |
| blocks mode | index.html | `strokeBlock` | 1018-1026 | Strokes the number's path thick, round ends and joins |
| blocks mode | index.html | `solidAt` | 1029-1031 | Whether the solid number covers a canvas pixel |
| blocks mode | index.html | `drawBlockGuide` | 1033-1046 | Draws the solid number to colour in |
| blocks mode | index.html | `blockStartPoint` | 1049-1053 | Start dot where the number's first stroke starts |
| blocks mode | index.html | `toBucket` | 1055-1057 | Canvas px to a grid bucket key |
| blocks mode | index.html | `markCoverageBlock` | 1127-1155 | Marks buckets under the brush as covered |
| scoring | index.html | `markCoverage` | 1062-1064 | Dispatches to the line or block coverage |
| scoring | index.html | `getCoverage` | 1158-1168 | Share done: strokes traced, or buckets covered |
| scoring | index.html | `isComplete` | 1170-1173 | Whether the number counts as finished |
| scoring | index.html | `accuracy` | 1176-1179 | Share of ink length that landed on the number |
| input | index.html | `canvasPos` | 1183-1186 | A mouse event or a Touch to canvas CSS px |
| input | index.html | `startDraw` | 1196-1202 | Starts a finger stroke and a new ink-log entry |
| input | index.html | `contDraw` | 1204-1208 | Continues the stroke |
| input | index.html | `endDraw` | 1212-1217 | Ends the stroke; the star (or "try again") is judged here, on the finger lifting |
| input | index.html | `paintSegment` | 1219-1249 | Draws one segment on/off colour, counts ink on / off, marks coverage, updates progress |
| input | index.html | `onTouchStart` | 1252-1270 | Touch handlers (prevent scrolling) |
| feedback | index.html | `updateProgress` | 1273-1280 | Progress bar; celebrates when complete and accurate, but not mid-stroke |
| feedback | index.html | `showMessage` | 1285-1296 | Celebration or retry message overlay; hides the ten frame |
| feedback | index.html | `celebrate` | 1302-1311 | Star, confetti, a message and the ten frame; the number stays (the child moves on) |
| feedback | index.html | `showCount` | 1314-1325 | Counting: fills the ten frame with as many dots as the number |
| feedback | index.html | `tryAgain` | 1328-1335 | "Stay on the line" path: message, then a fresh number |
| feedback | index.html | `cancelRetry` | 1337-1342 | Cancels a pending retry timer |
| feedback | index.html | `spawnConfetti` | 1344-1367 | Confetti DOM pieces |
| feedback | index.html | `placeStartHintAt` | 1372-1388 | Positions the pulsing (numbered) start dot |
| controls | index.html | `toggleMode` | 1391-1396 | Lines / Blocks |
| controls | index.html | `prevLetter` | 1400-1404 | Previous / next number (wraps round 0-9) |
| controls | index.html | `adjustSize` | 1411-1416 | Number size step |
| controls | index.html | `pickLetter` | 1418-1423 | Choose a number from the picker |
| controls | index.html | `buildLetterGrid` | 1426-1435 | Builds the ten picker buttons |
| controls | index.html | `openGrid` | 1437-1443 | Opens the picker with the current number marked |
