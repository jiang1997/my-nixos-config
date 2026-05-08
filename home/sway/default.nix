{
  pkgs,
  lib,
  ...
}: let
  mod = "Mod4"; # Super
in {
  programs.wofi = {
    enable = true;
    settings = {
      allow_markup = true;
      width = 250;
      key_expand= "Tab";
    };
  };

  wayland.windowManager.sway = {
    enable = true;
    config = {
      modifier = "Mod4"; # Super
      terminal = "alacritty"; 

      fonts = {
        size = 12.0;
      };
      # avoid multiple bars
      bars = [];

      # touchpad
      input = {
        "type:touchpad" = {
          dwt = "enabled";
          tap = "enabled";
          natural_scroll = "enable";
          middle_emulation = "enabled";
        };
      };
      
      # override partial keybind settings
      keybindings = lib.mkOptionDefault {
        "${mod}+d" = "exec --no-startup-id wofi --show drun,run";
        "${mod}+Ctrl+l" = "exec ${pkgs.gtklock}/bin/gtklock";
        "${mod}+Shift+a" = "focus child";
      };

#      keybindings = lib.attrsets.mergeAttrsList [
#        (lib.attrsets.mergeAttrsList (map (num: let
#          ws = toString num;
#        in {
#          "${mod}+${ws}" = "workspace ${ws}";
#          "${mod}+Ctrl+${ws}" = "move container to workspace ${ws}";
#        }) [1 2 3 4 5 6 7 8 9 0]))
#
#        (lib.attrsets.concatMapAttrs (key: direction: {
#            "${mod}+${key}" = "focus ${direction}";
#            "${mod}+Ctrl+${key}" = "move ${direction}";
#          }) {
#            h = "left";
#            j = "down";
#            k = "up";
#            l = "right";
#          })
#
#        {
#          "${mod}+Return" = "exec --no-startup-id ${pkgs.kitty}/bin/kitty";
#          "${mod}+space" = "exec --no-startup-id wofi --show drun,run";
#
#          "${mod}+x" = "kill";
#
#          "${mod}+a" = "focus parent";
#          "${mod}+e" = "layout toggle split";
#          "${mod}+f" = "fullscreen toggle";
#          "${mod}+g" = "split h";
#          "${mod}+s" = "layout stacking";
#          "${mod}+v" = "split v";
#          "${mod}+w" = "layout tabbed";
#
#          "${mod}+Shift+r" = "exec swaymsg reload";
#          "--release Print" = "exec --no-startup-id ${pkgs.sway-contrib.grimshot}/bin/grimshot copy area";
#          "${mod}+Ctrl+l" = "exec ${pkgs.swaylock-fancy}/bin/swaylock-fancy";
#          "${mod}+Ctrl+q" = "exit";
#        }
#      ];
      focus.followMouse = false;
      startup = [
        { command = "alacritty"; }
        # { command = "swaybg -i ~/.wallpaper.png &"; }
        { command = "${pkgs.sway}/bin/swaymsg output '*' bg ~/.wallpaper.png stretch"; }
        # {command = "firefox";}
      ];
      workspaceAutoBackAndForth = true;
    };
    systemd.enable = true;
    wrapperFeatures = {gtk = true;};
  };

  programs.waybar = {
    enable = true;
    systemd.enable = true;
  };

  home.file.".hm-graphical-session".text = pkgs.lib.concatStringsSep "\n" [
    "export MOZ_ENABLE_WAYLAND=1"
    "export NIXOS_OZONE_WL=1" # Electron
  ];

  services.cliphist.enable = true;

  # multiple screen settings
  services.kanshi = {
    enable = true;

    settings = [
      { output.criteria = "eDP-1";
        output.scale = 1.25;
      }
      { profile.name = "undocked";
        profile.outputs = [
          {
            criteria = "eDP-1";
            scale = 1.25;
          }
        ];
      }
      { profile.name = "docked";
        profile.outputs = [
          {
            criteria = "eDP-1";
            scale = 1.25;
	        position = "320,1440";
          }
          {
            criteria = "HDMI-A-2";
            # transform = "90";
      	    mode = "2560x1440";
            scale = 1.0;
	        position = "0,0";
          }
        ];
      }
      # { profile.name = "docked";
      #   profile.outputs = [
      #     {
      #       criteria = "eDP-1";
      #     }
      #     {
      #       criteria = "Some Company ASDF 4242";
      #       transform = "90";
      #     }
      #   ];
      # }
    ];
  };

  services.swayidle = {
    enable = true;
    extraArgs = [];  # 禁用 -w 选项，避免锁屏阻塞 suspend
    timeouts = let
      # 仅在使用电池时执行（接电源时 AC/online=1 会短路掉后续命令）
      onBattery = ''[ "$(</sys/class/power_supply/AC/online)" = "0" ]'';
    in [
      { timeout = 300; command = ''${onBattery} && ${pkgs.gtklock}/bin/gtklock''; }
      { timeout = 600; command = ''${onBattery} && ${pkgs.systemd}/bin/systemctl suspend''; }
    ];
  };

  home.packages = with pkgs; [
    grim
    slurp
    wl-clipboard
    mako # notifications
    # libnotify
    # swaybg
    gtklock
  ];
}