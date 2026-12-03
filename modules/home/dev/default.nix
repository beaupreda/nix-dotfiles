{ ... }:
{
  imports = [
    ./neovim.nix
  ];

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  editorconfig.enable = true;
  editorconfig.settings = {
    "*" = {
      charset = "utf-8";
      end_of_line = "lf";
      indent_style = "space";
      indent_size = 2;
      trim_trailing_whitespace = true;
      insert_final_newline = true;
    };
    "*.py" = {
      indent_size = 4;
    };
    "*.md" = {
      trim_trailing_whitespace = false;
    };
  };

  programs.git = {
    enable = true;
    settings = {
      user.name = "beaupreda";
      user.email = "beaupreda@proton.me";
      init.defaultBranch = "main";
      pull.rebase = false;
      push.autoSetupRemote = true;
    };
  };

  programs.lazygit.enable = true;
}
