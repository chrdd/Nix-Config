{
  flake.modules.nixos.alacritty = {pkgs, ...}: {
    environment.systemPackages = [pkgs.alacritty];
  };

  flake.modules.homeManager.alacritty = {pkgs, ...}: {
    fonts.fontconfig.enable = true;
    home.packages = [pkgs.nerd-fonts.jetbrains-mono];

    programs.alacritty = {
      enable = true;
      settings.font = {
        normal = {
          family = "JetBrainsMono Nerd Font";
          style = "Regular";
        };
        size = 11.25; # Alacritty's default, so nothing changes size
      };
    };
  };
}
