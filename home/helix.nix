{pkgs, ...}: {
  programs.helix = {
    enable = true;
    defaultEditor = true;
    extraPackages = with pkgs; [
      bash-language-server
      harper
      lua-language-server
      marksman
      nixd
      taplo
      vscode-langservers-extracted
    ];

    settings.editor.file-picker.hidden = false;

    languages.language = [
      {
        name = "nix";
        language-servers = ["nixd"];
      }
      {
        name = "markdown";
        language-servers = [
          "marksman"
          "harper-ls"
        ];
      }
    ];
  };
}
