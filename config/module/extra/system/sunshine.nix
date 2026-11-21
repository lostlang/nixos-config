{
  lib,
  pkgsStable,
  ports,
  ...
}:
{
  services.sunshine = {
    enable = lib.mkDefault false;
    # HACK: don't work in unstable
    package = pkgsStable.sunshine;

    autoStart = true;
    capSysAdmin = true;

    settings = {
      capture = "kms";
      port = ports.sunshine.start + 5;
    };
  };
}
