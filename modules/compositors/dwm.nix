{
  flake.modules.nixos.dwm = {
    pkgs,
    inputs,
    ...
  }: {
    nixpkgs.overlays = [
      (final: prev: {
        dwm = prev.dwm.overrideAttrs (_: {
          src = inputs.dwm-custom;
        });
        dwmblocks = prev.dwmblocks.overrideAttrs (_: {
          src = inputs.dwmblocks-custom;
        });
        dmenu = prev.dmenu.overrideAttrs (_: {
          src = inputs.dmenu-custom;
        });
        st = prev.st.overrideAttrs (_: {
          src = inputs.st-custom;
        });
      })
    ];

    services.xserver = {
      enable = true;
      displayManager.startx.enable = true;
      windowManager.dwm.enable = true;
    };

    environment.systemPackages = [
      pkgs.dwmblocks
      pkgs.dmenu
      pkgs.st
    ];

    services.libinput.enable = true;

    programs.dconf.enable = true;
    xdg.portal = {
      enable = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-gtk
      ];
      config.common.default = "*";
    };
  };
}
