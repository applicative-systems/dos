# DET.5.11 Automatisierte Überwachung von Systemupdates (normal-SdT, SOLLTE)
# Interpretation: an automated mechanism watches whether the system is
# patched. KONF.8.1 is that mechanism: with method "autoUpgrade" the system
# checks the configured flake for a new revision and switches to it, with
# "notify" a timer warns once nixpkgs is older than maxAge days. This
# requirement enables KONF.8.1. Hosts whose updates are pushed centrally
# exempt KONF.8.1 and this requirement, and name the monitoring of that
# process in the exemption.
# Status "partial": per host only; no fleet-wide patch metrics (mean time to
# patch, share of patched systems) as the guidance suggests.
import ../../lib/mkCoveredRequirement.nix {
  id = "DET.5.11";
  by = [ "KONF.8.1" ];
}
