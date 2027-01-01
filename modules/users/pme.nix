{
  flake.modules.nixos.users-pme = {
    config,
    pkgs,
    lib,
    ...
  }: {
    users.users.pme = {
      isNormalUser = true;
      description = "Philipp Melzer";
      shell = pkgs.zsh;
      extraGroups = [
        "networkmanager"
        "wheel"
        "video"
        "plugdev"
        "docker"
        "sftpusers"
        "input"
      ];
    };

    home-manager.users.pme = import ../../home/pme;
  };
}
