{
  programs.git = {
    enable = true;
    settings = {
      user.name = "beaupreda";
      user.email = "coding@beaupreda.ca";
      init.defaultBranch = "main";
      pull.rebase = false;
      push.autoSetupRemote = true;
    };
  };

  programs.lazygit.enable = true;
}
