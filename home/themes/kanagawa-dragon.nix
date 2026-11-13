{
  config,
  lib,
  pkgs,
  ...
}: let
  kanagawaGtk = pkgs.stdenvNoCC.mkDerivation {
    pname = "kanagawa-gtk-theme";
    version = "0-unstable-55ca4ba";

    src = pkgs.fetchFromGitHub {
      owner = "Fausto-Korpsvart";
      repo = "Kanagawa-GKT-Theme";
      rev = "55ca4ba249eba21f861b9866b71ab41bb8930318";
      hash = "sha256-UdMoMx2DoovcxSp/zBZ3PRv/Qpj+prd0uPm1gmdak2E=";
    };

    nativeBuildInputs = [pkgs.sassc];
    dontBuild = true;

    installPhase = ''
      runHook preInstall

      mkdir -p "$out/share/themes"
      cd themes
      patchShebangs install.sh
      HOME="$TMPDIR" ./install.sh \
        --dest "$out/share/themes" \
        --name Kanagawa \
        --theme default \
        --color dark \
        --size standard \
        --tweaks dragon

      runHook postInstall
    '';

    meta = {
      description = "GTK theme with the Kanagawa Dragon colour palette";
      homepage = "https://github.com/Fausto-Korpsvart/Kanagawa-GKT-Theme";
      license = lib.licenses.gpl3Only;
      platforms = lib.platforms.linux;
    };
  };
in {
  programs.helix.settings.theme = "kanagawa-dragon";
  programs.starship.settings = {
    palette = lib.mkForce "kanagawa_dragon";
    palettes.kanagawa_dragon = {
      base = "#181616";
      mantle = "#12120f";
      surface0 = "#282727";
      text = "#c5c9c5";
      peach = "#b6927b";
      green = "#8a9a7b";
      teal = "#8ea4a2";
      blue = "#8ba4b0";
      purple = "#a292a3";
      red = "#c4746e";
      lavender = "#949fb5";
    };
  };
  programs.tmux.extraConfig = lib.mkAfter ''
    set -g status-style "bg=#181616,fg=#a6a69c"
    set -g status-left "#[bg=#8ba4b0,fg=#181616,bold] #S #[bg=#181616,fg=#8ba4b0]"
    set -g status-right-style "fg=#8ea4a2"
    set -g window-status-separator ""
    set -g window-status-format "#[fg=#737c73] #I:#W "
    set -g window-status-current-format "#[bg=#282727,fg=#c5c9c5,bold] #I:#W "
    set -g window-status-activity-style "fg=#c4b28a,bold"
    set -g pane-border-style "fg=#393836"
    set -g pane-active-border-style "fg=#8ba4b0"
    set -g message-style "bg=#282727,fg=#c5c9c5"
    set -g message-command-style "bg=#282727,fg=#c4b28a"
    set -g mode-style "bg=#8ba4b0,fg=#181616"
    set -g clock-mode-colour "#c4b28a"
  '';

  programs.niri.settings.layout = {
    focus-ring = {
      enable = true;
      width = 3;
      active.color = "#8ba4b0";
      inactive.color = "#393836";
      urgent.color = "#c4746e";
    };
    tab-indicator = {
      enable = true;
      width = 8;
      gap = 8;
      length.total-proportion = 1.0;
      position = "top";
      place-within-column = true;
      hide-when-single-tab = true;
      active.color = "#8ba4b0";
      inactive.color = "#393836";
      urgent.color = "#c4746e";
    };
  };

  fonts.fontconfig = {
    enable = true;
    defaultFonts.monospace = ["Hack Nerd Font Mono"];
  };

  home.sessionVariables.GTK_THEME = "Kanagawa-Dark-Dragon";
  home.pointerCursor = {
    name = "Bibata-Modern-Ice";
    package = pkgs.bibata-cursors;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  gtk = {
    enable = true;
    theme = {
      name = "Kanagawa-Dark-Dragon";
      package = kanagawaGtk;
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    gtk3.extraConfig.gtk-application-prefer-dark-theme = true;
    gtk4.theme = config.gtk.theme;
    gtk4.extraConfig.gtk-application-prefer-dark-theme = true;
  };

  dconf.settings."org/gnome/desktop/interface" = {
    color-scheme = "prefer-dark";
    gtk-theme = "Kanagawa-Dark-Dragon";
    icon-theme = "Papirus-Dark";
  };

  qt = {
    enable = true;
    platformTheme.name = "kde";
    style.name = "breeze";
  };

  home.file = {
    ".config/foot/foot.ini".source = ../../files/themes/kanagawa-dragon/foot.ini;
    ".config/fuzzel/fuzzel.ini".source = ../../files/themes/kanagawa-dragon/fuzzel.ini;
    ".config/rofi/config.rasi".source = ../../files/themes/kanagawa-dragon/rofi/config.rasi;
    ".config/rofi/kanagawa-dragon.rasi".source = ../../files/themes/kanagawa-dragon/rofi/kanagawa-dragon.rasi;
    ".config/noctalia/colorschemes/Kanagawa-Dragon/Kanagawa-Dragon.json".source = ../../files/themes/kanagawa-dragon/noctalia.json;
    ".config/kdeglobals".text = ''
      [General]
      ColorScheme=BreezeDark
      TerminalApplication=foot
      TerminalService=foot.desktop

      [Icons]
      Theme=Papirus-Dark

      [Colors:View]
      BackgroundAlternate=40,39,39
      BackgroundNormal=24,22,22
      ForegroundActive=139,164,176
      ForegroundInactive=166,166,156
      ForegroundLink=139,164,176
      ForegroundNegative=196,116,110
      ForegroundNeutral=196,178,138
      ForegroundNormal=197,201,197
      ForegroundPositive=138,154,123
      ForegroundVisited=162,146,163
      DecorationFocus=139,164,176
      DecorationHover=142,164,162

      [Colors:Window]
      BackgroundAlternate=40,39,39
      BackgroundNormal=24,22,22
      ForegroundActive=139,164,176
      ForegroundInactive=166,166,156
      ForegroundLink=139,164,176
      ForegroundNegative=196,116,110
      ForegroundNeutral=196,178,138
      ForegroundNormal=197,201,197
      ForegroundPositive=138,154,123
      ForegroundVisited=162,146,163
      DecorationFocus=139,164,176
      DecorationHover=142,164,162

      [Colors:Button]
      BackgroundAlternate=57,56,54
      BackgroundNormal=40,39,39
      ForegroundActive=139,164,176
      ForegroundInactive=166,166,156
      ForegroundLink=139,164,176
      ForegroundNegative=196,116,110
      ForegroundNeutral=196,178,138
      ForegroundNormal=197,201,197
      ForegroundPositive=138,154,123
      ForegroundVisited=162,146,163
      DecorationFocus=139,164,176
      DecorationHover=142,164,162

      [Colors:Selection]
      BackgroundAlternate=45,79,103
      BackgroundNormal=139,164,176
      ForegroundActive=24,22,22
      ForegroundInactive=57,56,54
      ForegroundLink=24,22,22
      ForegroundNegative=24,22,22
      ForegroundNeutral=24,22,22
      ForegroundNormal=24,22,22
      ForegroundPositive=24,22,22
      ForegroundVisited=24,22,22
      DecorationFocus=139,164,176
      DecorationHover=142,164,162
    '';
  };

  home.activation.kanagawaDragonNoctaliaSettings = lib.hm.dag.entryAfter ["writeBoundary"] ''
    settings="$HOME/.config/noctalia/settings.json"
    install -d "$(dirname "$settings")"
    if [[ -f "$settings" ]]; then
      source="$settings"
    else
      source=${pkgs.writeText "noctalia-empty-settings.json" "{}"}
    fi
    ${pkgs.jq}/bin/jq \
      '.colorSchemes = ((.colorSchemes // {}) + {
        darkMode: true,
        predefinedScheme: "Kanagawa-Dragon",
        schedulingMode: "off",
        syncGsettings: true,
        useWallpaperColors: false
      })' \
      "$source" > "$settings.new"
    mv "$settings.new" "$settings"
  '';

  home.packages = [pkgs.nerd-fonts.hack];
}
