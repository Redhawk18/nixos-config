# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ pkgs, ... }:
{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix

    ./services/adguardhome.nix
    ./services/calibre.nix
    ./services/cloudflared.nix
    ./services/forgejo.nix
    ./services/immich.nix
    ./services/minecraft.nix
    ./services/nfs.nix
    ./services/romm.nix
    ./services/samba.nix
    ./services/syncthing.nix

    ./system/boot.nix
    ./system/networking.nix
    ./system/users.nix
    ./system/zfs.nix

    ../../common/default.nix
  ];
  ai = true;
  tailscale = true;
  xmrig = true;
  # Rule out xmrig's ryzen_17h MSR tweak as the cause of the Dec 2026
  # memory-corruption crashes (Oops in mas_walk, panic 2026-12-08).
  services.xmrig.settings.randomx.wrmsr = false;

  services.media-hosting = {
    enable = true;
    storageBase = "/boundman";
  };

  # Own uploads live here. torrent-cleaner must never delete or hardlink-fix them
  # (it deleted 62 of them in Nov 2026 and left 16 duplicate torrents with no data).
  # The AnimeBytes FLAC uploads seed straight from deemix Music, which holds the
  # original files.
  services.torrent-cleaner.settings.EXCLUDE_PATHS =
    "/boundman/qbittorrent-original,/boundman/server_files/Random/Music/deemix Music,/boundman/server_files/Random/Music/orpheus-uploads";

  services.cross-seed.settings.torznab = [
    "http://localhost:9696/1/api?apikey=20a94ff4aba24e37b41a30e4f073e04c" # TorrentLeech
    "http://localhost:9696/4/api?apikey=20a94ff4aba24e37b41a30e4f073e04c" # AnimeBytes
    "http://localhost:9696/5/api?apikey=20a94ff4aba24e37b41a30e4f073e04c" # Orpheus
    "http://localhost:9696/6/api?apikey=20a94ff4aba24e37b41a30e4f073e04c" # PrivateHD
  ];

  # Set your time zone.
  time.timeZone = "America/New_York";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Configure keymap in X11
  services.xserver = {
    # Enable the X11 windowing system.
    enable = false;
    xkb.layout = "us";
    xkb.variant = "";

    # Enable the KDE Plasma Desktop Environment.
    # displayManager.sddm.enable = true;
    # desktopManager.plasma5.enable = true;
  };

  # Enable CUPS to print documents.
  # services.printing.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    adguardhome
    btop
    cifs-utils
    cmake
    docker
    docker-compose
    gcc
    git
    gnumake
    htop
    inxi
    megacmd
    neovim
    nfs-utils
    nvtopPackages.full
    openssh
    plex
    qbittorrent-nox
    screen
    smartmontools
    syncthing
    wget
    zfs
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:
  services.openssh.enable = true;

  systemd = {
    targets = {
      sleep.enable = false;
      suspend.enable = false;
      hibernate.enable = false;
      hybrid-sleep.enable = false;
    };
  };

  virtualisation = {
    containers.enable = true;

    docker = {
      enable = true;
      autoPrune.enable = true;
    };

    podman = {
      enable = true;
      autoPrune.enable = true;

      defaultNetwork.settings.dns_enabled = true;
    };
  };

  system = {
    stateVersion = "23.05";
    autoUpgrade = {
      enable = true;
      dates = "weekly";
    };
  };
}
