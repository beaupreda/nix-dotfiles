{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:
let
  tmux-session-handler = pkgs.writeShellApplication {
    name = "tmux-session-handler";
    runtimeInputs = with pkgs; [
      coreutils
      fd
      fzf
      gnused
      tmux
    ];
    text = builtins.readFile (inputs.self + "/scripts/tmux-session-handler.sh");
  };
in
{
  home.packages = [ tmux-session-handler ];

  stylix.targets.tmux.enable = false;

  programs.tmux = {
    enable = true;
    escapeTime = 0;
    baseIndex = 1;
    shell = lib.getExe config.programs.fish.package;
    terminal = "tmux-256color";
    focusEvents = true;
    prefix = "C-a";
    keyMode = "vi";
    sensibleOnTop = false;
    extraConfig = ''
      set -g renumber-windows on
      set -as terminal-features ",*:RGB"

      bind r source-file ${config.xdg.configHome}/tmux/tmux.conf
      bind-key -T copy-mode-vi v send-keys -X begin-selection
      bind-key -T copy-mode-vi y send-keys -X copy-pipe-and-cancel '${lib.getExe' pkgs.wl-clipboard "wl-copy"}'

      set -g status-position top
      set -g status-justify absolute-centre
      set -g status-style "fg=color7 bg=default"
      set -g status-left " [#S] "
      set -g status-left-style "fg=color5"
      set -g status-left-length 96
      set -g status-right ""
      set -g status-right-length 0
      setw -g window-status-current-style "fg=color6 bg=default bold"
      setw -g window-status-current-format "#I:#W "
      setw -g window-status-style "fg=color3"

      bind-key f run-shell "tmux new-window ${lib.getExe tmux-session-handler}"
      bind-key h switch-client -t default
      bind-key ^ last-window
    '';
  };
}
