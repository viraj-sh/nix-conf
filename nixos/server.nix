_: {
  imports = [
    ./modules/nix_settings.nix
    ./modules/boot/server.nix
    ./modules/networking
    ./modules/networking/server.nix
    ./modules/users/server.nix
    ./modules/fonts.nix
    ./modules/virtualization.nix
    ./modules/jupyterhub.nix
    ./modules/tailscale.nix
  ];

  # Set your time zone.
  time.timeZone = "Asia/Kolkata";

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;
}
