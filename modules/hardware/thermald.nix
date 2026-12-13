# Overheating prevention on Intel CPUs
{
  flake.modules.nixos.thermald = {
    services.thermald.enable = true;
  };
}
