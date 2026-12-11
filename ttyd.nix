{ config, pkgs, lib, ... }:

{
  services.ttyd = {
    enable = true;
    writeable = true;
    port = 7681; # Standaardpoort
    # Optioneel: alleen luisteren op localhost (aanrader bij een reverse proxy)
    #interface = "127.0.0.1";
    # Optioneel: basisauthenticatie
    #username = "root";
    #passwordFile = "/pad/naar/wachtwoordbestand"; # Bestand met alleen het wachtwoord
    # Optioneel: xterm.js-instellingen aanpassen
    clientOptions = {
      fontSize = "15";
      fontFamily = "Fira Code";
    };
  };

    networking.firewall = {
    allowedTCPPorts = [ 7681 ];
  };
}