{ pkgs, ... }:
{
  flake.nixosModules.udiskie = { pkgs, ... }: {
    services.gvfs.enable = true;
    services.udisks2.enable = true;
    services.devmon.enable = true;

  };
}
