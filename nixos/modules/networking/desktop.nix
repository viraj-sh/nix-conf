{lib, ...}: let
  ip = "192.168.1.104";
  hostnames = [];
  combinedHostEntry = "${ip} " + lib.concatStringsSep " " hostnames;
in {
  imports = [
  ];
  networking = {
    extraHosts = combinedHostEntry;
    hostName = "virajs-desktop";
  };
  networking.wireless.enable = true;
  networking.interfaces.enp1s0.ipv4.addresses = [
    {
      address = "192.168.1.103";
      prefixLength = 24;
    }
  ];
  networking.networkmanager.insertNameservers = ["1.1.1.1" "8.8.8.8"];
  networking.firewall = {
    enable = true;
  };
  services.resolved.enable = true;
  networking.networkmanager.dns = "systemd-resolved";
}
