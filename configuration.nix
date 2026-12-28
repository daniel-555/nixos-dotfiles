{
  inputs,
  host,
  lib,
  pkgs,
  config,
  ...
}:

{
  imports = [
    ./hosts/${host}
    ./modules/core
    inputs.stylix.nixosModules.stylix
  ];

  # Workaround for throttled.service requiring upower
  services.upower.enable = true;

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };

    plymouth.enable = true;
  };

  virtualisation = {
    virtualbox = lib.mkIf (host != "laptop") {
      host = {
        enable = true;
        enableExtensionPack = true;
      };
    };

    # libvirtd = {
    #   enable = true;
    #   qemu.vhostUserPackages = [ pkgs.virtiofsd ];
    # };
    # spiceUSBRedirection.enable = true;

    docker.enable = true;
  };

  # programs.virt-manager.enable = true;

  services.usbmuxd.enable = true;

  # services.openssh = {
  #   enable = true;
  #   openFirewall = true;
  # };

  networking.hostName = "${host}";
  networking.networkmanager.enable = true;

  security.pki.caCertificateBlacklist = [
    "Comodo AAA Services root"
  ];

  time.timeZone = "Europe/London";

  i18n.defaultLocale = "en_GB.UTF-8";

  users = {
    defaultUserShell = pkgs.zsh;
    extraGroups.plugdev = { };
    users.daniel = {
      isNormalUser = true;
      description = "daniel";
      extraGroups = [
        "docker"
        "dialout"
        "plugdev"
        "libvirtd"
        "networkmanager"
        "wheel"
        "vboxusers"
        "vboxsf"
      ];
      packages = [ ];
    };
  };

  boot = {
    extraModulePackages = [ config.boot.kernelPackages.evdi ];
    initrd = {
      kernelModules = [ "evdi" ];
    };
  };

  hardware.bluetooth.enable = true;

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  programs.zsh.enable = true;

  # services.getty.autologinUser = "daniel";

  # systemd.services.display-manager.environment = {
  #   XKB_DEFAULT_LAYOUT = "us";
  #   XKB_DEFAULT_OPTIONS = "caps:escape";
  # };

  programs.firefox.enable = true;
  programs.java.enable = true;

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      zlib
      libgcc
    ];
  };

  nixpkgs.config.allowUnfree = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  environment.systemPackages = with pkgs; [
    # utils
    git
    vim
    wget
    docker-compose
    unzip

    # c / c++
    gcc
    libgcc
    gnumake
    cmake
    clang

    waybar
    hyprpaper
    brave
    obsidian
    python3
    teams-for-linux
    zsh
    drawio
    libimobiledevice
    ifuse
  ];

  environment = {
    variables = {
      EDITOR = "nvim";
    };
  };

  programs.ssh = {
    startAgent = true;
    agentTimeout = "6h";

    hosts."*" = {
      order = 100;
      AddKeysToAgent = true;
    };
  };

  system.stateVersion = "26.11";
}
