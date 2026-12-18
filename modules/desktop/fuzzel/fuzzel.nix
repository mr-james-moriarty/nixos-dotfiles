
{...}: 
{
  flake.nixosModules.fuzzel = {pkgs,...}:{
        environment.systemPackages = with pkgs; [
      fuzzel
    ];  
  };
}

