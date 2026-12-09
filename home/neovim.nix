{pkgs, ...}: {
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    extraPackages = [pkgs.ripgrep];
    initLua = ''
      vim.lsp.config('nixd', {
        cmd = { '${pkgs.nixd}/bin/nixd' },
        filetypes = { 'nix' },
        root_markers = { 'flake.nix', '.git' },
      })
      vim.lsp.enable('nixd')
      ${builtins.readFile ../files/nvim/init.lua}
    '';
  };
}
