{
  flake.modules.homeManager.core =
    { lib, pkgs, ... }:
    let
      alacrittyWithIcon =
        pkgs.runCommand "alacritty-${pkgs.alacritty.version}-custom-icon"
          {
            inherit (pkgs.alacritty) meta;
            inherit (pkgs.alacritty) version;
          }
          ''
            cp -R ${pkgs.alacritty} $out
            chmod -R u+w $out
            cp ${./alacritty/Alacritty.icns} $out/Applications/Alacritty.app/Contents/Resources/alacritty.icns
          '';
    in
    {
      programs.alacritty = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
        enable = true;
        package = alacrittyWithIcon;

        settings = {
          window = {
            option_as_alt = "Both";
            decorations = "Buttonless";
            decorations_theme_variant = "Dark";
            padding = {
              x = 5;
              y = 0;
            };
          };

          scrolling.history = 100000;

          cursor.style.shape = "Beam";

          font = {
            size = 14.0;
            offset = {
              x = 2;
              y = 1;
            };
            normal = {
              family = "RobotoMono Nerd Font";
              style = "Regular";
            };
            bold = {
              family = "RobotoMono Nerd Font";
              style = "Bold";
            };
            italic = {
              family = "RobotoMono Nerd Font";
              style = "Italic";
            };
            bold_italic = {
              family = "RobotoMono Nerd Font";
              style = "Bold Italic";
            };
          };

          keyboard.bindings = [
            {
              key = "3";
              mods = "Option";
              chars = "#";
            }
            {
              key = "Right";
              mods = "Command | Option";
              action = "SelectNextTab";
            }
            {
              key = "Left";
              mods = "Command | Option";
              action = "SelectPreviousTab";
            }
          ];
        };
      };
    };
}
