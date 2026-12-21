---
description: Add the modules to a NixOS system, enable requirements and deviate from them explicitly.
---

# Usage

Add the flake as an input and import a profile, or single requirement modules.

```nix
{
  inputs.grundschutz.url = "github:applicative-systems/dos";

  outputs = { nixpkgs, grundschutz, ... }: {
    nixosConfigurations.server = nixpkgs.lib.nixosSystem {
      modules = [
        grundschutz.nixosProfiles.konf-normal-sdt
        ./configuration.nix
      ];
    };
  };
}
```

## Profiles

`nixosProfiles.konf-normal-sdt` enables every implemented requirement of level `normal-SdT`.
Some requirements need input that only you can provide, or they fail evaluation:

- KONF.2.5: `system.configurationRevision`, e.g. `self.rev or self.dirtyRev or null`
- KONF.3.2: LUKS-encrypted storage (`boot.initrd.luks.devices`), or a description of other encryption such as ZFS native encryption in `grundschutz.requirements."KONF.3.2".otherEncryption`
- KONF.4.5: `grundschutz.requirements."KONF.4.5".allowedTimeServers`
- KONF.8.1 and KONF.8.2: `system.autoUpgrade.enable`, or an exemption if updates are rolled out centrally (CI, colmena, deploy-rs); then exempt DET.5.11 as well (see below)

KONF.3.1 enables the TPM2 stack; on hardware without TPM, exempt it.

Some requirements are covered by the module of another one: DET.5.11 by KONF.8.1, BER.5.4 and BER.7.8 by KONF.2.2, BER.5.6 by KONF.2.3 and KONF.5.1.
They switch the covering requirement on, and evaluation fails while it is disabled or exempted, so a deviation is stated under both IDs.
BER.5.4 also fails while `"KONF.2.2".restrictKeyTypes = false`, because it is about the key types themselves.

### Desktops and laptops

`nixosProfiles.konf-normal-sdt-desktop` enables the same requirements, with the interpretations a graphical workstation needs:

- KONF.3.8: removable media may be mounted by udisks2 (which GNOME, Plasma and fwupd need), but only `noexec,nosuid,nodev`, and users cannot request `exec`, `suid` or `dev`.
- KONF.8.1: instead of requiring `system.autoUpgrade`, a user timer warns in the journal and with a desktop notification once the system's nixpkgs is older than `maxAge` days (default 14).

It needs the same input as `konf-normal-sdt`, except that KONF.8.1 no longer needs `system.autoUpgrade`. Settings that desktops commonly add:

```nix
grundschutz.requirements = {
  # keep KEX/cipher/MAC rules, allow Ed25519/RSA host and user keys
  # (most servers you connect to, GitHub included, use Ed25519 host keys)
  "KONF.2.2".restrictKeyTypes = false;
  "BER.5.4".exempt = "Ed25519/RSA SSH keys accepted, KONF.2.2 restrictKeyTypes = false";
  "KONF.2.4".keepServices = [ "bluetooth" "printing" "avahi" ];
  "KONF.2.5".allowDirty = true; # rebuilding from an uncommitted working tree
  "KONF.6.4".privilegeEscalation = "run0";
};
# KONF.8.2: install updates without rebooting the machine under its user ...
system.autoUpgrade.operation = "switch";
# ... or, for machines updated by hand:
# grundschutz.requirements."KONF.8.2".exempt = "updated manually via nixos-rebuild";
```

## Single requirements

`nixosModules.default` declares all requirements without enabling any.
Enable them one by one:

```nix
{
  imports = [ grundschutz.nixosModules.default ];
  grundschutz.requirements."KONF.7.15".enable = true;
}
```

## Deviations

Every requirement has an `exempt` option.
It takes the reason for the deviation, disables the requirement's enforcement and emits a warning on every build, so the deviation stays visible:

```nix
grundschutz.requirements."KONF.7.15".exempt = "Firewalling done upstream, see R-42";
```

## Failed assertions

When the configuration contradicts a requirement, evaluation fails with a message that starts with the requirement ID, e.g. `KONF.4.5: ...`.
The [requirement page](requirements/index.md) of that ID explains what we enforce and quotes the original BSI text.
