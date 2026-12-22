{ ... }:
{
  flake.nixosModules.steam = { pkgs, ... }: {
    programs.steam = {
      enable = true;
      extraCompatPackages = [
        pkgs.proton-ge-bin
        pkgs.proton-cachyos-bin
      ];
    };
  };
}
