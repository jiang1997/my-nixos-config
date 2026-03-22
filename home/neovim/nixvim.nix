{ config, pkgs, inputs, ... }:

{
  imports = [
    inputs.nixvim.homeModules.nixvim
    ./opts.nix
    ./plugins
  ];

  programs.nixvim = {
    defaultEditor = true;
    enable = true;
    # Theme
    # colorschemes.catppuccin.enable = true;
    # colorschemes.tokyonight.enable = true;
  };
}
