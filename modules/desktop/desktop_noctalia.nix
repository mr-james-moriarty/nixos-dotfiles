{ self, ... }:
{
  flake.nixosModules.desktop_noctalia =  {
    imports = with self.nixosModules; [
      mango
      starship
    ];
  };
}
