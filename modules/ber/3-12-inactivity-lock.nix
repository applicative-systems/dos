# BER.3.12 Systemsperre bei Inaktivität (normal-SdT, SOLLTE)
# Interpretation (status "partial"): graphical sessions lock the screen after
# `timeout` minutes of inactivity (the parameter "einer Frist"; the guidance
# names 5-15 minutes), and users cannot change or disable that.
#  - GNOME: a system dconf database sets idle-delay, lock-enabled and
#    lock-delay = 0 and locks the three keys.
#  - Plasma 6: /etc/xdg/kscreenlockerrc with the KDE kiosk marker [$i], so
#    user configuration cannot override Autolock, Timeout and LockOnResume.
#  - Any other display manager setup fails evaluation: configure locking
#    yourself and set the requirement exempt with a reason.
# Not covered: text consoles and SSH sessions (no idle logout), and other
# desktops started next to GNOME/Plasma from the same display manager.
import ../../lib/mkRequirement.nix {
  id = "BER.3.12";

  options = lib: {
    timeout = lib.mkOption {
      type = lib.types.ints.between 1 60;
      default = 15;
      example = 5;
      description = "Minutes of inactivity after which the screen locks.";
    };
  };

  apply =
    {
      config,
      lib,
      cfg,
      ...
    }:
    let
      gnome = config.services.desktopManager.gnome.enable;
      plasma = config.services.desktopManager.plasma6.enable;
    in
    {
      programs.dconf.profiles.user.databases = lib.mkIf gnome [
        {
          settings = {
            "org/gnome/desktop/session".idle-delay = lib.gvariant.mkUint32 (cfg.timeout * 60);
            "org/gnome/desktop/screensaver" = {
              lock-enabled = true;
              lock-delay = lib.gvariant.mkUint32 0;
            };
          };
          locks = [
            "/org/gnome/desktop/session/idle-delay"
            "/org/gnome/desktop/screensaver/lock-enabled"
            "/org/gnome/desktop/screensaver/lock-delay"
          ];
        }
      ];

      # [$i] makes the group immutable: KConfig ignores later files (the
      # user's ~/.config/kscreenlockerrc) for it.
      environment.etc."xdg/kscreenlockerrc" = lib.mkIf plasma {
        text = ''
          [Daemon][$i]
          Autolock=true
          LockOnResume=true
          Timeout=${toString cfg.timeout}
        '';
      };

      assertions = [
        {
          assertion = !config.services.displayManager.enable || gnome || plasma;
          message = "BER.3.12: screen locking is only configured for GNOME and Plasma 6; configure it for this desktop and set grundschutz.requirements.\"BER.3.12\".exempt.";
        }
      ];
    };
}
