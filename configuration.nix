{ config, lib, pkgs, home-manager, ... }: {
  system.stateVersion = "25.11";

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.optimise.automatic = true;
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 5d";
  };

  programs.fish.enable = true;

  users.users = {
    nix = {
      isNormalUser = true;
      extraGroups = [ "wheel" "users" "docker" ];
      initialPassword = "azerty";
      shell = pkgs.fish;
      linger = true;
      openssh.authorizedKeys.keys = [ "sshKey_placeholder" ];
    };
    root = {
      shell = pkgs.fish;
    };
  };

  services = {
    openssh = {
      enable = true;
    };
  };

  security = {
    doas.enable = false;
    sudo.enable = true;
  };

  virtualisation.docker.enable = true;

  environment.systemPackages = with pkgs; [
    docker-compose
  ];
}
