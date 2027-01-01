# Notes, flashcards and task apps.
{
  flake.modules.nixos.productivity-apps = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      anki
      obsidian
      ticktick
      todoist
      todoist-electron
    ];
  };
}
