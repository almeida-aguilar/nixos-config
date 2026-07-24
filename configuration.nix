{ config, pkgs, ...}:
{
	imports = [
		./hardware-configuration.nix
	];

	# --- TURN OFF ON PC ---
	boot.loader.grub = {
		enable = true; 
		device = "/dev/vda";
	};
	# --- TURN OFF ON PC ---

	# --- TURN ON ON PC ---
	# boot.loader.systemd-boot.enable = true;
	# boot.loader.efi.canTouchEfiVariables = true;

	networking.hostName = "nixos";
	networking.networkmanager.enable = true;

	time.timeZone = "America/Lima";
	i18n.defaultLocale = "es_PE.UTF-8";

	nix.settings.experimental-features = [ "nix-command" "flakes" ];

	nixpkgs.config.allowUnfree = true;

	hardware.graphics = {
		enable = true;
		enable32Bit = true;
	};

	programs.hyprland = {
		enable = true;
		xwayland.enable = true;
	};

	services.greetd = {
		enable = true;
		settings.default_session = {
			command = "${pkgs.hyprland}/bin/Hyprland";
			user = "alm";
		};
	};

	users.users.alm = {
		isNormalUser = true;
		extraGroups = [ "wheel" "networkmanager" "video" "audio" ];
		initialPassword = "key";
	};

        console.keyMap = "la-latin1";
    
	system.stateVersion = "26.05";
}
