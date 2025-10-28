build:
	nix build .#nixosConfigurations.build-qcow2.config.system.build.qcow2
