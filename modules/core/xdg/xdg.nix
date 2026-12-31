{ pkgs, ... }:
{
  flake.nixosModules.xdg = { pkgs, ... }: {
    xdg.portal = {
      enable = true;
    };
    xdg.portal.configPackages = [
      pkgs.xdg-desktop-portal-gtk
      pkgs.xdg-desktop-portal-wlr
    ];

  };
}
