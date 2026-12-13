# GL/Vulkan/Wayland/Qt libraries for building and running graphical software.
{
  flake.modules.nixos.graphics-libs = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      glew
      glfw
      glfw3-minecraft
      kdePackages.qtmultimedia
      kdePackages.qtwayland
      libGL
      libGLU
      libXrandr
      libglibutil
      libglvnd
      libva
      libvdpau
      mesa
      qt5.qtwayland
      wlroots
      xwayland
    ];
  };
}
