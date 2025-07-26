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
        # "${mod}+Ctrl+l" = "exec ${pkgs.swaylock-fancy}/bin/swaylock-fancy";
        "${mod}+Ctrl+l" = "exec ${pkgs.swaylock}/bin/swaylock -fF";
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

  programs.swaylock = {
    enable = true;
    settings = {
      image = "~/.wallpaper.png";
      ignore-empty-password = true;

      indicator-radius = 100;
      indicator-thickness = 30;
      
      #font=FiraGO Regular
      #font-size=11
      
      text-color = "00000000";
      text-clear-color = "00000000";
      text-caps-lock-color = "00000000";
      text-ver-color = "0000000";
      text-wrong-color = "00000000";
      
      color = "00000";
      separator-color = "3b42520";
      
      # Sets the color of the key press highlight segments.
      key-hl-color = "a3be8c";
      # Sets the color of backspace highlight segments.
      bs-hl-color = "ebcb8b";
      
      caps-lock-key-hl-color = "d08770";
      caps-lock-bs-hl-color = "d08770";
      
      
      # Sets the color of the inside of the indicator.
      inside-color = "2e344000";
      inside-clear-color = "ebcb8b00";
      inside-caps-lock-color = "d0877000";
      inside-ver-color = "a3be8c00";
      inside-wrong-color = "bf616a00";
      line-uses-inside = true;
      
      # Sets the color of the ring of the indicator when typing or idle.
      ring-color ="3b4252";
      ring-clear-color ="ebcb8b";
      ring-caps-lock-color ="d08770";
      ring-ver-color = "a3be8c";
      ring-wrong-color = "bf616a";
    };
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
    timeouts = [
      # { 
      #   timeout = 180;
      #   command = "'notify-send 'Locking in 5 seconds' -t 5000'";
      # }

      # {
      #   timeout = 180;
      #   command = "${pkgs.sway}/bin/swaymsg 'output * dpms off'";
      #   resumeCommand = "${pkgs.sway}/bin/swaymsg 'output * dpms on'";
      # }
      # {
      #   timeout = 30;
      #   command = "${pkgs.swaylock-effects}/bin/swaylock";
      # }

      # {
      #   timeout = 60;
      #   command = "${pkgs.swaylock-fancy}/bin/swaylock-fancy";
      # }
      # {
      #   timeout = 60;
      #   command = "${pkgs.systemd}/bin/systemctl suspend";
      # }

      { timeout = 300; command = "${pkgs.swaylock}/bin/swaylock -fF"; }
      { timeout = 310; command = "${pkgs.systemd}/bin/systemctl suspend"; }
    ];
    # events = [
    #   {
    #     event = "before-sleep";
    #     # command = "${pkgs.swaylock-effects}/bin/swaylock -f -c 000000";
    #     command = "${pkgs.swaylock-fancy}/bin/swaylock-fancy";
    #   }
    # ];
  };

  home.packages = with pkgs; [
    grim
    slurp
    wl-clipboard
    mako # notifications
    # libnotify
    # swaybg
  ];
}
