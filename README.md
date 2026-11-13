# dotfiles

Reusable NixOS and Home Manager modules for a Niri desktop. Host hardware,
accounts, identities, installed application inventory, services, and machine
layout belong in a separate private deployment flake.

## Modules

- `nixosModules.desktop`: Niri, GDM/GNOME, and desktop portals
- `nixosModules.firefoxPolicies`: Firefox privacy and enterprise policies
- `homeModules.desktopBase`: Niri behavior, Noctalia, and desktop launchers
- `homeModules.themeCatppuccin`: Catppuccin styling for Noctalia, GTK, Qt, terminals, and launchers
- `homeModules.themeKanagawaDragon`: Kanagawa Dragon styling for Noctalia, GTK, Qt, terminals, and launchers
- `homeModules.desktop`: compatibility bundle containing the base and Catppuccin theme
- `homeModules.firefox`: Firefox and a native profile-manager launcher
- `lib.firefoxProfileDefaults`: reusable profile settings, CSS, and search defaults
- `homeModules.cli`: Bash, Git defaults, Helix, Neovim, tmux, Yazi, and related CLI tools
- `homeModules.{sharedCli,helix,neovim,tmux}`: CLI layers for selective use
- Existing i3, X11, and Wayland examples remain available individually

There is deliberately no default or complete-host module. A private flake
chooses which public modules a real machine uses.

## Use

```nix
inputs.dotfiles = {
  url = "github:CameronCandau/dotfiles";
  inputs.nixpkgs.follows = "nixpkgs";
  inputs.home-manager.follows = "home-manager";
};
```

Import only the pieces wanted by the private deployment:

```nix
imports = [
  inputs.dotfiles.homeModules.desktopBase
  inputs.dotfiles.homeModules.themeCatppuccin
  inputs.dotfiles.homeModules.firefox
  inputs.dotfiles.homeModules.cli
];
```

Alternative themes should be independent Home Manager modules. Keep host output
layout, private wallpaper assets, identities, and application inventory in the
deployment flake; keep colors, fonts, widget layouts, and public theme assets
here. A public theme may include redistributable wallpapers under
`files/themes/<name>/wallpapers/`; include their license or attribution and avoid
personal photos or identifying metadata. See `AGENTS.md` for the theme contract.

Keep profile names and paths private by defining native Home Manager profiles in
the deployment flake:

```nix
programs.firefox.profiles.personal = inputs.dotfiles.lib.firefoxProfileDefaults // {
  id = 0;
  name = "personal";
  path = "personal";
  isDefault = true;
};
```

Run `firefox-profile-launcher` to select a native Firefox profile with Fuzzel.

## Validate

```bash
nix fmt -- --check .
nix flake check --no-build
nix flake check
```

Refresh the tracked Noctalia settings snapshot with:

```bash
nix develop -c refresh-noctalia-snapshot
```
