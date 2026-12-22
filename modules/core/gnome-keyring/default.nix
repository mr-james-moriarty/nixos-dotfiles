{ pkgs, ... }:
{
  flake.nixosModules.gnome-keyring = { pkgs, ... }: {
    security.pam.services.greetd.enableGnomeKeyring = true;
    services.gnome.gnome-keyring.enable = true;
    programs.seahorse.enable = true; # Optional GUI for managing keyrings
  };
}
