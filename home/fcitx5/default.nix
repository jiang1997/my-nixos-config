{ config, pkgs, ... }:
{
    i18n.inputMethod = {
      enable = true;
      type = "fcitx5";

      fcitx5 = {
        addons = with pkgs; [
          fcitx5-gtk             # alternatively, kdePackages.fcitx5-qt
	  kdePackages.fcitx5-qt

          # input method
	  qt6Packages.fcitx5-chinese-addons

          fcitx5-rime
          rime-data

          # dictionary
          fcitx5-pinyin-zhwiki

          # theme
          fcitx5-material-color
          fcitx5-nord

        ];

        settings = {
          addons = {
            # classicui.globalSection.Theme = "Material-Color-Blue";
            # classicui.globalSection.DarkTheme = "Material-Color-Blue";
            # classicui.globalSection.Theme = "Nord-Light";
            # classicui.globalSection.DarkTheme = "Nord-Dark";
            pinyin.globalSection = {
              PageSize = 9;
              CloudPinyinEnabled = "True";
              CloudPinyinIndex = 2;
            };
          };

          inputMethod = {
            "Groups/0" = {
              "Name" = "Default";
              "Default Layout" = "us";
              "DefaultIM" = "keyboard-us";
            };
            "Groups/0/Items/0" = {
              "Name" = "keyboard-us";
              "Layout" = null;
            };
            "Groups/0/Items/1" = {
              "Name" = "pinyin";
              "Layout" = null;
            };
            "GroupOrder" = {
              "0" = "Default";
            };
          };
        };
      };
    };
}
