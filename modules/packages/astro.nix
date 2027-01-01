{
  flake.modules.nixos.packages-astro = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      darktable
      exiftool
      gimp3
      siril
    ];
  };
}
