{pkgs,...}: 
{
  flake.nixosModules.foot = {pkgs,...}:{
    environment.systemPackages = with pkgs; [
      foot
    ];
  };
}