{ 
	self, 
	inputs,
	lib,
	... 
}: {

	flake.nixosModules.mainPC-Configuration = {pkgs, ... }:
	let
		modules = with self.nixosModules; [ fish ];
	in {

		environment.sessionVariables.NIXOS_OZONE_WL = "1";

		nixpkgs = {
			config.allowUnfreePredicate =
			pkg:
			builtins.elem (lib.getName pkg) [
				"spotify"
				"spotify-spotx"
			];
			overlays = [ inputs.spotx-nix.overlays.default ];		
		};

		networking.hostName = "mainPC";
		networking.networkmanager.enable = true;
		environment.systemPackages = with pkgs; [
			librewolf
			sddm-astronaut
			brave
			foliate
			vesktop
			transmission_4
			transmission_4-qt
			(pkgs.spotify-spotx.override {
				spotxArgs = [
				"-h"
				];
			})
		];

		services.printing = {
			enable = true;
			browsed.enable = true;
		};

		services.xserver.enable = true;
		services.displayManager.sddm = {
			enable = true;
			autoNumlock = true;
			theme = "sddm-astronaut-theme";
			extraPackages = [ pkgs.sddm-astronaut ];
		};

		programs.noctalia.enable = true;

		console.useXkbConfig = true;
		services.xserver.xkb = {
		  layout = "us";
		  variant = "dvp";
		};

		services.desktopManager.plasma6.enable = false;
		programs.dux-shell.excludePackages = "cava";

		imports = modules;
		users.users.reece = {
			isNormalUser = true;
			description = "Reece";
			shell = pkgs.fish;
			extraGroups = [ "root" "wheel" ];
			packages = with pkgs; [
				keepassxc
				secretspec
				tor-browser
			];
		};
	};
}
