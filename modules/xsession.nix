{
  flake.modules.homeManager.xsession = {config, ...}: {
    home.keyboard = {
      layout = "us";
      options = ["grp:shifts_toggle" "compose:caps"];
    };

    #TODO: don't belong here
    services.dunst.enable = true;
    services.polkit-gnome.enable = true;

    xsession = {
      enable = true;
      scriptPath = ".xinitrc";
      windowManager.command = "dwm";
      initExtra = ''
        xrdb -merge ~/.Xresources
        xsetroot -solid '#${config.lib.stylix.colors.base00}'

        greenclip daemon &
        gammastep -O 4000
        xfce4-power-manager &
        numlockx on
        easyeffects &
        dwmblocks &
      '';
    };
  };
}
