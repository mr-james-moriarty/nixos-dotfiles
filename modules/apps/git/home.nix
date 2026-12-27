{ ... }:
{
  flake.homeModules.git = { pkgs, ... }: {
    home.packages = [
      pkgs.act
      pkgs.devenv
    ];
    programs.git = {
      enable = true;
      settings = {
        user.name = "mr-james-moriarty";
        user.email = "mrjamesmoriarty4096@gmail.com";
      };
    };
  };
}
