# MapMan

A tilt-to-move maze game for phones. Originally written in Pythonista for iOS;
now ported to Godot 4.5.

## Layout

- `godot/` – the live game (Godot 4.5, GDScript). Engine rules: `godot/CLAUDE.md`.
- `Script/` – the original Pythonista game. Frozen reference: read it to check
  how something behaved, never edit it.
- `godot/tools/convert_assets.py` – regenerates `godot/assets/` and `godot/data/`
  from `Script/`. Rerunning it overwrites hand edits to `godot/data/levels.json`
  and `godot/data/tutorial.json` (the crumble and spikes lessons are hand-added).
- `godot/tools/remix.py` – regenerates `godot/data/levels_b.json` (Revision B,
  the second playthrough) from `levels.json`; tune a sheet in
  `godot/tools/remix_overrides.json`, never in `levels_b.json` by hand.
- `android-build` branch – holds only the latest APK for phones. Never commit
  APKs, `.ipa`s or `godot/build/` to master.
- iPhone builds go through TestFlight (Test builds and Release workflows,
  `.github/actions/build-ipa`); the Apple setup is in `CONTRIBUTING.md`.
- `docs/wardrobe/` – the wardrobe of looks MapMan can collect and wear: its
  design and the rules that keep extra parts on him from breaking his
  animations. Read its README before touching looks, releases or how MapMan
  is drawn.
- `docs/web.md` – the web version (browser, hosted on Vercel from the
  `web-master` branch) and what it leaves out. Guard Android-only features
  with `OS.has_feature("web")`.
- `docs/xbox.md` – playing on Xbox: the web version in Edge with a controller
  (left stick, d-pad, A, B, Menu), and what a native console build needs.
- `docs/drafting-table.md` – the on-phone level editor and level codes. Read it
  before touching tiles, `godot/scripts/level_code.gd` or its frozen table.

## Checking your work

IMPORTANT: run `godot/tools/verify.sh` (or the `/verify` skill) before saying a
change to the game is done, and show its summary. Use `--full` when levels or
movement changed. For visual changes, look at the screenshots it saves; only
pass `--update-baseline` when the visual change was intended.

Other commands, from the repo root:

- Import after adding assets: `godot --headless --path godot --import`
- Unit tests only: `godot --headless --path godot -s addons/gut/gut_cmdln.gd`
- Level difficulty numbers: `python3 godot/tools/level_report.py [levels]`
  (`--rev-b` for Revision B; `python3 godot/tools/remix.py --report` puts
  A and B side by side)
- Every screen in every language, with a layout check:
  `godot/tools/i18n_shots.sh [out dir] [locales]` (local only; look at the
  contact sheets it writes). After editing a translation: `python3
  godot/tools/i18n.py`, and `python3 godot/tools/subset_fonts.py <noto dir>`
  if it uses new Arabic or CJK characters.
- Lint: `cd godot && gdlint scripts tests tools && gdformat --check scripts tests tools`

## Commits and releases

Versions are semver (`version.txt`) and come from Conventional Commits; don't
edit `CHANGELOG.md`, `version.txt` or `version/name`/`version/code` by hand.

- PR titles must be conventional (a CI check enforces it and sets the
  `type: …` label; add `area: …` labels from `.github/labels.json`): `feat:` new
  gameplay, levels or menus (minor), `fix:` bugs (patch), `feat!:` or a
  `BREAKING CHANGE:` footer for things like an incompatible save format
  (major); `docs:`, `test:`, `ci:`, `chore:`, `refactor:` don't release.
  Lowercase subject, written for players: "fix: unhide tiles reappear".
- Merge PRs with squash, using the PR title as the commit title
  (`gh api -X PUT repos/danbhala/mapman/pulls/N/merge -f merge_method=squash
  -f commit_title="<PR title> (#N)"`). Commit messages on branches should be
  conventional too.
- release-please keeps a "chore(master): release X.Y.Z" PR open with the next
  version and changelog. Merging it tags `vX.Y.Z`, publishes the GitHub
  Release, and the Release workflow attaches the APK and refreshes the
  `android-build` branch. Only merge it when the user asks for a release, and
  follow the `/release` skill: squash merges only, or the changelog doubles up.

## Workflow

- Skills: `/verify`, `/new-level`, `/custom-level` (a level from a description
  as a code and QR, for playing, not the campaign), `/new-tile`, `/new-look`,
  `/build-apk`, `/commit` (every commit), `/open-pr` (every PR: title, body,
  labels), `/release` (merging and shipping).
- Agents: `level-analyst` for difficulty, `playtester` to review a recorded run,
  `reviewer` for a fresh-eyes check of a multi-file change before it's done.
- Issues come from templates (bug, level, feature) with conventional titles;
  `@claude` in an issue or comment runs Claude in GitHub Actions
  (`.github/workflows/claude.yml`). `CONTRIBUTING.md` is the human version of
  these rules, including repo settings only the owner can change.
- Branch per change, PR into master. Commit as the user's GitHub noreply
  address (`2726152+danbhala@users.noreply.github.com`); their email is private.
- Every PR gets a "MapMan Dev" test APK (Test builds workflow) and a comment
  with its download link, plus a TestFlight build for iPhone once the Apple
  secrets are set (a second comment); master's latest is at
  `https://github.com/danbhala/MapMan/raw/apk-master/MapMan-Dev.apk`. Point the
  user at the PR's link when a change needs trying on the phone. The Play
  build workflow (`.github/workflows/play.yml`, run by hand) makes the signed
  app bundle for Google Play's testing tracks; its secrets are in
  `CONTRIBUTING.md`.
- The user plays on an Android phone (OnePlus 12). Tilt, shake and feel can
  only be judged there: say what to try on the phone after gameplay changes.
