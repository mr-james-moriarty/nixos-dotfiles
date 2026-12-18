{ self, pkgs, ... }:
{
  flake.nixosModules.core_apps = { pkgs, ... }: {
    imports = with self.nixosModules; [
      zsh
      fastfetch
      ghostty
      git
    ];
    
    environment.systemPackages = with pkgs; [
      bluez # bluetooth
      bluez-tools # bluetooth
      blueman # bluetooth gui
      pwvucontrol # audio gui
      nautilus # file manager
      networkmanagerapplet # network gui
      feh # image viewer
      swaybg #image backend
      wl-clipboard # clipboard

      webcamoid # webcam
      cava # audio visualizer
      cbonsai #bonsai tree in terminal
      grim # screenshot
      slurp # screenshot

    ];
  };
}
