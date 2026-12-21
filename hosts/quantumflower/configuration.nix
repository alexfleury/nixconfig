{ config, pkgs, ... }: {

  boot = {
    # The kernel param "preempt=full" fixed buzzing sound in Hogwarts Legacy.
    kernelParams = [
      "quiet"
      "splash"
      "consoleblank=60"
      "systemd.restore_state=1"
    ];
    # sg is for the usb CD drive.
    kernelModules = [ "sg" ];
    kernelPackages = pkgs.linuxPackages_latest;
    loader.efi.canTouchEfiVariables = true;
    loader.systemd-boot = {
      enable = true;
      configurationLimit = 5;
      consoleMode = "max";
      memtest86.enable = true;
    };
  };

  networking = {
    hostName = "quantumflower";
    networkmanager.enable = true;
    networkmanager.dns = "dnsmasq";
    networkmanager.plugins = [ pkgs.networkmanager-openvpn ];
  };
  # Somehow needed for protonvpn-gui.
  services.gnome.gnome-keyring.enable = true;

  console.keyMap = "ca";
  i18n.defaultLocale = "en_CA.UTF-8";
  time.timeZone = "America/Toronto";

  hardware.enableRedistributableFirmware = true;

  # Controlling monitor settings via software.
  hardware.i2c.enable = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  hardware.amdgpu = {
    initrd.enable = true;
    overdrive.enable = true;
  };

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
    settings = {
      General = {
        Experimental = true;
        FastConnectable = true;
      };
    };
  };
  services.blueman.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
  };

  # Persistent volume on usb speaker.
  hardware.alsa.enablePersistence = true;

  environment = {
    shells = [ pkgs.bash ];
    sessionVariables = {
      NIXOS_OZONE_WL = "1";
      MOZ_ENABLE_WAYLAND = "1";
    };
    #loginShellInit = ''[[ "$(tty)" = "/dev/tty1" ]] && start-hyprland'';
    loginShellInit = ''
      if uwsm check may-start; then
        exec uwsm start hyprland.desktop
      fi
    '';
    # Use gamescope in a new session.
    #[[ "$(tty)" = "/dev/tty2" ]] && \
    # gamescope -e --hdr-enabled -- steam -tenfoot &> /dev/null
    localBinInPath = true;
  };

  services.openssh = {
    enable = true;
    settings.PermitRootLogin = "no";
  };

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  security = {
    # Note that PAM must be configured to enable hyprlock to perform
    # authentication. The package installed through home-manager will not be
    # able to unlock the session without this configurations.
    # https://mynixos.com/home-manager/option/programs.hyprlock.enable
    pam.services.hyprlock = {};
    # For realtime audio (used by pulseaudio or pipewire).
    rtkit.enable = true;
  };

  programs.bash.enable = true;

  # Fix for running software in imperative mode.
  programs.nix-ld = {
    enable = true;
    libraries = pkgs.steam-run.args.multiPkgs pkgs;
  };

  environment.systemPackages = with pkgs; [
    btrfs-progs             # BTRFS management tools.
    lact                    # Linux AMDGPU Controller.
    networkmanagerapplet    # NetworkManager menu.
  ];

  systemd.packages = with pkgs; [ lact ];
  systemd.services.lactd.wantedBy = [ "multi-user.target" ];

  # Fixes
  # Mount point '/boot' which backs the random seed file is world accessible,
  # which is a security hole!
  # https://discourse.nixos.org/t/nixos-install-with-custom-flake-results-in-boot-being-world-accessible/34555/17
  fileSystems."/boot".options = [ "umask=0077" "defaults" ];

  programs.gamescope.args = [
    "-W 3840"
    "-H 2160"
    "--adaptive-sync"
    "--hdr-enabled"
    "-f"
  ];

  programs.proton-vpn = {
    gui.enable = true;
    splitTunneling.enable = true;
    protonProtocols.enable = true;
  };

  extraServices = {
    dolphin.enable = true;
    gaming.enable = true;
    printing.enable = true;
    openrgb.enable = true;
    qmk.enable = true;
    vms.enable = true;
    windowsapps.enable = false;
  };
}
