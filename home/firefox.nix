{
  config,
  lib,
  pkgs,
  ...
}: let
  profiles = lib.sort (a: b: a.id < b.id) (lib.attrValues config.programs.firefox.profiles);
  profileNames = map (profile: profile.name) profiles;
  profileLauncher = pkgs.writeShellScriptBin "firefox-profile-launcher" ''
    profile="$(printf '%s\n' ${lib.escapeShellArgs profileNames} | ${pkgs.fuzzel}/bin/fuzzel --dmenu --prompt='Firefox profile: ')" || exit 0
    [[ -n "$profile" ]] || exit 0
    exec ${pkgs.firefox}/bin/firefox --new-instance -P "$profile" "$@"
  '';
in {
  programs.firefox = {
    enable = true;
    configPath = ".mozilla/firefox";
  };

  home.packages = [profileLauncher];
}
