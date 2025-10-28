{ config, pkgs, lib, inputs, ... }:
{
  home.stateVersion = "25.11";
  home.keyboard.layout = "fr";
  home.language.base = "fr_FR.UTF-8";

  nix-cli.hm.enable = true;

  home.packages = with pkgs; [
    pinentry-curses
    vulnix
  ];

  # Configuring apps
  programs = {
    home-manager.enable = true;
    direnv.enable = true;
  };

  # Set themes
  catppuccin = {
    flavor = "latte";
    cache.enable = true;
    atuin.enable = true;
    bat.enable = true;
    btop.enable = true;
    delta.enable = true;
    fish.enable = true;
    fzf.enable = true;
    lsd.enable = true;
    micro.enable = true;
    zellij.enable = true;
  };
}
