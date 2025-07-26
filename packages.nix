{ pkgs, lib, ... }: {
  environment.systemPackages = with pkgs; [
    zotero
    retroarch-full
  ]; 

  services.flatpak.enable = true;
}
