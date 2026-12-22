{ ... }:
{
  flake.homeModules.fastfetch = {
    programs.fastfetch = {
      enable = true;
      settings = {
        "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json";

        logo = {
          source = "nixos_small";
          padding = {
            top = 1;
          };
        };

        display = {
          separator = "";
        };

        modules = [
          # OS Section
          {
            type = "os";
            key = "OS ";
            keyColor = "31";
          }
          {
            type = "bios";
            key = "├─ ";
            keyColor = "31";
          }
          {
            type = "kernel";
            key = "├─ ";
            keyColor = "31";
          }
          {
            type = "packages";
            key = "├─ ";
            keyColor = "31";
          }
          {
            type = "shell";
            key = "└─ ";
            keyColor = "31";
          }
          # WM Section
          {
            type = "wm";
            key = "WM ";
            keyColor = "32";
          }
          # Hardware Section
          {
            type = "host";
            format = "{5} {1} Type {2}";
            key = "PC ";
            keyColor = "33";
          }
          {
            type = "cpu";
            format = "{1} ({3}) @ {7} GHz";
            key = "├─ ";
            keyColor = "33";
          }
          {
            type = "gpu";
            format = "{1} {2} @ {12} GHz";
            key = "├─ ";
            keyColor = "33";
          }
          {
            type = "memory";
            key = "├─ ";
            keyColor = "33";
          }
          {
            type = "disk";
            key = "├─ ";
            keyColor = "33";
          }
          {
            type = "monitor";
            key = "└─ ";
            keyColor = "33";
          }
        ];
      };
    };
  };
}
