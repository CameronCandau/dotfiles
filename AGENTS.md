# Agent guide

This repository contains reusable, publishable modules. Do not add host names,
user identities, account names, private paths, hardware details, monitor layout,
application inventory, or private assets. Those belong in the private deployment
flake.

## Adding a desktop theme

A theme is an independent Home Manager module. Follow the existing Catppuccin
theme rather than adding a theme framework or selector:

- Put the module at `home/themes/<name>.nix`.
- Put its tracked assets at `files/themes/<name>/`.
- Limit it to presentation: colors, fonts, icons, cursors, Niri decoration and
  animation, launcher/terminal styling, Noctalia appearance, and wallpapers.
- Leave Niri input, key bindings, navigation, packages, outputs, and workspaces
  in `home/desktop-base.nix` or the private deployment, as appropriate.
- Assume the consumer also imports `homeModules.desktopBase`; do not import the
  base or Noctalia again from the theme.
- Export it from `flake.nix` as `homeModules.theme<Name>`.
- Add a Home Manager flake check that imports `desktopBase`, the new theme, and
  `inputs.niri.homeModules.config`.
- Do not change `homeModules.desktop`; it is the legacy Catppuccin compatibility
  bundle. Private deployments should select `desktopBase` plus exactly one theme.

Theme-specific wallpapers may live in `files/themes/<name>/wallpapers/`. Install
that directory through `home.file` and point Noctalia at the installed path under
the user's home directory; do not use a machine-specific absolute path. Only
commit wallpaper files that are original or clearly redistributable, preserve
their license/attribution beside the files, and remove identifying metadata.
Never copy private wallpaper collections into this repository.

Keep the diff confined to the new module/assets, its flake export/check, and the
README module list. Do not add options or shared abstractions until two themes
actually need the same non-trivial mechanism.

## Validation

Run from this repository:

```bash
nix fmt -- --check .
nix flake check --no-build
nix flake check
```

Before committing, inspect `git diff --stat` and `git diff` for accidental private
data and unexpectedly large assets.
