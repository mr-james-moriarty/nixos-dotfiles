{self,pkgs,...}:
{
    flake.nixosModules.apps_blackmesa = {pkgs,...}: {
      imports = with self.nixosModules; [
        steam
        ollama
      ];
      
      environment.systemPackages = with pkgs; [
        qemu
        kicad
        anki
        clementine
        keepassxc
        vlc
        libreoffice-fresh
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
