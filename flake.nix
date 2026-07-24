{
	description = "Unified Modular NixOS Flake Configuration";

	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { self, nixpkgs, home-manager, ... }@inputs:
		let
			mkSystem = { system ? "x86_64-linux", extraModules ? [ ] }:
			nixpkgs.lib.nixosSystem {
				inherit system;
				specialArgs = { inherit inputs; };
				modules = [
					./configuration.nix
					home-manager.nixosModules.home-manager
					{
						home-manager.useGlobalPkgs = true;
						home-manager.useUserPackages = true;
						home-manager.users.alm = import ./home.nix;
					}
				] ++ extraModules;
			};
		in
		{
			nixosConfigurations = {
				base = mkSystem { };

				nvidia = mkSystem {
					extraModules = [ ./modules/nvidia.nix ];
				};

				arm-base = mkSystem {
					system = "aarch64-linux";
				};
			};
		};
}