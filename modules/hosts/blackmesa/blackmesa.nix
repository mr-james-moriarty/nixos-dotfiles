{ self, inputs, ...}:
{
  flake.nixosConfigurations.blackmesa = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      system
      nvidia
      core_apps
      core
      apps_blackmesa
      desktop_noctalia
    ];
  };
}