  {inputs,...}:
  {
  flake.nixosModules.system = {pkgs,...}: {
    imports = [
      /etc/nixos/hardware-configuration.nix
    ];

    time.timeZone = "America/Chicago";
    nixpkgs.config.allowUnfree = true;
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
    programs.nix-ld.enable = true;
    system.stateVersion = "26.11";


    users.users.clemmie = {
      isNormalUser = true;
      description = "main user";
      initialPassword = "w";
      extraGroups = [
        "networkmanager"
        "wheel"
        "docker"
        "libvirtd"
      ];
      packages = with pkgs; [ ];
      shell = pkgs.zsh;
    };
  };
}