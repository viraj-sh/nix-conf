{
  lib,
  ...
}:
let
  ip = "192.168.1.104";
  hostnames = [ ];
  combinedHostEntry = "${ip} " + lib.concatStringsSep " " hostnames;
in
{
  imports = [ ];
  # Hostname
  networking.hostName = "virajs-server";

  networking.interfaces.enp3s0.ipv4.addresses = [
    {
      address = "192.168.1.104";
      prefixLength = 24;
    }
  ];

  networking.defaultGateway = "192.168.1.1";
  networking.nameservers = [
    "1.1.1.1"
    "8.8.8.8"
  ];

  networking.firewall.allowedTCPPorts = [ 8080 1000 5678 8085 9999 20128 3000 ];

  networking.extraHosts = combinedHostEntry;
  networking.interfaces.enp3s0.wakeOnLan.enable = true;
}
