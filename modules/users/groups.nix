{
  flake.modules.nixos.users-groups = {
    users.groups = {
      plugdev = {};
      docker = {};
      ftpusers = {};
    };
  };
}
