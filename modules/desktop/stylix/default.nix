{ pkgs, ... }:

{
  flake.nixosModules.stylix = { pkgs, ... }: {
    stylix = {
      enable = true;
      polarity = "dark";
      base16Scheme = "${pkgs.base16-schemes}/share/themes/everforest-dark-soft.yaml";
      image = ./wallpapers/everforest.png;
      fonts.monospace = {
        package = pkgs.ibm-plex;
        name = "IBM Plex Mono";
      };
      targets = {
        steam.enable = true;
        starship.enable = true;
        gtk.enable = true;
        qt.enable = true;
      };
    };
    stylix.targets.grub.enable = false;
  };
}
