{
  flake.modules.nixos.packages-core = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      bat
      btop
      entr # command running file watcher
      eza
      fastfetch
      fido2-manage
      gdu
      p7zip
      procps # pgrep
      psmisc # killall
      ripgrep
      unzip
      yazi
      zip
      parallel
      github-cli
      jq
      numlockx
    ];
    programs.zsh.enable = true;
  };
}
