{ config, ... }:

let
  colors = config.lib.stylix.colors;
  color = name: "#${colors.${name}}";
in
{
  xdg.configFile."Dawnbreak-MC-Launcher/theme.json".text =
    builtins.toJSON {
      schemaVersion = 1;
      mode = config.stylix.polarity;

      colors = {
        background = color "base00";
        surface = color "base01";
        surfaceAlt = color "base02";
        text = color "base05";
        muted = color "base04";
        accent = color "base0D";
        accentText = color "base00";
        border = color "base03";
        success = color "base0B";
        warning = color "base0A";
        error = color "base08";
      };
    };
}
