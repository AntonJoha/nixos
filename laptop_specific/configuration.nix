# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  nixpkgs.config.permittedInsecurePackages = [
    "python-2.7.18.8"
  ];

  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ../nixos/nvim.nix
      ../nixos/apps.nix
      ../nixos/python.nix
      ../nixos/rust.nix
      ../nixos/cronjob.nix
      ../nixos/work.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "kentagent"; # Define your hostname.

  # NetworkManager also manages wireless (it sets networking.wireless.enable
  # itself); don't set networking.wireless.* here or it conflicts.
  networking.networkmanager.enable = true;
  hardware.bluetooth.enable = true;
  hardware.bluetooth.settings = {
    General = {
      Enable = "Source,Sink,Media,Socket";
    };
  };
  services.blueman.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Amsterdam";

  # Select internationalisation properties.
  i18n.defaultLocale = "sv_SE.UTF-8";

  # Enable the X11 windowing system.
  services.xserver = {
    enable = true;

    xkb.layout = "se";
    xkb.options = "eurosign:e";

    desktopManager = {
      xterm.enable = false;
    };

    windowManager.i3 = {
      enable = true;
      extraPackages = with pkgs; [
        dmenu
        i3status
        i3lock
        i3blocks
      ];
    };
  };

  services.displayManager.defaultSession = "none+i3";

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # PipeWire (with PulseAudio emulation) is enabled by default once
  # services.xserver.enable is set; nothing further to configure here.

  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.kentagent = {
    isNormalUser = true;
    extraGroups = [ "wheel" "docker" "netdev" "vboxusers" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      firefox
    ];
    initialPassword = "pass";
  };

  # Open ports in the firewall.
  # Or disable the firewall altogether.
  networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "22.05"; # Did you read the comment?

  nixpkgs.overlays = let
    nix-matlab = import (builtins.fetchTarball "https://gitlab.com/doronbehar/nix-matlab/-/archive/master/nix-matlab-master.tar.gz");
  in [
    nix-matlab.overlay
  ];

}
