{
  flake.modules.darwin.core =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      nix.settings = {
        # Required: nix-darwin owns /etc/nix/nix.conf so without this flakes stop working.
        experimental-features = [
          "nix-command"
          "flakes"
        ];
        trusted-users = [ config.system.primaryUser ];
        warn-dirty = false;
        always-allow-substitutes = true;
        max-jobs = "auto";
      };

      launchd.daemons.nh-clean = {
        command = "${lib.getExe pkgs.nh} clean all --keep-since 30d --optimise";
        serviceConfig.StartCalendarInterval = [
          {
            Weekday = 7;
            Hour = 3;
            Minute = 15;
          }
        ];
      };
    };
}
