{inputs}: {
  config,
  pkgs,
  ...
}: let
  noctaliaPackage = inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default;
in {
  programs.noctalia-shell = {
    enable = true;
    package = noctaliaPackage;
  };

  programs.niri.settings = {
    input = {
      focus-follows-mouse = {
        enable = true;
        max-scroll-amount = "0%";
      };

      mouse = {
        enable = true;
        accel-profile = "flat";
        accel-speed = -0.6;
      };
    };

    prefer-no-csd = true;

    layout.default-column-width.proportion = 0.66;

    overview.zoom = 0.33;

    binds = with config.lib.niri.actions; {
      "Mod+H".action = focus-column-left;
      "Mod+J".action = focus-window-down;
      "Mod+K".action = focus-window-up;
      "Mod+L".action = focus-column-right;
      "Mod+Ctrl+J".action = move-window-down;
      "Mod+Ctrl+K".action = move-window-up;
      "Mod+Shift+H".action = move-column-left;
      "Mod+Shift+L".action = move-column-right;
      "Mod+Ctrl+H".action = focus-monitor-left;
      "Mod+Ctrl+L".action = focus-monitor-right;
      "Mod+Shift+Ctrl+H".action = move-window-to-monitor-left;
      "Mod+Shift+Ctrl+L".action = move-window-to-monitor-right;
      "Mod+R".action = switch-preset-column-width;
      "Mod+Shift+R".action = set-column-width "100%";
      "Mod+Shift+Slash".action = show-hotkey-overlay;
      "Mod+M".action = maximize-column;
      "Mod+Shift+F".action = fullscreen-window;
      "Mod+O".action = toggle-overview;
      "XF86AudioLowerVolume".action = spawn "wpctl" "set-volume" "@DEFAULT_AUDIO_SINK@" "5%-";
      "XF86AudioRaiseVolume".action = spawn "wpctl" "set-volume" "@DEFAULT_AUDIO_SINK@" "5%+";
      "XF86AudioMute".action = spawn "wpctl" "set-mute" "@DEFAULT_AUDIO_SINK@" "toggle";
      "Mod+BackSpace".action = close-window;
      "Mod+Shift+Q".action = quit;
    };
  };

  home.packages = with pkgs; [
    foot
    fuzzel
    rofi
  ];
}
