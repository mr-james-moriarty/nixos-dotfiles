{ ... }:
{
  flake.homeModules.zsh = { pkgs, ... }: {
    home.packages = with pkgs; [
      fastfetch
      starship
      lsd
      bat
      any-nix-shell
      fortune
      cowsay
      cava # audio visualizer
      cbonsai # bonsai tree in terminal
    ];
    programs.zsh = {
      enable = true;
      initContent = ''
        any-nix-shell zsh --info-right | source /dev/stdin
        eval "$(starship init zsh)"
        fastfetch
      '';

      shellAliases = {
        ls = "lsd -l";
        cat = "bat";
        fortune = "(cowsay $(fortune))";
        update = "sudo nixos-rebuild switch --flake .#blackmesa --impure";
      };

      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      history = {
        size = 10000;
      };
    };

  };
}
