{ self, pkgs, ... }:
{
  flake.nixosModules.nixos_apps_blackmesa = { pkgs, ... }: {
    imports = with self.nixosModules; [
      steam
      stylix
    ];
    environment.systemPackages = with pkgs; [
      qemu
      kicad
      clementine
      keepassxc
      vlc
      libreoffice-stable
      git
      krita
      obs-studio
      firefox
      vscodium
      nautilus
      prismlauncher
      discord
    ];
  };
}
