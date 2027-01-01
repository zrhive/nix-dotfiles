{ inputs, ... }:
{
  imports = [ inputs.sops-nix.nixosModules.sops ];

  sops = {
    defaultSopsFormat = "yaml";
    defaultSopsFile = inputs.secrets + "/secrets.yaml";
    age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
    age.keyFile = "/var/lib/sops/keys.txt";

    secrets = {
      "networks/home/wifi/0/ssid" = { };
      "networks/home/wifi/0/psk" = { };
      "desec/0/domain" = { };
      "desec/0/email" = { };
      "desec/0/token" = { };
      "duckdns/0/token" = { };
    };
  };
}
