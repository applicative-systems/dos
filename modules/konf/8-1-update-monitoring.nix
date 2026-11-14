# KONF.8.1 Automatische Überprüfung (normal-SdT, SOLLTE)
# Interpretation: the system checks for updates on its own. Two methods, both
# named in the guidance (roll out automatically, or notify administrators and
# affected users):
#   method = "autoUpgrade" (default): system.autoUpgrade periodically fetches
#     the configured flake (or channel) and switches to it. Deployments that
#     push updates centrally (CI, colmena, deploy-rs) set the requirement
#     exempt and name that process.
#   method = "notify" (desktops updated by hand): a systemd user timer checks
#     at login and daily how old the nixpkgs revision of the running system
#     is. Older than maxAge days, it logs a warning to the journal and shows a
#     desktop notification (notify-send). Nothing is installed.
# Status "partial": autoUpgrade only finds updates that reach the flake's
# lock file; bumping inputs (e.g. a scheduled CI job) is up to the user.
# "notify" uses the age of nixpkgs as a proxy for missing security updates; it
# does not compare against upstream or know about other inputs.
import ../../lib/mkRequirement.nix {
  id = "KONF.8.1";

  options = lib: {
    method = lib.mkOption {
      type = lib.types.enum [
        "autoUpgrade"
        "notify"
      ];
      default = "autoUpgrade";
      description = ''
        `autoUpgrade`: system.autoUpgrade must be enabled. `notify`: users are
        notified when the running system's nixpkgs is older than `maxAge` days.
      '';
    };
    maxAge = lib.mkOption {
      type = lib.types.ints.positive;
      default = 14;
      description = "Days after the nixpkgs revision date from which `notify` warns.";
    };
  };

  apply =
    {
      config,
      lib,
      pkgs,
      cfg,
      ...
    }:
    let
      notify = cfg.method == "notify";
      # versionSuffix is ".YYYYMMDD.<rev>" for flake and git checkouts of nixpkgs
      date = builtins.match "\\.([0-9]{8})\\..*" config.system.nixos.versionSuffix;
      revisionDate = if date == null then "" else builtins.head date;

      check = pkgs.writeShellApplication {
        name = "grundschutz-update-check";
        runtimeInputs = [
          pkgs.coreutils
          pkgs.libnotify
        ];
        text = ''
          built=$(date -d ${revisionDate} +%s)
          age=$(( ($(date +%s) - built) / 86400 ))
          if [ "$age" -le ${toString cfg.maxAge} ]; then
            echo "KONF.8.1: nixpkgs of this system is $age days old (limit ${toString cfg.maxAge})."
            exit 0
          fi
          msg="nixpkgs of this system is $age days old (${config.system.nixos.version}); update the flake inputs and rebuild."
          echo "<4>KONF.8.1: $msg"
          notify-send --urgency=critical --app-name=Grundschutz "Security updates due" "$msg" || true
        '';
      };
    in
    lib.mkMerge [
      {
        assertions = [
          {
            assertion = notify || config.system.autoUpgrade.enable;
            message = "KONF.8.1: system.autoUpgrade.enable must be true (or set grundschutz.requirements.\"KONF.8.1\".method = \"notify\", or exempt it and describe how updates are rolled out).";
          }
          {
            assertion = !notify || date != null;
            message = "KONF.8.1: method \"notify\" needs the nixpkgs revision date in system.nixos.versionSuffix (is \"${config.system.nixos.versionSuffix}\"); use nixpkgs from a flake or git checkout.";
          }
        ];
      }
      (lib.mkIf notify {
        systemd.user.services.grundschutz-update-check = {
          description = "Check whether this system needs security updates (KONF.8.1)";
          serviceConfig = {
            Type = "oneshot";
            ExecStart = lib.getExe check;
          };
        };
        systemd.user.timers.grundschutz-update-check = {
          wantedBy = [ "timers.target" ];
          timerConfig = {
            OnStartupSec = "5min";
            OnCalendar = "daily";
            Persistent = true;
          };
        };
      })
    ];
}
