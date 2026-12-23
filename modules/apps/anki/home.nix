{ ... }:
{
  flake.homeModules.anki = { pkgs, ... }: {
    programs.anki = {
      enable = true;
      addons = with pkgs; [
        ankiAddons.review-heatmap
        ankiAddons.image-occlusion-enhanced
      ];
    };
  };
}
