{ pkgs, ... }:
{
  flake.nixosModules.grub = { pkgs, ... }: {
    boot.loader.grub = {
      enable = true;
      device = "nodev";
      efiSupport = true;
    };
    boot.loader.efi.canTouchEfiVariables = true;
  };
}
