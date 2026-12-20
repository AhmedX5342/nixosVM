{
	description = "NixOS";

	inputs = {
		nixpkgs.url = "nixpkgs/nixos-26.05";
		nixpkgs-unstable.url = "nixpkgs/nixpkgs-unstable";

		home-manager = {
			url = "github:nix-community/home-manager/release-26.05";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { self, nixpkgs, nixpkgs-unstable, home-manager, ... }: {
		nixosConfigurations.nixos-ahmed = nixpkgs.lib.nixosSystem {
			system = "x86_64-linux";

			modules = [
				./configuration.nix
				home-manager.nixosModules.home-manager
				{
					home-manager = {
						useGlobalPkgs = true;
						useUserPackages = true;
						users.ahmed = import ./home.nix;

						extraSpecialArgs = {
							unstablePkgs = import nixpkgs-unstable {
								system = "x86_64-linux";
							};
						};

						backupFileExtension = "backup";
					};
				}
			];
		};
	};
}
