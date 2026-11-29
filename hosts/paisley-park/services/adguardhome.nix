{
  services.adguardhome = {
    enable = true;
    openFirewall = true;
    # Equivalent to the deprecated `port = 8082`, which the module expanded to
    # "${defaultHost}:${port}" with defaultHost = 0.0.0.0.
    settings.http.address = "0.0.0.0:8082";
  };
}
