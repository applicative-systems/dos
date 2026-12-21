# BER.7.8 Etablierte Algorithmen bei der Schlüsselnutzung (normal-SdT, SOLLTE)
# Interpretation: keys are only used with algorithms of BSI TR-02102.
# KONF.2.2 applies TR-02102-4 to SSH (key exchange, ciphers, MACs and
# signature algorithms of sshd and the ssh client), so this requirement
# enables KONF.2.2.
# Status "partial": SSH only; TLS, disk encryption and GnuPG are not covered.
# KONF.2.2 restrictKeyTypes = false still lets Ed25519 and RSA keys sign;
# BER.5.4 rejects that, this requirement accepts it.
import ../../lib/mkCoveredRequirement.nix {
  id = "BER.7.8";
  by = [ "KONF.2.2" ];
}
