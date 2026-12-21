# BER.5.6 Vorkonfigurierte Authentisierungsmittel von IT-Systemen (normal-SdT, SOLLTE)
# Interpretation: no account works with a credential that comes with the
# system. NixOS has no vendor default accounts; what remains are passwords
# written into the configuration (the same on every host built from it, and
# readable in the Nix store) and accounts without a password. KONF.2.3 rejects
# the first, KONF.5.1 the second, so this requirement enables both.
# Status "partial": well-known password hashes and preinstalled keys or
# certificates are not detected.
import ../../lib/mkCoveredRequirement.nix {
  id = "BER.5.6";
  by = [
    "KONF.2.3"
    "KONF.5.1"
  ];
}
