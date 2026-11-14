{
  name = "konf-8-1";

  nodes.machine =
    { lib, ... }:
    {
      grundschutz.requirements."KONF.8.1" = {
        enable = true;
        method = "notify";
      };
      # the test framework forces "test"; pin a nixpkgs date (beats its mkForce)
      system.nixos.versionSuffix = lib.mkOverride 40 ".20261101.0000000";
      users.users.alice = {
        isNormalUser = true;
        hashedPassword = "!";
      };
    };

  testScript =
    { nodes, ... }:
    let
      check = nodes.machine.systemd.user.services.grundschutz-update-check.serviceConfig.ExecStart;
    in
    ''
      machine.wait_for_unit("multi-user.target")

      with subtest("KONF.8.1 notify: user timer is installed and enabled"):
          machine.succeed("test -e /etc/systemd/user/timers.target.wants/grundschutz-update-check.timer")
          machine.succeed("systemctl --user --global is-enabled grundschutz-update-check.timer")

      with subtest("KONF.8.1 notify: 9 days after the nixpkgs date, no warning"):
          machine.succeed("date -s 2026-11-10")
          out = machine.succeed("su -l alice -c ${check}")
          t.assertIn("9 days old (limit 14)", out)
          t.assertNotIn("<4>", out)

      with subtest("KONF.8.1 notify: warns once nixpkgs is older than maxAge"):
          machine.succeed("date -s 2026-12-01")
          # notify-send has no session bus here; the check must still succeed
          out = machine.succeed("su -l alice -c ${check} 2>&1")
          t.assertIn("<4>KONF.8.1: nixpkgs of this system is 30 days old", out)
          t.assertIn("update the flake inputs and rebuild", out)
    '';
}
