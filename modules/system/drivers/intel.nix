{
	self,
	inputs,
	...
}: {
	flake.nixosModules.intelDrivers = {
	pkgs,
	lib,
	...
	}: {
		hardware.graphics = {
			enable = true;
			enable32Bit = true;
			extraPackages = with pkgs; [
			];
		};
		services.xserver.videoDrivers = ["modesetting"];
	};
}
