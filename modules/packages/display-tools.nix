# Screenshots, clipboard and input helpers for Wayland and X11.
{
  flake.modules.nixos.display-tools = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # flameshot
      # grim
      # grimblast
      # libnotify
      # slurp
      # sx
      # wl-clipboard
      # wlogout
      # wlr-randr
      # xbindkeys
      # xdotool
      # xorg.xinit
      # yad
    ];
  };
}
