{ ... }:
{
  programs.bat = {
    enable = true;
    config = {
      style = "numbers,changes,header";
    };
  };

  home.sessionVariables = {
    MANPAGER = "sh -c 'col -bx | bat -l man -p'";
    MANROFFOPT = "-c";
  };
}
