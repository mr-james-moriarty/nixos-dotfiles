{ pkgs, ... }:
{
  flake.nixosModules.grub = { pkgs, ... }: {
    boot.loader.grub = {
      enable = true;
      device = "nodev";
      efiSupport = true;
      splashImage = ./wallpaper/racoon_city.png;
    };
    boot.loader.efi.canTouchEfiVariables = true;
  };
}
