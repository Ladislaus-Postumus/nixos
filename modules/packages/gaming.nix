{
  flake.modules.nixos.packages-gaming = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      faugus-launcher
      heroic
      #limo
      openmw
      pciutils
      prismlauncher
      r2modman
      melonds
    ];

    programs.steam = {
      enable = true;
      remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
      dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
      localNetworkGameTransfers.openFirewall = true; # Open ports in the firewall for Steam Local Network Game Transfers
    };
    programs.gamescope.enable = true;
    programs.gamemode.enable = true;

    programs.corectrl.enable = true;
  };
}
