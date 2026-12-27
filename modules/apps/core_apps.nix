{ self, pkgs, ... }:
{
  flake.nixosModules.core_apps = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      bluez # bluetooth
      bluez-tools # bluetooth
      blueman # bluetooth gui
      pwvucontrol # audio gui
      nautilus # file manager
      evince # pdf viewer 
      networkmanagerapplet # network gui
      feh # image viewer
      swaybg # image backend
      wl-clipboard # clipboard

      webcamoid # webcam
      grim # screenshot
      slurp # screenshot

    ];
  };
}
