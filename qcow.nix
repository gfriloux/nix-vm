{ config, lib, pkgs, modulesPath, ... }:
{
  imports = [
    "${toString modulesPath}/virtualisation/qemu-vm.nix"
  ];

  fileSystems."/" = {
    device = "rpool/root/nixos";
    #autoResize = true;
    fsType = "zfs";
    neededForBoot = true;
  };

  boot.zfs = {
    devNodes = "/dev/disk/by-id/";
    forceImportRoot = lib.mkDefault false;
  };

  boot.kernelPackages = pkgs.linuxPackages_6_12;
  boot.supportedFilesystems = [ "zfs" ];
  boot.loader.grub.devices = ["/dev/vda"];

  networking.hostId = "3ff2b539";


  system.build.qcow2 = pkgs.callPackage (pkgs.path + "/nixos/lib/make-single-disk-zfs-image.nix") {      
    inherit pkgs lib config; # We inherit the config.
    format = "qcow2";
  };
}
