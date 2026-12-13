# Compressed swap in RAM. Hosts tune `zramSwap.algorithm`/`memoryPercent`.
{
  flake.modules.nixos.zram = {
    zramSwap.enable = true;
  };
}
