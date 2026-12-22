{ pkgs, ... }:
{
  flake.nixosModules.power-profile = { pkgs, ... }: {
    services.power-profiles-daemon.enable = true;
    services.upower.enable = true;

  };
}
