{
  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        type = "auto";
        padding = {
          right = 2;
        };
      };
      display = {
        separator = " -> ";
        color = {
          keys = "yellow";
          title = "yellow";
        };
        percent = {
          type = 3;
          green = 50;
          yellow = 80;
        };
        bar = {
          width = 10;
        };
      };
      modules = [
        "title"
        "separator"
        {
          type = "os";
          key = "OS";
        }
        {
          type = "kernel";
          key = "Kernel";
        }
        {
          type = "uptime";
          key = "Uptime";
        }
        {
          type = "packages";
          key = "Packages";
        }
        {
          type = "shell";
          key = "Shell";
        }
        {
          type = "wm";
          key = "WM";
        }
        {
          type = "terminal";
          key = "Terminal";
        }
        {
          type = "cpu";
          key = "CPU";
        }
        {
          type = "gpu";
          key = "GPU";
        }
        "break"
        "colors"
      ];
    };
  };
}
