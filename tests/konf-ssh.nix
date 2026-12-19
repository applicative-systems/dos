# NixOS test module (as consumed by pkgs.testers.runNixOSTest).
# Covers KONF.2.2, KONF.4.3 and KONF.4.4 on a real sshd, in containers (only
# userspace is involved, so no VM is needed). KONF.5.1 cannot be
# enabled on a test VM: the test driver gives root an empty password and
# console autologin (covered by the 5-1 assertion test in checks/assertion-cases.nix instead).
# The expected algorithm sets are taken from BSI TR-02102-4 (2026-01), tables 2-5.
{ hostPkgs, ... }:
let
  keys = {
    ecdsa = {
      public = "ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBIyl43eQdeOcA7fjbtLzi84I19vYYZ1nI/Nx1lMs9bbZHe+4WV7VmjER2J2SjP+rTB9vW047Rc9fUtE43k8QY4k= snakeoil-ecdsa";
      private = ''
        -----BEGIN OPENSSH PRIVATE KEY-----
        b3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAaAAAABNlY2RzYS
        1zaGEyLW5pc3RwMjU2AAAACG5pc3RwMjU2AAAAQQSMpeN3kHXjnAO3427S84vOCNfb2GGd
        ZyPzcdZTLPW22R3vuFle1ZoxEdidkoz/q0wfb1tOO0XPX1LRON5PEGOJAAAAqCRz328kc9
        9vAAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBIyl43eQdeOcA7fj
        btLzi84I19vYYZ1nI/Nx1lMs9bbZHe+4WV7VmjER2J2SjP+rTB9vW047Rc9fUtE43k8QY4
        kAAAAhAIQR9zEeY4DgGdQW/e8awSt6SB5tPu5WXbof7M/Ci9+LAAAADnNuYWtlb2lsLWVj
        ZHNhAQ==
        -----END OPENSSH PRIVATE KEY-----
      '';
    };
    ed25519 = {
      public = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJZ3re3LpKHaBvrFX2w+aqaQsEafd7GoyohXr/SIlWFS snakeoil-ed25519";
      private = ''
        -----BEGIN OPENSSH PRIVATE KEY-----
        b3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW
        QyNTUxOQAAACCWd63ty6Sh2gb6xV9sPmqmkLBGn3exqMqIV6/0iJVhUgAAAJg3aOr1N2jq
        9QAAAAtzc2gtZWQyNTUxOQAAACCWd63ty6Sh2gb6xV9sPmqmkLBGn3exqMqIV6/0iJVhUg
        AAAEB1mgZ7NA0BVWu0uEUXlWFHbR5PEBaeXsxCyScM0dkGOJZ3re3LpKHaBvrFX2w+aqaQ
        sEafd7GoyohXr/SIlWFSAAAAEHNuYWtlb2lsLWVkMjU1MTkBAgMEBQ==
        -----END OPENSSH PRIVATE KEY-----
      '';
    };
  };
  authorized = [
    keys.ecdsa.public
    keys.ed25519.public
  ];
  privateKey = name: hostPkgs.writeText "snakeoil-${name}" keys.${name}.private;

  sshServer =
    restrictKeyTypes:
    { lib, ... }:
    {
      services.openssh.enable = true;
      grundschutz.requirements = {
        "KONF.2.2" = {
          enable = true;
          inherit restrictKeyTypes;
        };
        "KONF.4.3".enable = true;
        "KONF.4.4".enable = true;
      };
      # Without PAM (forced for containers) sshd refuses accounts locked with "!";
      # "*" means "no password login" but not locked.
      users.users = {
        alice = {
          isNormalUser = true;
          extraGroups = [ "wheel" ];
          hashedPassword = "*";
          openssh.authorizedKeys.keys = authorized;
        };
        bob = {
          isNormalUser = true;
          hashedPassword = "*";
          openssh.authorizedKeys.keys = authorized;
        };
        root = {
          hashedPassword = lib.mkForce "*";
          # the test driver sets an empty hashedPasswordFile, which would win
          hashedPasswordFile = lib.mkForce null;
          openssh.authorizedKeys.keys = authorized;
        };
      };
    };
in
{
  name = "konf-ssh";

  # The Nix build sandbox shows store files with a foreign owner, so ssh rejects
  # the systemd-ssh-proxy drop-in that the client config includes.
  defaults.programs.ssh.systemd-ssh-proxy.enable = false;

  containers = {
    server = sshServer true;

    # KONF.2.2 with restrictKeyTypes = false: transport algorithms only
    relaxed = sshServer false;

    # unrestricted client: offers every key type, so the server is what refuses
    client = { };

    # client with KONF.2.2: ssh_config algorithm lists
    strict = {
      grundschutz.requirements."KONF.2.2".enable = true;
    };

    relaxedClient = {
      grundschutz.requirements."KONF.2.2" = {
        enable = true;
        restrictKeyTypes = false;
      };
    };
  };

  testScript = ''
    start_all()
    for node in [server, relaxed, client, strict, relaxedClient]:
        node.wait_for_unit("multi-user.target")
    # containers default to socket-activated sshd (container-config.nix)
    for node in [server, relaxed]:
        node.wait_for_unit("sshd.socket")
        node.wait_for_open_port(22)

    client.succeed("install -m600 ${privateKey "ecdsa"} /root/id_ecdsa")
    client.succeed("install -m600 ${privateKey "ed25519"} /root/id_ed25519")

    def ssh(user, key, host="server"):
        return (
            f"ssh -i /root/id_{key} -o IdentitiesOnly=yes -o BatchMode=yes "
            f"-o StrictHostKeyChecking=no {user}@{host} true 2>&1"
        )

    def login_works(user, key, host=server):
        status, out = client.execute(ssh(user, key, host.name))
        if status != 0:
            # sshd's reason (e.g. StrictModes: bad ownership or modes) is only
            # in the server's journal; show it together with the checked path
            _, journal = host.execute("journalctl --no-pager -o cat -t sshd -t sshd-session -t sshd-auth")
            _, owners = host.execute(
                f"stat -c '%U:%G %a %n' / /etc /etc/ssh /etc/ssh/authorized_keys.d "
                f"$(readlink -f /etc/ssh/authorized_keys.d/{user})"
            )
            out += f"\n--- sshd journal ---\n{journal}\n--- ownership ---\n{owners}"
        t.assertEqual(status, 0, out)

    def login_refused(user, key, host=server):
        status, out = client.execute(ssh(user, key, host.name))
        t.assertNotEqual(status, 0, out)

    def effective(machine, command):
        out = {}
        for line in machine.succeed(command).splitlines():
            key, _, value = line.partition(" ")
            out[key.lower()] = value
        return out

    KEX = {"diffie-hellman-group-exchange-sha256", "diffie-hellman-group16-sha512",
           "ecdh-sha2-nistp256", "ecdh-sha2-nistp384", "ecdh-sha2-nistp521"}
    CIPHERS = {"aes256-gcm@openssh.com", "aes128-gcm@openssh.com",
               "aes256-ctr", "aes192-ctr", "aes128-ctr"}
    MACS = {"hmac-sha2-512-etm@openssh.com", "hmac-sha2-256-etm@openssh.com",
            "hmac-sha2-512", "hmac-sha2-256"}
    HOSTKEY = {"ecdsa-sha2-nistp256", "ecdsa-sha2-nistp384", "ecdsa-sha2-nistp521"}

    with subtest("KONF.4.3/4.4: an allowed user with an ECDSA key can log in"):
        login_works("alice", "ecdsa")

    with subtest("KONF.2.2: Ed25519 keys are refused although authorized"):
        login_refused("alice", "ed25519")

    with subtest("KONF.4.3: password authentication is refused"):
        status, out = client.execute(
            "ssh -o PreferredAuthentications=password -o PubkeyAuthentication=no "
            "-o BatchMode=yes -o StrictHostKeyChecking=no alice@server true 2>&1"
        )
        t.assertNotEqual(status, 0)
        t.assertIn("Permission denied (publickey)", out)

    with subtest("KONF.4.4: root and users outside AllowGroups are refused"):
        login_refused("root", "ecdsa")
        login_refused("bob", "ecdsa")

    with subtest("KONF.2.2: server offers only an ECDSA host key"):
        scan = client.succeed("ssh-keyscan server 2>/dev/null")
        t.assertIn("ecdsa-sha2-nistp384", scan)
        t.assertNotIn("ssh-ed25519", scan)
        t.assertNotIn("ssh-rsa", scan)

    with subtest("effective sshd configuration"):
        cfg = effective(server, "sshd -T")
        t.assertIn("kexalgorithms", cfg, sorted(cfg))
        t.assertEqual(set(cfg["kexalgorithms"].split(",")), KEX)
        t.assertEqual(set(cfg["ciphers"].split(",")), CIPHERS)
        t.assertEqual(set(cfg["macs"].split(",")), MACS)
        t.assertEqual(set(cfg["hostkeyalgorithms"].split(",")), HOSTKEY)
        t.assertLessEqual(
            set(cfg["pubkeyacceptedalgorithms"].split(",")),
            HOSTKEY | {"sk-ecdsa-sha2-nistp256@openssh.com"},
        )
        t.assertEqual(cfg["rekeylimit"], "1073741824 3600")
        for key, value in {
            "passwordauthentication": "no",
            "kbdinteractiveauthentication": "no",
            "permitemptypasswords": "no",
            "hostbasedauthentication": "no",
            "pubkeyauthentication": "yes",
            "authenticationmethods": "publickey",
            "permitrootlogin": "no",
            "allowgroups": "wheel",
            "allowtcpforwarding": "no",
            "allowagentforwarding": "no",
            "x11forwarding": "no",
            "gatewayports": "no",
            "permittunnel": "no",
        }.items():
            t.assertEqual(cfg[key], value, key)

    with subtest("KONF.2.2: ssh client algorithm lists"):
        cfg = effective(strict, "ssh -G server")
        t.assertIn("kexalgorithms", cfg, sorted(cfg))
        t.assertEqual(set(cfg["kexalgorithms"].split(",")), KEX)
        t.assertEqual(set(cfg["ciphers"].split(",")), CIPHERS)
        t.assertEqual(set(cfg["macs"].split(",")), MACS)
        t.assertEqual(set(cfg["hostkeyalgorithms"].split(",")), HOSTKEY)

    with subtest("KONF.2.2 restrictKeyTypes = false: any key type, TR transport algorithms"):
        login_works("alice", "ed25519", relaxed)
        login_works("alice", "ecdsa", relaxed)
        t.assertIn("ssh-ed25519", client.succeed("ssh-keyscan relaxed 2>/dev/null"))
        cfg = effective(relaxed, "sshd -T")
        t.assertEqual(set(cfg["kexalgorithms"].split(",")), KEX)
        t.assertEqual(set(cfg["ciphers"].split(",")), CIPHERS)
        t.assertEqual(set(cfg["macs"].split(",")), MACS)
        t.assertIn("ssh-ed25519", cfg["pubkeyacceptedalgorithms"])
        t.assertEqual(cfg["rekeylimit"], "1073741824 3600")
        # the lockout guard and the other KONF.4.x settings still hold
        login_refused("root", "ed25519", relaxed)
        login_refused("bob", "ed25519", relaxed)

    with subtest("KONF.2.2 restrictKeyTypes = false: ssh client"):
        cfg = effective(relaxedClient, "ssh -G relaxed")
        t.assertEqual(set(cfg["kexalgorithms"].split(",")), KEX)
        t.assertEqual(set(cfg["ciphers"].split(",")), CIPHERS)
        t.assertEqual(set(cfg["macs"].split(",")), MACS)
        t.assertIn("ssh-ed25519", cfg["hostkeyalgorithms"])
  '';
}
