{
  config,
  osConfig,
  pkgs,
  ...
}:
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    sideloadInitLua = true;
    extraPackages = [
      pkgs.clang-tools
      pkgs.curl
      pkgs.gcc
      pkgs.gnutar
      pkgs.lua-language-server
      pkgs.nil
      pkgs.nixfmt
      pkgs.ruff
      pkgs.rust-analyzer
      pkgs.stylua
      pkgs.tinymist
      pkgs.tree-sitter
      pkgs.ty
    ];
  };
  xdg.configFile."nvim".source =
    config.lib.file.mkOutOfStoreSymlink "${osConfig.host.flakePath}/nvim";
}
