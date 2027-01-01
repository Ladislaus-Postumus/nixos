{
  flake.modules.nixos.packages-programming = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      devcontainer
      just
      godot
    ];
  };
}
