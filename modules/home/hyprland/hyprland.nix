{ pkgs, ... }:
{
  home.packages = with pkgs; [
    wl-clipboard
    hyprpicker
    hyprmon
    brightnessctl
  ];

  xdg.configFile."hypr/binds.lua".source = ./binds.lua;

  wayland.windowManager.hyprland = {
    enable = true;
    xwayland.enable = true;
    package = null;
    portalPackage = null;
    systemd.enable = false;

    extraConfig = builtins.readFile ./hyprland.lua;
  };
}
