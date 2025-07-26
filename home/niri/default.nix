{ config, pkgs, inputs, ... }:
{
  programs.niri = {
    enable = true;

    # settings.binds = {
    #   "Mod+D".action.spawn = "wofi --show drun,run";
    # };
    config = (builtins.readFile ./config.kdl);
  };



  home.sessionVariables = {
    MOZ_ENABLE_WAYLAND = 1;
    NIXOS_OZONE_WL = 1; # Electron
  };


  # home.file.".hm-graphical-session".text = pkgs.lib.concatStringsSep "\n" [
  #   "export MOZ_ENABLE_WAYLAND=1"
  #   "export NIXOS_OZONE_WL=1" # Electron
  # ];

  home.packages = with pkgs; [
    mako
    wofi
    swaybg
  ];
}
