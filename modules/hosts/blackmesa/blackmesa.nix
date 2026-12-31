{ inputs, self, ... }:

{
  flake.nixosConfigurations.blackmesa = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      inputs.home-manager.nixosModules.default
      inputs.stylix.nixosModules.stylix

      self.nixosModules.system
      self.nixosModules.nvidia
      self.nixosModules.core_apps
      self.nixosModules.core
      self.nixosModules.nixos_apps_blackmesa

      {
        home-manager = {
          extraSpecialArgs = { inherit self; };
          useGlobalPkgs = true;
          useUserPackages = true;
          users.clemmie = { self, ... }: {
            imports = with self.homeModules; [
              home_apps
            ];

            home.stateVersion = "26.11";
          };
        };
      }
    ];
  };
}
