# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, pkgs-unstable, ... }:

{

  boot.kernel.sysctl."net.ipv4.ip_default_ttl" = 65;

  # Flakes
  nix = {
    package = pkgs.nixVersions.stable;
    settings = {
      experimental-features = "nix-command flakes";
    };
  };

  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # boot.kernelPackages = pkgs.linuxPackages_lts;

  hardware.bluetooth.enable = true;

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos"; # Define your hostname.
  # Pick only one of the below networking options.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  networking.networkmanager.enable = true;  # Easiest to use and most distros use this by default.

  # Set your time zone.
   time.timeZone = "Europe/Moscow";

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";
  # console = {
  #   font = "Lat2-Terminus16";
  #   keyMap = "us";
  #   useXkbConfig = true; # use xkb.options in tty.
  # };

  # Enable the X11 windowing system.
  services.xserver.enable = false;

  services.postgresql.enable = true;

  # programs.xwayland.enable = true;
  
  # Display Manager
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  # Hyprland
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  services.v2raya = {
    enable = true;
    cliPackage = pkgs.xray;
  };

  programs.sway = {
  	enable = true;
	wrapperFeatures.gtk = true;
  };

  programs.niri.enable = true;

  services.upower.enable = true;

  networking.firewall.checkReversePath = false;
  networking.nftables.enable = true;

  boot.kernel.sysctl = {
    "net.ipv4.ip_forward" = 1;
    "net.ipv4.conf.all.rp_filter" = 0;
    "net.ipv4.conf.default.rp_filter" = 0;
  };

  boot.kernelModules = [ "xt_TPROXY" ];

  # Configure keymap in X11
  # services.xserver.xkb.layout = "us";
  # services.xserver.xkb.options = "eurosign:e,caps:escape";

  # Enable CUPS to print documents.
  services.printing.enable = true;
  # services.printing.drivers = with pkgs; [
  #   gutenprint
  # ];

  # Enable sound.
  # services.pulseaudio.enable = true;
  # OR
  
  # Audio 
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = true;

  programs.fish.enable = true;

  # Users
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.montony = {
    isNormalUser = true;
    shell = pkgs.fish;

    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
      "audio"
      "vboxusers"
      "libvirtd" 
      "kvm" ]; # Enable ‘sudo’ for the user.
  };

  # programs.firefox.enable = true;

  # For steam and games
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [

   git 
   docker
   gnumake
   postman
   postgresql
   pgadmin4-desktopmode

    blueman

    xwayland-satellite 

    # v2raya
    # xray

    # nftables

    # jetbrains.idea
    zed-editor
    helix
    # vscodium
    tor-browser
    obsidian
    reaper
    steam

    #Virtualisation
    virt-manager
    virt-viewer
    spice
    spice-gtk
    spice-protocol
    spice-vdagent
    virtio-win
    win-spice

    swtpm

    home-manager

    gcc

    gimp

    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.   

    fastfetch

    hyprpaper
    waybar
    rofi
    wl-clipboard

    wget
    curl
    git
    btop
    htop

    brightnessctl
    pavucontrol

    pulseaudio

    adwaita-icon-theme

  ] ++ (with pkgs-unstable; [

    noctalia-shell

  ]);

  services.tlp.enable = true;
  boot.loader.timeout = 1;

  nixpkgs.config.allowUnfree = true;

  # ====== Virtualisation ====== #

  programs.dconf.enable = true;
  
  virtualisation = {
    libvirtd = {
      enable = true;

      qemu = {
        package = pkgs.qemu_kvm;
	swtpm.enable = true;
      };
    };
  
  spiceUSBRedirection.enable = true;
  };

  services.spice-vdagentd.enable = true;
  security.polkit.enable = true;

  # virtualisation.virtualbox.host = {
  #   enable = true;
  #   enableExtensionPack = true;
  # };

  # virtualisation.libvirtd = {
  #   enable = true;
  #   qemu.swtpm.enable = true;
  # };
    
  # programs.virt-manager.enable = true;
  # boot.kernelModules = [ "kvm-amd" ];

  # ============================== #

  fonts = {
    packages = with pkgs; [
      jetbrains-mono
    ];

    fontconfig = {
      enable = true;
      defaultFonts = {
        monospace = [ "JetBrains Mono" ];
      };
    };
  };

  programs.foot = {
    enable = true;
    settings = {
      main = {
        font = "JetBrains Mono:size=16";
      };
    };
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  networking.firewall.enable = true;
  networking.firewall.allowedTCPPorts = [ 2017 20170 20171 20172 ];
  networking.firewall.allowedUDPPorts = [ 2017 20170 20171 20172 ];

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "25.11"; # Did you read the comment?

}

