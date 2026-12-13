# aider talking to the local Ollama server (see modules/services/ollama.nix).
{inputs, ...}: {
  flake.modules.homeManager.aider = {pkgs, ...}: {
    home.packages = [
      inputs.nixpkgs-stable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.aider-chat
    ];
    home.sessionVariables.OLLAMA_API_BASE = "http://127.0.0.1:11434";
  };
}
