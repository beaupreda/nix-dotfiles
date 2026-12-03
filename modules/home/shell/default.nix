{ pkgs, ... }:
{
  imports = [
    ./tmux.nix
  ];

  home.sessionVariables = {
    MANPAGER = "sh -c 'col -bx | bat -l man -p'";
    MANROFFOPT = "-c";
  };

  programs.bash = {
    enable = true;
    initExtra = ''
      if [[ $(${pkgs.procps}/bin/ps --no-header --pid=$PPID --format=comm) != "fish" && -z ''${BASH_EXECUTION_STRING} ]]
      then
        shopt -q login_shell && LOGIN_OPTION='--login' || LOGIN_OPTION=""
        exec ${pkgs.fish}/bin/fish $LOGIN_OPTION
      fi
    '';
  };

  programs.bat = {
    enable = true;
    config = {
      style = "numbers,changes,header";
    };
  };

  programs.eza = {
    enable = true;
    enableFishIntegration = true;
    icons = "auto";
    git = true;
    extraOptions = [
      "--group-directories-first"
      "--header"
    ];
  };

  programs.fastfetch.enable = true;

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      if type -q tmux; and not set -q TMUX
        tmux attach-session -t default; or tmux new-session -s default
      end
    '';
  };

  programs.fzf = {
    enable = true;
    enableFishIntegration = true;
    fileWidget.options = [
      "--preview 'bat --color=always --style=numbers --line-range=:300 {}'"
    ];
    changeDirWidget.options = [
      "--preview 'eza --tree --level=2 --color=always {}'"
    ];
  };

  programs.keychain = {
    enable = true;
    keys = [ "id_ed25519" ];
    enableFishIntegration = true;
  };

  programs.starship = {
    enable = true;
    enableFishIntegration = true;
    settings = {
      format = "$directory$git_branch$git_status$nix_shell$env_var$fill$time$line_break$character";
      fill.symbol = " ";
      nix_shell.format = "[\\(nix\\)]($style) ";
      env_var.VIRTUAL_ENV = {
        format = "[\\(venv\\)]($style) ";
        style = "bold yellow";
      };
      directory = {
        truncation_length = 1;
        truncate_to_repo = false;
      };
      git_branch.format = "[$symbol$branch]($style) ";
      git_status.format = "([\\[$all_status$ahead_behind\\]]($style) )";
      time = {
        disabled = false;
        format = "[$time]($style)";
        time_format = "%H:%M";
        style = "dimmed white";
      };
      add_newline = true;
      package = {
        disabled = true;
      };
    };
  };

  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
  };
}
