{ config, ... }: {
  services.sunshine = {
    enable = true;
    openFirewall = true;
    capSysAdmin = true;

    settings = {
      sunshine_name = config.networking.hostName;
      controller = true;
      output_name = 1;

      min_threads = 8;
      capture = "kwin"; # Sunshine 2026.9+ drops CAP_SYS_ADMIN, so KMS fails; portal hangs on a KDE prompt
      encoder = "vaapi"; # vulkan encoder gives black frames with kwin capture
    };
  };
}
