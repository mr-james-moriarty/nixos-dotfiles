{ self, pkgs, ... }:
{
  flake.nixosModules.desktop_noctalia = { pkgs, ... }: {
    imports = with self.nixosModules; [
      mango
      starship
      waybar
      fuzzel
    ];
    environment.systemPackages = with pkgs; [
      waypaper
    ];  
  };
}