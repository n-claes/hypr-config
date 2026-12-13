# NixOS module for current Hyprland config
# Importd through /etc/nixos/configuration.nix

{ pkgs, ... }:
{
  programs.hyprland.enable = true;
  programs.hyprland.xwayland.enable = true;

  programs.hyprlock.enable = true;
  programs.fish.enable = true;

  security.polkit.enable = true;

  hardware.bluetooth.enable = true;
  services.blueman.enable = true;

  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

  environment.systemPackages = with pkgs; [
    # basic ecosystem pkgs
    hypridle
    hyprpaper
    hyprpolkitagent
    

    # bar + notifications
    waybar
    swaynotificationcenter
    libnotify
    fuzzel
    foot

    # utilities
    wl-clipboard
    cliphist
    grim
    slurp
    brightnessctl
    playerctl
    pavucontrol
    networkmanagerapplet
    nautilus

    # Cursor theme
    adwaita-icon-theme
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts-color-emoji
  ];
}
