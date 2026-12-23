{ inputs, self, ... }:

{
  flake.nixosConfigurations.blackmesa = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      inputs.home-manager.nixosModules.default

      self.nixosModules.system
      self.nixosModules.nvidia
      self.nixosModules.core_apps
      self.nixosModules.core
      self.nixosModules.nixos_apps_blackmesa

      {
        home-manager.useGlobalPkgs = true;
        home-manager.useUserPackages = true;
        home-manager.users.clemmie = {
          imports = [
            self.homeModules.fastfetch
            self.homeModules.ghostty
            self.homeModules.git
            self.homeModules.ollama
            self.homeModules.zsh
            self.homeModules.mango
            self.homeModules.noctalia
            self.homeModules.starship
            self.homeModules.direnv
            self.homeModules.anki
          ];

          home.stateVersion = "26.11";
        };
      }
    ];
  };
}
