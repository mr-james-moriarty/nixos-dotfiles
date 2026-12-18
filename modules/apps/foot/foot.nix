{pkgs,...}: 
{
  flake.nixosModules.foot = {pkgs,...}:{
      programs.foot = {
    enable = true;
    settings = {
      main = {
        include = "/usr/share/foot/themes/gruvbox";
        shell = "/usr/bin/zsh";
        font = "BlexMono Nerd Font:size=10";
      };
      colors = {
        alpha = 0.7;
      };
    };
  };
  };
}