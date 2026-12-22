{ ... }:
{
  flake.homeModules.starship = {
    programs.zsh.enable = true;

    programs.starship = {
      enable = true;
      enableZshIntegration = true;

      settings = {
        "$schema" = "https://starship.rs/config-schema.json";

        format = "[](#907AA9)$username[](bg:#D7827E fg:#907AA9)$directory([](fg:#D7827E bg:#EA9D34)$git_branch$git_commit$git_state$git_metrics$git_status)([](fg:#EA9D34 bg:#286983)$nix_shell)([](fg:#286983 bg:#56949F)$docker_context)[](fg:#56949F bg:#B4637A)$time[ ](fg:#B4637A)";

        add_newline = false;

        username = {
          show_always = true;
          style_user = "bg:#907AA9 fg:#FFFFFF";
          style_root = "bg:#907AA9 fg:#FFFFFF";
          format = "[$user ]($style)";
          disabled = false;
        };

        directory = {
          style = "bg:#D7827E fg:#FFFFFF";
          format = "[ $path ]($style)";
          truncation_length = 3;
          truncation_symbol = ".../";

          substitutions = {
            Documents = "docs/";
            Downloads = "downloads/";
            Music = "music/";
            Pictures = "pictures/";
          };
        };

        git_branch = {
          symbol = "♡ ";
          style = "bg:#EA9D34 fg:#FFFFFF";
          format = "[ $symbol$branch ]($style)";
        };

        git_status = {
          style = "bg:#EA9D34 fg:#FFFFFF";
          format = "[$all_status$ahead_behind ]($style)";
        };

        nix_shell = {
          symbol = "❄ ";
          style = "bg:#286983 fg:#FFFFFF";
          format = "[ $symbol($state) ]($style)";
        };

        docker_context = {
          symbol = "☁ ";
          style = "bg:#56949F fg:#FFFFFF";
          format = "[ $symbol($context) ]($style)";
        };

        time = {
          disabled = false;
          time_format = "%R";
          style = "bg:#B4637A fg:#FFFFFF";
          format = "[ ♥ $time ]($style)";
        };
      };
    };
  };
}

