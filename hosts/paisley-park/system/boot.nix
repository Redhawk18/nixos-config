{
  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        # Boot-menu entry for RAM testing (Dec 2026 memory-corruption crashes).
        memtest86.enable = true;
      };
      efi.canTouchEfiVariables = true;
    };

    # Recover from crashes instead of sitting frozen: a panic in interrupt
    # context on 2026-12-08 hung the box for ~40 min with panic=0.
    kernel.sysctl = {
      "kernel.panic" = 10; # reboot 10s after a panic
      "kernel.panic_on_oops" = 1; # don't keep running a corrupted kernel
    };

    supportedFilesystems = [ "zfs" ];
    zfs = {
      forceImportRoot = false;
      extraPools = [ "boundman" ];
    };
  };

  # Hardware watchdog (sp5100_tco): reboot if the whole system hard-locks.
  systemd.settings.Manager = {
    RuntimeWatchdogSec = "30s";
    RebootWatchdogSec = "10min";
  };
}
