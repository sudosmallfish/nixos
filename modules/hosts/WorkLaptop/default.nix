{ self, inputs, ... }: {

	flake.nixosConfigurations.workLaptop = inputs.nixpkgs.lib.nixosSystem {
		modules = with self.nixosModules; [
			workLaptop-Configuration
			intelDrivers
			audio
			core
			bottles
			programing
			office
			kitty
			network
			unfree
			extra
			starship
			workLaptopNiri
		];
	};
}
