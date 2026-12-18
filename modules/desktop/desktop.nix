{ self, ... }:
{
  flake.nixosModules.desktop =  {
    imports = with self.nixosModules; [
      mango
      starship
      noctalia
    ];
  };
}
