{host, ...}: {
  wayland.windowManager.hyprland = {
    extraConfig = ''
        hl.on("hyprland.start", function()
          hl.exec_cmd("discord")
        end)
    '';
  };
}
