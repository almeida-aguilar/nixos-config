{ config, pkgs, ... }:
{
    imports = [
        ./hyprland.nix
    ];
    
	home.username = "alm";
	home.homeDirectory = "/home/alm";
	home.stateVersion = "26.05";

	home.packages = with pkgs; [
		alacritty
		git
		fresh-editor
        helix
	];

	programs.home-manager.enable = true;
}
