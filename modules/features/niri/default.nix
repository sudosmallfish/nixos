{ self, inputs, ... }: {
  flake.nixosModules.niri = { pkgs, lib, ... }: {
    programs.niri = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.myNiri;
    };
    environment.systemPackages = with pkgs; [ 
      xwayland-satellite # xwayland support
    ];
  };

  perSystem = { pkgs, lib, self', ... }: {

    packages.myNiri = inputs.wrappers.wrappers.niri.wrap {
      inherit pkgs;
      settings = {
        window-rule = {
          geometry-corner-radius = 12;
          clip-to-geometry = true;
        };

        spawn-at-startup = [
          #(lib.getExe self'.packages.myNoctalia)
          "noctalia"
          "obsidian"
	      ];

        input = {
          focus-follows-mouse = _: {
            props = {
              max-scroll-amount = "0%";
            };
          };
          keyboard = {
            numlock = true;
            xkb.layout = "us";
            xkb.variant = "dvp";
          };
        };

        gestures.hot-corners = {
          off = _: { };
        };
        prefer-no-csd = true;
        cursor.hide-when-typing = _: {};

        outputs = {
          "DP-3" = {
            mode = "2560x1440@300.002";
            focus-at-startup = _: {};
            position = _: {
              props = {
                x = 0;
                y = 0;
              };
            };
            layout = {
              default-column-width = [ { proportion = 0.80; } ];
              center-focused-column = "on-overflow";
              struts = {
                right = 24;
                left = 24;
              };
            };
          };
          "HDMI-A-1" = {
            transform = "90";
            position = _: {
              props = {
                x = -1200;
                y = -240;
              };
            };
            layout = {
              default-column-width = [ { proportion = 1.0; } ];
              struts = {
                right = 12;
                left = 12;
              };
            };
          };
          "DP-1" = {
            transform = "90";
            position = _: {
              props = {
                x = 2560;
                y = -180;
              };
            };
              layout = {
              default-column-width = [ { proportion = 1.0; } ];
              struts = {
                right = 12;
                left = 12;
              };
            };
          };
        };

        layout = { 
          preset-column-widths = [
            { proportion = 0.80; }
            { proportion = 0.5; }
          ];
          gaps = 10;
          focus-ring = {
          # active-color = "#931a7a";
            off = _: {};
          };
          border = {
            on = _: {};
            width = 2;
            active-color = "#8D1FCF";
            inactive-color = "#4EB7FB";
            urgent-color = "#F2B964";
          };
        };

        binds = {
          #"Mod+S".spawn-sh = "${lib.getExe self'.packages.myNoctalia} ipc panel-toggle launcher";
          "Mod+S".spawn-sh = "noctalia msg panel-toggle launcher";
	        "Mod+Return".spawn-sh = lib.getExe self'.packages.kitty;
          "Mod+B".spawn-sh = "librewolf";
          "Mod+K".spawn-sh = "keepassxc";
          "Mod+M".spawn-sh = "spotify";
          "Mod+C".spawn-sh = "qalculate-qt";
          "Mod+G".spawn-sh = "steam";
          "Mod+V".spawn-sh = "vesktop";
	        "Mod+Q".close-window = _:{};
          "Mod+D".focus-column-left = _: {};
          "Mod+N".focus-column-right = _: {};
          "Mod+Ctrl+D".move-column-left = _: {};
          "Mod+Ctrl+N".move-column-right = _: {};
          "Mod+Ctrl+Shift+D".move-column-to-monitor-left = _: {};
          "Mod+Ctrl+Shift+N".move-column-to-monitor-right = _: {};
          "Mod+Ctrl+Shift+H".move-column-to-workspace-down = _: {};
          "Mod+Ctrl+Shift+T".move-column-to-workspace-up = _: {};
          "Mod+Shift+N".focus-monitor-right = _: {};
          "Mod+Shift+D".focus-monitor-left = _: {};
          "Mod+T".focus-workspace-up = _: {};
          "Mod+H".focus-workspace-down = _: {};
          "Mod+Shift+F".fullscreen-window = _: {};
          "Mod+F".maximize-column = _: {};
          "Mod+R".switch-preset-column-width = _: {};
          "Mod+Shift+R".switch-preset-column-width-back = _: {};
          "Mod+WheelScrollDown".focus-column-right = _: {};
          "Mod+WheelScrollUp".focus-column-left = _: {};
          "XF86AudioPrev".spawn = [ "playerctl" "previous" ];
          "XF86AudioPlay".spawn = [ "playerctl" "play-pause" ];
          "XF86AudioNext".spawn = [ "playerctl" "next" ];
          "XF86AudioMute".spawn = [ "wpctl" "set-mute" "@DEFAULT_SINK@" "toggle" ];
	      };
      };
    };
  };

}
