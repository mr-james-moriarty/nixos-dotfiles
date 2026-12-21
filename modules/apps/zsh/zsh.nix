{...}: 
{
  flake.nixosModules.zsh = {pkgs,...}:{
    environment.systemPackages = with pkgs; [
      lsd
      bat
      cowsay
      fortune
    ];
    programs.zsh = {
      enable = true;

      autosuggestions.enable = true;
      enableCompletion =true;
      syntaxHighlighting.enable = true;

      histFile = "$HOME/.zsh_history";

      shellAliases = {
        ls = "lsd -l";
        cat = "bat";
        fortune = "(cowsay $(fortune))";
        run-qwen = "ollama run qwen2.5-coder:7b-instruct";
        update = "sudo nixos-rebuild switch --flake .#blackmesa --impure"; 
        run-claude = "ollama launch claude";
      };
    };
  };
}