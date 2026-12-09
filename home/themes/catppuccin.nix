{
  config,
  lib,
  pkgs,
  ...
}: let
  noctaliaSettings =
    lib.recursiveUpdate
    (builtins.fromJSON (builtins.readFile ../../files/themes/catppuccin/noctalia.json))
    {
      general.avatarImage = "${config.home.homeDirectory}/.face";
      wallpaper.directory = "${config.home.homeDirectory}/Pictures/Wallpapers";
    };
  noctaliaSettingsFile = pkgs.writeText "noctalia-settings.json" (builtins.toJSON noctaliaSettings);
in {
  programs.starship.settings.palette = lib.mkForce "catppuccin_mocha";
  programs.tmux.extraConfig = lib.mkAfter ''
    set -g status-style "bg=#1e1e2e,fg=#a6adc8"
    set -g status-left "#[bg=#89b4fa,fg=#1e1e2e,bold] #S #[bg=#1e1e2e,fg=#89b4fa]"
    set -g status-right-style "fg=#94e2d5"
    set -g window-status-separator ""
    set -g window-status-format "#[fg=#6c7086] #I:#W "
    set -g window-status-current-format "#[bg=#313244,fg=#cdd6f4,bold] #I:#W "
    set -g window-status-activity-style "fg=#f9e2af,bold"
    set -g pane-border-style "fg=#45475a"
    set -g pane-active-border-style "fg=#89b4fa"
    set -g message-style "bg=#313244,fg=#cdd6f4"
    set -g message-command-style "bg=#313244,fg=#f9e2af"
    set -g mode-style "bg=#89b4fa,fg=#1e1e2e"
    set -g clock-mode-colour "#f9e2af"
  '';

  programs.niri.settings = {
    animations.enable = false;
    layout.tab-indicator = {
      enable = true;
      width = 8;
      gap = 8;
      length.total-proportion = 1.0;
      position = "top";
      place-within-column = true;
      hide-when-single-tab = true;
    };
  };

  fonts.fontconfig = {
    enable = true;
    defaultFonts.monospace = ["Hack Nerd Font Mono"];
  };

  home.sessionVariables = {
    GTK_THEME = "catppuccin-mocha-blue-standard";
  };
  home.pointerCursor = {
    enable = true;
    name = "Bibata-Modern-Ice";
    package = pkgs."bibata-cursors";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  gtk = {
    enable = true;
    theme = {
      name = "catppuccin-mocha-blue-standard";
      package = pkgs.catppuccin-gtk.override {
        accents = ["blue"];
        size = "standard";
        variant = "mocha";
      };
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.catppuccin-papirus-folders.override {
        accent = "blue";
        flavor = "mocha";
      };
    };
    gtk3.extraConfig.gtk-application-prefer-dark-theme = true;
    gtk4.theme = config.gtk.theme;
    gtk4.extraConfig.gtk-application-prefer-dark-theme = true;
  };

  dconf.settings."org/gnome/desktop/interface" = {
    color-scheme = "prefer-dark";
    gtk-theme = "catppuccin-mocha-blue-standard";
    icon-theme = "Papirus-Dark";
  };

  qt = {
    enable = true;
    platformTheme = {
      name = "kde";
    };
    style = {
      name = "breeze";
    };
  };

  home.file.".config/foot/foot.ini".source = ../../files/themes/catppuccin/foot.ini;
  home.file.".config/fuzzel/fuzzel.ini".source = ../../files/themes/catppuccin/fuzzel.ini;
  home.file.".config/rofi/config.rasi".source = ../../files/themes/catppuccin/rofi/config.rasi;
  home.file.".config/rofi/catppuccin-mocha.rasi".source = ../../files/themes/catppuccin/rofi/catppuccin-mocha.rasi;

  home.file.".config/kdeglobals".text = ''
    [General]
    ColorScheme=BreezeDark
    TerminalApplication=foot
    TerminalService=foot.desktop

    [Icons]
    Theme=Papirus-Dark

    [Colors:View]
    BackgroundAlternate=49,50,68
    BackgroundNormal=30,30,46
    ForegroundActive=203,166,247
    ForegroundInactive=186,194,222
    ForegroundLink=137,180,250
    ForegroundNegative=243,139,168
    ForegroundNeutral=137,180,250
    ForegroundNormal=205,214,244
    ForegroundPositive=137,180,250
    ForegroundVisited=137,180,250
    DecorationFocus=203,166,247
    DecorationHover=203,166,247

    [Colors:Window]
    BackgroundAlternate=49,50,68
    BackgroundNormal=30,30,46
    ForegroundActive=203,166,247
    ForegroundInactive=186,194,222
    ForegroundLink=137,180,250
    ForegroundNegative=243,139,168
    ForegroundNeutral=137,180,250
    ForegroundNormal=205,214,244
    ForegroundPositive=137,180,250
    ForegroundVisited=137,180,250
    DecorationFocus=203,166,247
    DecorationHover=203,166,247

    [Colors:Button]
    BackgroundAlternate=49,50,68
    BackgroundNormal=30,30,46
    ForegroundActive=203,166,247
    ForegroundInactive=186,194,222
    ForegroundLink=137,180,250
    ForegroundNegative=243,139,168
    ForegroundNeutral=137,180,250
    ForegroundNormal=205,214,244
    ForegroundPositive=137,180,250
    ForegroundVisited=137,180,250
    DecorationFocus=203,166,247
    DecorationHover=203,166,247

    [Colors:Selection]
    BackgroundAlternate=180,190,254
    BackgroundNormal=203,166,247
    ForegroundActive=30,30,46
    ForegroundInactive=186,194,222
    ForegroundLink=137,180,250
    ForegroundNegative=243,139,168
    ForegroundNeutral=137,180,250
    ForegroundNormal=30,30,46
    ForegroundPositive=137,180,250
    ForegroundVisited=137,180,250
    DecorationFocus=203,166,247
    DecorationHover=203,166,247
  '';

  home.packages = [pkgs.nerd-fonts.hack];
  home.file.".config/noctalia/colorschemes/Catppuccin/Catppuccin.json".text = ''
    {
      "dark": {
        "mPrimary": "#cba6f7",
        "mOnPrimary": "#1e1e2e",
        "mSecondary": "#89b4fa",
        "mOnSecondary": "#1e1e2e",
        "mTertiary": "#f9e2af",
        "mOnTertiary": "#1e1e2e",
        "mError": "#f38ba8",
        "mOnError": "#1e1e2e",
        "mSurface": "#1e1e2e",
        "mOnSurface": "#cdd6f4",
        "mHover": "#313244",
        "mOnHover": "#cdd6f4",
        "mSurfaceVariant": "#313244",
        "mOnSurfaceVariant": "#bac2de",
        "mOutline": "#45475a",
        "mShadow": "#11111b",
        "terminal": {
          "background": "#1e1e2e",
          "foreground": "#cdd6f4",
          "cursor": "#cdd6f4",
          "cursorText": "#1e1e2e",
          "selectionBackground": "#cdd6f4",
          "selectionForeground": "#1e1e2e",
          "normal": {
            "black": "#45475a",
            "red": "#f38ba8",
            "green": "#a6e3a1",
            "yellow": "#f9e2af",
            "blue": "#89b4fa",
            "magenta": "#cba6f7",
            "cyan": "#94e2d5",
            "white": "#bac2de"
          },
          "bright": {
            "black": "#585b70",
            "red": "#f38ba8",
            "green": "#a6e3a1",
            "yellow": "#f9e2af",
            "blue": "#89b4fa",
            "magenta": "#cba6f7",
            "cyan": "#94e2d5",
            "white": "#cdd6f4"
          }
        }
      },
      "light": {
        "mPrimary": "#8839ef",
        "mOnPrimary": "#eff1f5",
        "mSecondary": "#1e66f5",
        "mOnSecondary": "#eff1f5",
        "mTertiary": "#df8e1d",
        "mOnTertiary": "#eff1f5",
        "mError": "#d20f39",
        "mOnError": "#eff1f5",
        "mSurface": "#eff1f5",
        "mOnSurface": "#4c4f69",
        "mHover": "#e6e9ef",
        "mOnHover": "#4c4f69",
        "mSurfaceVariant": "#e6e9ef",
        "mOnSurfaceVariant": "#5c5f77",
        "mOutline": "#9ca0b0",
        "mShadow": "#dce0e8",
        "terminal": {
          "background": "#eff1f5",
          "foreground": "#4c4f69",
          "cursor": "#4c4f69",
          "cursorText": "#eff1f5",
          "selectionBackground": "#4c4f69",
          "selectionForeground": "#eff1f5",
          "normal": {
            "black": "#5c5f77",
            "red": "#d20f39",
            "green": "#40a02b",
            "yellow": "#df8e1d",
            "blue": "#1e66f5",
            "magenta": "#8839ef",
            "cyan": "#179299",
            "white": "#acb0be"
          },
          "bright": {
            "black": "#6c6f85",
            "red": "#d20f39",
            "green": "#40a02b",
            "yellow": "#df8e1d",
            "blue": "#1e66f5",
            "magenta": "#8839ef",
            "cyan": "#179299",
            "white": "#4c4f69"
          }
        }
      }
    }
  '';

  # Noctalia rewrites this file, so install a writable copy after Home Manager unlinks old files.
  home.activation.ensureNoctaliaSettings = lib.hm.dag.entryBetween ["reloadSystemd"] ["linkGeneration"] ''
    run install -Dm644 ${noctaliaSettingsFile} "$HOME/.config/noctalia/settings.json"
  '';
}
