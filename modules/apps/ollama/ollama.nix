{...}: 
{

  flake.nixosModules.ollama = {pkgs,...}:{
         environment.systemPackages = with pkgs; [
      claude-code
    ];
    services.ollama = {
  enable = true;
  package = pkgs.ollama-cuda;
  loadModels = [ "qwen2.5-coder:7b-instruct "];
};
  };
}