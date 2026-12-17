# Backlog

Open work for number-tracer, started 2026-12-16 as a sibling of letter-tracer (same engine, digits 0-9 only;
letter-tracer stays untouched). Rows N1-N3 are done at the start; the rest are open.

Size: S under an hour, M a session, L several sessions. Value: 3 high, 1 low. Status: todo,
needs-decision (Nick's call, settings or hands), done, blocked.

| id | item | source | size | value | status |
|---|---|---|---|---|---|
| N1 | Copy letter-tracer's engine, Playwright setup and tools; take out letters, the case button, word mode and the stroke-order note | start | M | 3 | done |
| N2 | Digits 0-9 in Handwriting Without Tears stroke order (1 plain line down, open-top 4, 5 hat last, 8 from the top centre), sourced in README.md | start | S | 3 | done |
| N3 | Counting: after a star, a ten frame with as many dots as the number | start | S | 2 | done |
| N4 | Deploy to metacrystal.com/number-tracer.html: `tools/deploy.ps1` with the site's SSH login (no repo secret), a test-only workflow; then link it from the site's Projects and Steven pages | start | S | 3 | done |
| N5 | Check it by hand on a real phone and a tablet: both modes, every digit, a resize, a rotation, a reload | start | S | 3 | needs-decision |
| N6 | Watch a child trace a few numbers; check the ten frame shows long enough to count (it goes with the message after 1.8 s) and tune if not | N3 | S | 2 | needs-decision |
| N7 | Blocks mode draws digits in the system font (Arial Black), whose 4 is closed at the top while Lines teaches HWT's open 4; draw the Blocks digits from the paths instead, or accept the difference | N2 | M | 1 | done (N13) |
| N8 | Check the digit strokes against a second scheme: Zaner-Bloser's numeral pages (not in its public samples) and HWT's arrow pictures (only its text was read), mainly the direction of 0 and 9 and where 6 starts | N2 | S | 2 | todo |
| N9 | Shapes (circle, square, triangle, star) as a second set, traced the same way | start (out of scope for now) | M | 2 | todo |
| N10 | Run the full mutation check once (`node tools/mutate.mjs --work $env:TEMP\nt-mutants-new`, about an hour) and record the result here | start | S | 1 | todo |
| N11 | Add a licence (the repo has none, like letter-tracer) | start | S | 1 | needs-decision |
| N12 | A closed loop (0, 8) starts wherever the finger meets it going the right way, not only at the top: Nick traced the 0 from elsewhere and needed two laps | Nick's live test | S | 3 | done |
| N13 | Blocks: one pass along the number finishes it. The number is its own path stroked `BLOCK_WIDTH` thick, and the brush there is as wide; balance rules hold one pass (and a 10 px wobble) to a star | Nick | M | 3 | done |

## Decisions (Nick, 2026-12-16)

- Commit, push to GitHub (`gizmo2222/number-tracer`, public like letter-tracer), deploy, and update the
  metacrystal.com pages that link to it.
- Deploy with the metacrystal.com site's existing login, not new secrets for this repo. GitHub secrets cannot
  be read back, so the site's `DEPLOY_KEY` cannot be copied: `tools/deploy.ps1` uploads from Nick's machine
  with the `metacrystal-dh` SSH host instead, and the workflow only runs the tests.

- A sibling app, not a mode inside letter-tracer; letter-tracer is read-only from here.
- One HTML file, no build step, no server code, finger or mouse: as letter-tracer.
- Shapes are out of scope for now (N9).

## Done

- **N1-N3** (2026-12-16): built in one session. The engine is unchanged apart from removals and the ten frame
  (`showCount`); its names keep "letter". Digit strokes: HWT's *Letter Formation Charts* (2008), text only,
  per README.md's table; 0's direction from the OT Toolbox. Letter-tracer's flag 1, slanted 4, and 6 and 8
  starting upper right were changed to match HWT. Suite: 132 Playwright tests green (one per digit in each mode),
  100% of script lines covered; balance run (phone, sizes 0 and 6) breaks no rule. 62 mutants match; not yet run (N10).
