{pkgs,...}: 
{
  flake.nixosModules.git = {pkgs,...}:{
    environment.systemPackages = with pkgs; [
      git #version control  
      act #github actions
    ];
    environment.etc."gitconfig".text = ''
      [user]
        name = mr-james-moriarty
        email = mrjamesmoriarty4096@gmail.com
    '';
  };
}