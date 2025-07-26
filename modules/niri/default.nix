{
  config,
  pkgs,
  lib,
  inputs,
  ...
}:
{
  nixpkgs.overlays = [ inputs.niri.overlays.niri ];
  programs.niri = {
    package = pkgs.niri-unstable;
    enable = true;
  };

  environment.variables.NIXOS_OZONE_WL = "1";
    environment.systemPackages = with pkgs; [
    wl-clipboard
    wayland-utils
    libsecret
    age
    gamescope
    xwayland-satellite-unstable
    swaybg
  ];

}
