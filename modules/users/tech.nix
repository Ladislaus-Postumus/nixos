{
  flake.modules.nixos.users-guest = {
    users.users.guest = {
      isNormalUser = true;
      description = "Guest";
      extraGroups = [];
    };
  };

  flake.modules.nixos.users-scanner = {
    users.users.scanner = {
      isSystemUser = true;
      createHome = false;
      home = "/srv/ftp/scanner";
      group = "ftpusers";
      extraGroups = ["paperless"];
    };
  };
}
