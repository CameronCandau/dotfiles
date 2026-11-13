{
  description = "Reusable NixOS and Home Manager modules";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    niri = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia.url = "github:noctalia-dev/noctalia/legacy-v4";
  };

  outputs = inputs @ {
    self,
    home-manager,
    nixpkgs,
    ...
  }: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
      config.allowUnfree = true;
    };
    refreshNoctaliaSnapshot = pkgs.writeShellApplication {
      name = "refresh-noctalia-snapshot";
      runtimeInputs = with pkgs; [coreutils jq];
      text = builtins.readFile ./scripts/refresh-noctalia-snapshot.sh;
    };
  in {
    nixosModules = {
      desktop = {
        imports = [
          inputs.niri.nixosModules.niri
          ./nixos/desktop.nix
        ];
      };
      firefoxPolicies = import ./nixos/firefox-policies.nix;
    };

    homeModules = {
      cli = import ./home/core.nix;
      sharedCli = import ./home/shared-cli.nix;
      helix = import ./home/helix.nix;
      neovim = import ./home/neovim.nix;
      tmux = import ./home/tmux.nix;
      x11Userland = import ./home/x11-userland.nix;
      desktopI3 = import ./home/desktop-i3.nix;
      classicI3 = import ./home/classic-i3.nix;
      waylandBase = import ./home/wayland-base.nix;
      desktopBase = {
        imports = [
          inputs.noctalia.homeModules.default
          (import ./home/desktop-base.nix {inherit inputs;})
        ];
      };
      themeCatppuccin = import ./home/themes/catppuccin.nix;
      themeKanagawaDragon = import ./home/themes/kanagawa-dragon.nix;
      desktop = import ./home/desktop.nix {inherit inputs;};
      firefox = import ./home/firefox.nix;
    };

    lib.firefoxProfileDefaults = import ./home/firefox-profile-defaults.nix;

    checks.${system} = {
      nixos-desktop =
        (nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            self.nixosModules.desktop
            {
              nixpkgs.config.allowUnfree = true;
              boot.loader.grub.devices = ["nodev"];
              fileSystems."/" = {
                device = "/dev/null";
                fsType = "ext4";
              };
              system.stateVersion = "26.05";
            }
          ];
        }).config.system.build.toplevel;
      nixos-firefox-policies =
        (nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            self.nixosModules.firefoxPolicies
            {
              boot.loader.grub.devices = ["nodev"];
              fileSystems."/" = {
                device = "/dev/null";
                fsType = "ext4";
              };
              system.stateVersion = "26.05";
            }
          ];
        }).config.system.build.toplevel;
      home-desktop =
        (home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          modules = [
            self.homeModules.desktop
            inputs.niri.homeModules.config
            {
              home = {
                username = "example";
                homeDirectory = "/home/example";
                stateVersion = "26.05";
              };
            }
          ];
        }).activationPackage;
      home-desktop-base =
        (home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          modules = [
            self.homeModules.desktopBase
            inputs.niri.homeModules.config
            {
              home = {
                username = "example";
                homeDirectory = "/home/example";
                stateVersion = "26.05";
              };
            }
          ];
        }).activationPackage;
      home-theme-kanagawa-dragon =
        (home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          modules = [
            self.homeModules.desktopBase
            self.homeModules.themeKanagawaDragon
            inputs.niri.homeModules.config
            {
              home = {
                username = "example";
                homeDirectory = "/home/example";
                stateVersion = "26.05";
              };
            }
          ];
        }).activationPackage;
      home-cli =
        (home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          modules = [
            self.homeModules.cli
            {
              home = {
                username = "example";
                homeDirectory = "/home/example";
                stateVersion = "26.05";
              };
            }
          ];
        }).activationPackage;
      home-firefox =
        (home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          modules = [
            self.homeModules.firefox
            {
              home = {
                username = "example";
                homeDirectory = "/home/example";
                stateVersion = "26.05";
              };
              programs.firefox.profiles = {
                default =
                  self.lib.firefoxProfileDefaults
                  // {
                    id = 0;
                    name = "Default";
                    path = "default";
                    isDefault = true;
                  };
                work =
                  self.lib.firefoxProfileDefaults
                  // {
                    id = 1;
                    name = "Work";
                    path = "work";
                  };
              };
            }
          ];
        }).activationPackage;
    };

    packages.${system}.refreshNoctaliaSnapshot = refreshNoctaliaSnapshot;
    formatter.${system} = pkgs.alejandra;
    devShells.${system}.default = pkgs.mkShellNoCC {
      packages = [pkgs.alejandra pkgs.shellcheck refreshNoctaliaSnapshot];
    };
  };
}
