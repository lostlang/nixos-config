{
  pkgsStable,
  ...
}:
{
  imports = [
    ../../../preset/system/main.nix
  ];

  programs = {
    minecraft-data-copy.enable = true;
  };

  # HACK: for sunshine
  hardware.graphics.package = pkgsStable.mesa;

  networking.firewall.trustedInterfaces = [
    "en*"
    "wl*"
  ];

  services = {
    zerotierone = {
      enable = true;
      interfaces = [ "game" ];
    };
    keyd.enable = true;
    sunshine.enable = true;
  };
}
