{inputs}: {
  imports = [
    inputs.noctalia.homeModules.default
    (import ./desktop-base.nix {inherit inputs;})
    ./themes/catppuccin.nix
  ];
}
