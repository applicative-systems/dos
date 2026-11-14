let
  user = {
    users.users.alice = {
      isNormalUser = true;
      hashedPassword = "!";
    };
  };
in
{
  name = "ber-3-12";

  nodes = {
    gnome =
      { pkgs, ... }:
      {
        imports = [ user ];
        grundschutz.requirements."BER.3.12" = {
          enable = true;
          timeout = 5;
        };
        services.desktopManager.gnome.enable = true;
        services.displayManager.gdm.enable = true;
        environment.systemPackages = [ pkgs.dconf ];
        # gsettings outside a GNOME session: point it at the schemas
        environment.variables.GSETTINGS_SCHEMA_DIR = pkgs.glib.getSchemaPath pkgs.gsettings-desktop-schemas;
      };

    plasma =
      { pkgs, ... }:
      {
        imports = [ user ];
        grundschutz.requirements."BER.3.12".enable = true;
        services.desktopManager.plasma6.enable = true;
        services.displayManager.plasma-login-manager.enable = true;
        environment.systemPackages = [ pkgs.kdePackages.kconfig ];
      };
  };

  testScript = ''
    import shlex

    start_all()

    def as_alice(machine, command):
        return machine.succeed(f"timeout 60 su -l alice -c {shlex.quote(command)}").strip()

    with subtest("BER.3.12 GNOME: locked idle lock after 5 minutes"):
        gnome.wait_for_unit("multi-user.target")
        t.assertEqual(as_alice(gnome, "dconf read /org/gnome/desktop/session/idle-delay"), "uint32 300")
        t.assertEqual(as_alice(gnome, "dconf read /org/gnome/desktop/screensaver/lock-enabled"), "true")
        t.assertEqual(as_alice(gnome, "dconf read /org/gnome/desktop/screensaver/lock-delay"), "uint32 0")
        # what GNOME sees, and the keys are locked against user changes
        t.assertEqual(as_alice(gnome, "gsettings get org.gnome.desktop.session idle-delay"), "uint32 300")
        for schema, key in [
            ("org.gnome.desktop.session", "idle-delay"),
            ("org.gnome.desktop.screensaver", "lock-enabled"),
            ("org.gnome.desktop.screensaver", "lock-delay"),
        ]:
            t.assertEqual(as_alice(gnome, f"gsettings writable {schema} {key}"), "false", key)

    with subtest("BER.3.12 Plasma: user kscreenlockerrc is ignored"):
        plasma.wait_for_unit("multi-user.target")
        as_alice(plasma, "mkdir -p ~/.config && printf '[Daemon]\\nAutolock=false\\nTimeout=60\\nLockOnResume=false\\n' > ~/.config/kscreenlockerrc")
        read = "kreadconfig6 --file kscreenlockerrc --group Daemon --key {}"
        t.assertEqual(as_alice(plasma, read.format("Timeout")), "15")
        t.assertEqual(as_alice(plasma, read.format("Autolock")), "true")
        t.assertEqual(as_alice(plasma, read.format("LockOnResume")), "true")
  '';
}
