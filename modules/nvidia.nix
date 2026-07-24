{ config, pkgs, ...}:
{
	services.xserver.videoDrivers = [ "nvidia" ];

	hardware.nvidia = {
		modesetting.enable = true;
		powerManagement.enable = true;
		open = false;
		nvidiaSettings = true;
		package = config.boot.kernelPackages.nvidiaPackages.stable;
	};

	enviroment.sessionVariables = {
		LIBVA_DRIVER_NAME = "nvidia";
		XDG_SESSION_TYPE = "wayland";
		GBM_BACKEND = "nvidia-drm";
		__GLX_VENDOR_LIBRARY_NAME = "nvidia;"
	};
}
