{ self, ... }:
{
  flake.nixosModules.core = {
    imports = with self.nixosModules; [
      bluetooth
      flatpak
      fonts
      greetd
      grub
      kernel
      network-manager
      pipewire
      power-profile
      udiskie
      xdg
      zsh
      gnome-keyring
    ];
  };
}
