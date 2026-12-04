{ ... }:
{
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
