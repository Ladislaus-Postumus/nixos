{
  flake.modules.nixos.packages-todo = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      newsboat
      wakapi
      wakatime-cli
      taskwarrior2
      bitwarden-cli
      bitwarden-menu
      bitwarden-desktop
    ];
  };
}
