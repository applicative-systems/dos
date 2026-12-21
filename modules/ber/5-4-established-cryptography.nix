# BER.5.4 Nur etablierte Kryptographie (normal-SdT, SOLLTE)
# Interpretation: cryptographic authenticators use only algorithms of a
# recognized standard. KONF.2.2 applies BSI TR-02102-4 to SSH, including the
# types of host and user keys, so this requirement enables KONF.2.2 and
# requires its key type rule (restrictKeyTypes): Ed25519 and RSA keys are not
# in the TR.
# Status "partial": SSH only; password hashes, X.509 certificates,
# FIDO2/passkeys and API tokens are not covered.
import ../../lib/mkCoveredRequirement.nix {
  id = "BER.5.4";
  by = [ "KONF.2.2" ];
  extraAssertions =
    { config, ... }:
    [
      {
        assertion = config.grundschutz.requirements."KONF.2.2".restrictKeyTypes;
        message = "BER.5.4: grundschutz.requirements.\"KONF.2.2\".restrictKeyTypes is false, so SSH accepts Ed25519 and RSA keys, which BSI TR-02102-4 does not list. Set it to true, or set grundschutz.requirements.\"BER.5.4\".exempt.";
      }
    ];
}
