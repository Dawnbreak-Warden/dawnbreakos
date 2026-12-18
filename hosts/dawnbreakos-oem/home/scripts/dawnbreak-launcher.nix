{ pkgs, ... }:

pkgs.writeShellApplication {
  name = "dawnbreak-launcher";

  runtimeInputs = [
    pkgs.jdk17
  ];

  text = ''
    export LD_LIBRARY_PATH="${pkgs.lib.makeLibraryPath [
      pkgs.flite
      pkgs.gamemode
      pkgs.libxxf86vm
      pkgs.libxcursor
      pkgs.libx11
      pkgs.systemdMinimal
      pkgs.libpulseaudio
      pkgs.libglvnd
      pkgs.vulkan-loader
      pkgs.pipewire
      pkgs.alsa-lib

      # Qt6 dependencies
      pkgs.qt6.qtbase
      pkgs.qt6.qtdeclarative

      # C++ runtime
      pkgs.stdenv.cc.cc.lib
    ]}:/run/opengl-driver/lib''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"

    export DAWNBREAK_BACKEND_JAR="$HOME/Desktop/Dawnbreak Launcher/DBMCLBE.jar"

    exec "$HOME/Desktop/Dawnbreak Launcher/Dawnbreak-MC-Launcher" \
      --working-dir "$HOME/Desktop/Dawnbreak Launcher" \
      "$@"
  '';
}
