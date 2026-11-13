{pkgs, ...}: {
  programs.neovim = {
    enable = true;
    defaultEditor = false;
    viAlias = true;
    vimAlias = true;
    withPython3 = true;
    withRuby = true;
    extraPackages = [pkgs.nixd];
  };

  home.file.".config/nvim" = {
    recursive = true;
    source = ../files/nvim;
  };
}
