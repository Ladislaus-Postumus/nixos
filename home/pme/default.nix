{
  pkgs,
  inputs,
  ...
}: {
  home.stateVersion = "25.11";

  imports = [
    inputs.stylix.homeModules.stylix
    inputs.self.modules.homeManager.direnv
    inputs.self.modules.homeManager.xsession
    ./firefox.nix
    ./git.nix
    ./nvim/default.nix
    ./scripts.nix
    ./shell.nix
    ./tmux.nix
  ];

  home.language = {
    base = "de_DE.UTF-8";
    messages = "en_GB.UTF-8";
  };

  stylix = {
    enable = true;
    autoEnable = true;
    polarity = "dark";
    base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-mocha.yaml";
    targets = {
      xresources.enable = true;
      firefox.profileNames = ["default"];
      gnome.enable = false;
    };
    fonts = {
      monospace = {
        package = pkgs.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";
      };
      sansSerif = {
        package = pkgs.ubuntu-sans;
        name = "Ubuntu Sans";
      };
      serif = {
        package = pkgs.ubuntu-sans;
        name = "Ubuntu Sans";
      };
      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };

      sizes = {
        applications = 14;
        desktop = 12;
      };
    };
  };
}
