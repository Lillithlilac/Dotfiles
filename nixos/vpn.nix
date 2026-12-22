{ config, pkgs, inputs, ... }:
{
	services.openvpn.servers = {
    airVPN-TCP  = {
      config = '' config /home/lielac/openvpn/AirVPN_America_TCP-443-Entry3.ovpn '';
      updateResolvConf = true;
			autoStart = false;
    };
  };
}
