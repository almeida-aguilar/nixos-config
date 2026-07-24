{ config, pkgs, ... }:
{
    home.packages = with pkgs; [
        waybar
        rofi-wayland
    ];
    
    wayland.windowManager.hyprland = {
      enable = true;
      xwayland.enable = true;
      
      settings = {
          "$mod" = "SUPER";
          "$terminal" = "alacritty";
      
          
          monitor = [
              ",preferred,auto,1"
          ];
          
          exec-once = [
              "waybar"
          ];
          
          bind = [
              "$mod, RETURN, exec, $terminal"
              "$mod, Q, killactive"
              "$mod, SHIFT, E, exit"
              "$mod, D, exec, rofi -show drun"
          ];
          
          general = {
              gaps_in = 5;
              gaps_out = 10;
              border_size = 2;
            };
        };
    };
}