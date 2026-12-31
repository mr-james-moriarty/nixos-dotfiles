{ ... }:
{
  flake.homeModules.home_apps = { self, ... }: {
    imports = with self.homeModules; [
      fastfetch
      ghostty
      git
      ollama
      zsh
      mango
      noctalia
      starship
      anki
    ];
  };
}
