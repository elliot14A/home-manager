{ config, pkgs, ... }:
{
  age = {
    identityPaths = [ "${config.home.homeDirectory}/.ssh/agenix_ed25519" ];
    secrets = {
      "portkey_api_key" = {
        file = ../secrets/portkey_api_key.age;
      };
    };
  };
}
