# Compilers, build tools and language runtimes.
{
  flake.modules.nixos.dev-tools = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      cargo
      cmake
      expat
      gcc
      gnumake
      jdk17
      meson
      nodejs
      ocamlPackages.ssl
      pkg-config
      postman
      python3
    ];
  };
}
