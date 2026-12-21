<!--
SPDX-FileCopyrightText: Bundesamt für Sicherheit in der Informationstechnik (BSI); the grundschutz-nixos contributors
SPDX-License-Identifier: CC-BY-SA-4.0
-->

# Requirement status

Generated from the BSI Grundschutz++ catalog (flake input `bsi-sdt`, CC BY-SA 4.0) and `mapping/mapping.json`. Do not edit; run `tools/update-status.sh`.
Controls without a mapping entry are `unmapped` (not yet triaged). Only groups with something implemented, partial or planned get a table. This is our interpretation, not an official BSI statement.

## Summary

| Group | Title | Total | implemented | partial | planned | manual | not-applicable | deferred | unmapped |
|---|---|---|---|---|---|---|---|---|---|
| GC | Governance und Compliance | 16 | 0 | 0 | 0 | 0 | 0 | 0 | 16 |
| STM | Strukturmodellierung | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 6 |
| UMS | Umsetzung | 11 | 0 | 0 | 0 | 0 | 0 | 0 | 11 |
| VRB | Verbesserung | 10 | 0 | 0 | 0 | 0 | 0 | 0 | 10 |
| PERF | Monitoring-Evaluation | 9 | 0 | 0 | 0 | 0 | 0 | 0 | 9 |
| RRM | Rahmenwerk des Risikomanagements | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| RBT | Risikobehandlung | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| ASST | Informationen und Assets | 46 | 0 | 0 | 0 | 0 | 0 | 0 | 46 |
| PERS | Personal | 19 | 0 | 0 | 0 | 0 | 0 | 0 | 19 |
| BES | Beschaffungsmanagement | 54 | 0 | 0 | 0 | 0 | 0 | 0 | 54 |
| DLS | Dienstleistersteuerung | 12 | 0 | 0 | 0 | 0 | 0 | 0 | 12 |
| TEST | Änderungen und Tests | 16 | 0 | 0 | 0 | 0 | 0 | 0 | 16 |
| GEB | Gebäudemanagement | 46 | 0 | 0 | 0 | 0 | 0 | 0 | 46 |
| SENS | Sensibilisierung | 77 | 0 | 0 | 0 | 0 | 0 | 0 | 77 |
| ARCH | Architektur | 30 | 0 | 0 | 0 | 0 | 0 | 0 | 30 |
| BER | Berechtigung | 72 | 0 | 4 | 0 | 1 | 0 | 0 | 67 |
| NOT | Notfallplanung | 27 | 0 | 0 | 0 | 0 | 0 | 0 | 27 |
| DET | Detektion | 48 | 0 | 1 | 0 | 0 | 0 | 0 | 47 |
| REA | Sicherheitsvorfallsbehandlung | 11 | 0 | 0 | 0 | 0 | 0 | 0 | 11 |
| KONF | Konfiguration | 114 | 1 | 17 | 13 | 24 | 1 | 57 | 1 |
| DEV | Entwicklung | 29 | 0 | 0 | 0 | 0 | 0 | 0 | 29 |
| **all** | | **657** | 1 | 22 | 13 | 25 | 1 | 57 | 538 |

## BER: Berechtigung

| ID | Level | Status | Title | Modules | Tests | Notes |
|---|---|---|---|---|---|---|
| BER.1.1 | normal-SdT | unmapped | Verfahren und Regelungen |  |  |  |
| BER.1.2 | normal-SdT | unmapped | Regelmäßige Überprüfung |  |  |  |
| BER.1.3 | normal-SdT | unmapped | Inventar Authentifizierungs- und Autorisierungssysteme |  |  |  |
| BER.1.4 | normal-SdT | unmapped | Inventar der Berechtigungen |  |  |  |
| BER.2.1 | normal-SdT | unmapped | Person-Identität |  |  |  |
| BER.2.2 | normal-SdT | unmapped | Einschränkung |  |  |  |
| BER.2.3 | normal-SdT | unmapped | Stammdatenprüfung |  |  |  |
| BER.2.4 | normal-SdT | unmapped | Protokollierung von Stammdatenänderungen |  |  |  |
| BER.2.5 | normal-SdT | unmapped | Deaktivierung bei Weggang |  |  |  |
| BER.2.6 | normal-SdT | unmapped | Löschen nach Fristablauf |  |  |  |
| BER.3.1 | normal-SdT | unmapped | Zentrales Management |  |  |  |
| BER.3.2 | normal-SdT | unmapped | Autorisierung neuer Zugangskonten |  |  |  |
| BER.3.3 | normal-SdT | unmapped | Einschränkung des Managements |  |  |  |
| BER.3.4 | normal-SdT | unmapped | Protokollierung von Änderungen |  |  |  |
| BER.3.5 | normal-SdT | unmapped | Eindeutigkeit von Zugangskonten |  |  |  |
| BER.3.6 | normal-SdT | unmapped | Privilegierte Zugangskonten |  |  |  |
| BER.3.7 | normal-SdT | unmapped | Single-Sign-On |  |  |  |
| BER.3.8 | normal-SdT | unmapped | Hinweise bei Anmeldefehlern |  |  |  |
| BER.3.9 | normal-SdT | unmapped | Ereignisgesteuerte Deaktivierung |  |  |  |
| BER.3.10 | normal-SdT | unmapped | Anmeldeversuchsgrenze am System |  |  |  |
| BER.3.11 | normal-SdT | unmapped | Anmeldeversuchsgrenze an der Anwendung |  |  |  |
| BER.3.12 | normal-SdT | partial | Systemsperre bei Inaktivität | [`modules/ber/3-12-inactivity-lock.nix`](../modules/ber/3-12-inactivity-lock.nix) | [`tests/ber-3-12.nix`](../tests/ber-3-12.nix) | Graphical sessions lock after `timeout` minutes (default 15, the upper end of the 5-15 minutes in the guidance), and users cannot change that: GNOME via locked dconf keys (idle-delay, lock-enabled, lock-delay 0), Plasma 6 via an immutable [$i] group in /etc/xdg/kscreenlockerrc (Autolock, Timeout, LockOnResume). A display manager without GNOME or Plasma fails evaluation. Not covered: text consoles and SSH sessions, other desktops started from the same display manager. |
| BER.3.13 | normal-SdT | unmapped | Sperre der Anwendung bei Inaktivität |  |  |  |
| BER.3.14 | normal-SdT | unmapped | Kein Recycling von Zugängen |  |  |  |
| BER.3.15 | normal-SdT | unmapped | Zugang löschen nach Fristablauf |  |  |  |
| BER.3.16 | normal-SdT | unmapped | Zwischenspeicherung von Zugangsdaten |  |  |  |
| BER.3.17 | normal-SdT | unmapped | Dienstekonten |  |  |  |
| BER.3.18 | erhöht | unmapped | Notfallzugang |  |  |  |
| BER.3.19 | normal-SdT | unmapped | Notfallzugang Verzeichnisdienst |  |  |  |
| BER.3.20 | erhöht | unmapped | Alternative Authentifizierung am IT-System |  |  |  |
| BER.3.21 | erhöht | unmapped | Alternative Authentifizierung an der Anwendung |  |  |  |
| BER.4.1 | normal-SdT | unmapped | Prinzip der geringsten Berechtigungen |  |  |  |
| BER.4.2 | normal-SdT | unmapped | Autorisierung von Berechtigungen |  |  |  |
| BER.4.3 | normal-SdT | unmapped | Begründung von Berechtigungen |  |  |  |
| BER.4.4 | normal-SdT | unmapped | Überprüfung von Berechtigungen |  |  |  |
| BER.4.5 | normal-SdT | unmapped | Systemfunktionen ohne Authentifizierung |  |  |  |
| BER.4.6 | normal-SdT | unmapped | Anwendungsfunktionen ohne Authentifizierung |  |  |  |
| BER.4.7 | erhöht | unmapped | IT-System-Zugangskonto |  |  |  |
| BER.4.8 | normal-SdT | unmapped | Entzug von Berechtigungen |  |  |  |
| BER.5.1 | normal-SdT | unmapped | Ausgabe, Registrierung und Zuordnung |  |  |  |
| BER.5.2 | normal-SdT | unmapped | Zurücksetzung und Ersetzung von Authentifizierungsmitteln |  |  |  |
| BER.5.3 | normal-SdT | unmapped | Vorgehensweise zum Widerruf |  |  |  |
| BER.5.4 | normal-SdT | partial | Nur etablierte Kryptographie | [`modules/ber/5-4-established-cryptography.nix`](../modules/ber/5-4-established-cryptography.nix)<br>[`modules/konf/2-2-cryptographic-algorithms.nix`](../modules/konf/2-2-cryptographic-algorithms.nix) | [`tests/konf-ssh.nix`](../tests/konf-ssh.nix) | SSH only, through KONF.2.2: BSI TR-02102-4 is the recognized standard, and the key types of SSH host and user keys are limited to ECDSA. Enables KONF.2.2 and fails evaluation while KONF.2.2 is disabled, exempted or has restrictKeyTypes = false (Ed25519 and RSA are not in the TR). Not covered: password hashes, X.509 certificates, FIDO2/passkeys, API tokens. |
| BER.5.5 | normal-SdT | unmapped | Deaktivierung einfacher Biometrie auf IT-Systemen |  |  |  |
| BER.5.6 | normal-SdT | partial | Vorkonfigurierte Authentisierungsmittel von IT-Systemen | [`modules/ber/5-6-preconfigured-credentials.nix`](../modules/ber/5-6-preconfigured-credentials.nix)<br>[`modules/konf/2-3-default-credentials.nix`](../modules/konf/2-3-default-credentials.nix)<br>[`modules/konf/5-1-system-authentication.nix`](../modules/konf/5-1-system-authentication.nix) |  | NixOS has no vendor default accounts. Preconfigured credentials are passwords written into the configuration (KONF.2.3 rejects them) and accounts without a password (KONF.5.1 rejects them). Enables both and fails evaluation while one of them is disabled or exempted. Not covered: well-known password hashes, preinstalled keys or certificates. |
| BER.5.7 | normal-SdT | unmapped | Vorkonfigurierte Authentisierungsmittel von Anwendungen |  |  |  |
| BER.5.8 | normal-SdT | unmapped | Mehr-Faktor-Authentisierung am Perimeter |  |  |  |
| BER.5.9 | normal-SdT | unmapped | Mehr-Faktor-Authentisierung für weitreichende Berechtigungen |  |  |  |
| BER.5.10 | normal-SdT | unmapped | Zugriffsbeschränkung pro IT-System |  |  |  |
| BER.5.11 | normal-SdT | unmapped | Zugriffsbeschränkung pro Anwendung |  |  |  |
| BER.6.1 | normal-SdT | unmapped | Passwortmanager |  |  |  |
| BER.6.2 | normal-SdT | unmapped | Blockieren von Passwort Recycling |  |  |  |
| BER.6.3 | normal-SdT | unmapped | Trivialpasswörter |  |  |  |
| BER.6.4 | normal-SdT | unmapped | Kriterien für die Qualität von Passwörtern |  |  |  |
| BER.6.5 | normal-SdT | unmapped | Anlassbezogene Passwortwechsel |  |  |  |
| BER.6.6 | normal-SdT | unmapped | Monitoring von Zugangsdaten |  |  |  |
| BER.7.1 | normal-SdT | unmapped | Etablierte Algorithmen bei der Schlüsselerzeugung |  |  |  |
| BER.7.2 | normal-SdT | unmapped | Schlüssellänge |  |  |  |
| BER.7.3 | normal-SdT | unmapped | Verzeichnis öffentlicher Schlüssel |  |  |  |
| BER.7.4 | normal-SdT | unmapped | Erzeugung auf sicheren IT-Systemen |  |  |  |
| BER.7.5 | normal-SdT | unmapped | Kriterien für die Qualität von Zufallszahlen |  |  |  |
| BER.7.6 | normal-SdT | manual | Etablierte Algorithmen beim Transport |  |  | Moving private or secret keys between systems (e.g. as PKCS#12 files) is an operational procedure the NixOS configuration does not see. Keys NixOS generates itself, such as SSH host keys, stay on the host. |
| BER.7.7 | erhöht | unmapped | Kein Transport privater Schlüssel |  |  |  |
| BER.7.8 | normal-SdT | partial | Etablierte Algorithmen bei der Schlüsselnutzung | [`modules/ber/7-8-key-usage-algorithms.nix`](../modules/ber/7-8-key-usage-algorithms.nix)<br>[`modules/konf/2-2-cryptographic-algorithms.nix`](../modules/konf/2-2-cryptographic-algorithms.nix) | [`tests/konf-ssh.nix`](../tests/konf-ssh.nix) | SSH only, through KONF.2.2: key exchange, ciphers, MACs and signature algorithms of sshd and the ssh client follow BSI TR-02102-4. Enables KONF.2.2 and fails evaluation while it is disabled or exempted. With KONF.2.2 restrictKeyTypes = false, Ed25519 and RSA keys still sign (BER.5.4 rejects that). Not covered: TLS, disk encryption, GnuPG. |
| BER.7.9 | normal-SdT | unmapped | Zweckbindung |  |  |  |
| BER.7.10 | normal-SdT | unmapped | Abgelaufene Schlüssel |  |  |  |
| BER.7.11 | normal-SdT | unmapped | Integrität |  |  |  |
| BER.7.12 | normal-SdT | unmapped | Authentizität |  |  |  |
| BER.7.13 | normal-SdT | unmapped | Gültigkeit |  |  |  |
| BER.7.14 | normal-SdT | unmapped | Schlüssel vor Ablauf prüfen |  |  |  |
| BER.7.15 | normal-SdT | unmapped | Vorgehensweise nach Nutzung |  |  |  |
| BER.7.16 | normal-SdT | unmapped | Vorgaben für die Schlüsselbeglaubigung |  |  |  |

## DET: Detektion

| ID | Level | Status | Title | Modules | Tests | Notes |
|---|---|---|---|---|---|---|
| DET.1.1 | normal-SdT | unmapped | Verfahren und Regelungen |  |  |  |
| DET.1.2 | normal-SdT | unmapped | Regelmäßige Überprüfung |  |  |  |
| DET.2.1 | normal-SdT | unmapped | Meldeverfahren |  |  |  |
| DET.2.2 | erhöht | unmapped | Security Operations Center |  |  |  |
| DET.2.3 | erhöht | unmapped | Ständiger Bereitschaftsdienst |  |  |  |
| DET.3.1 | normal-SdT | unmapped | Protokollierung in Anwendungen |  |  |  |
| DET.3.2 | normal-SdT | unmapped | Protokollierung in IT-Systemen |  |  |  |
| DET.3.3 | erhöht | unmapped | Datenverarbeitungen |  |  |  |
| DET.3.4 | erhöht | unmapped | Integration von Cloud-Diensten |  |  |  |
| DET.3.5 | erhöht | unmapped | Filterung nicht benötigter Inhalte |  |  |  |
| DET.3.6 | normal-SdT | unmapped | Gesonderte Aufbewahrung |  |  |  |
| DET.3.7 | normal-SdT | unmapped | Revisionssicherheit |  |  |  |
| DET.3.8 | erhöht | unmapped | Unbestreitbarkeit |  |  |  |
| DET.3.9 | normal-SdT | unmapped | Speicherkapazität |  |  |  |
| DET.4.1 | normal-SdT | unmapped | Überwachung der Protokollierung |  |  |  |
| DET.4.2 | normal-SdT | unmapped | Automatische Angriffserkennung |  |  |  |
| DET.4.3 | normal-SdT | unmapped | Überwachung der Angriffserkennung |  |  |  |
| DET.4.4 | normal-SdT | unmapped | Änderungen an Sicherheitsrichtlinien |  |  |  |
| DET.4.5 | normal-SdT | unmapped | Integrität von Daten |  |  |  |
| DET.4.6 | erhöht | unmapped | Unerwünschte Datenabflüsse |  |  |  |
| DET.4.7 | erhöht | unmapped | Anomale Nutzung der Anwendung |  |  |  |
| DET.4.8 | erhöht | unmapped | Auslaufen von Domains |  |  |  |
| DET.4.9 | erhöht | unmapped | Ausstellung neuer HTTPS-Zertifikate |  |  |  |
| DET.4.10 | erhöht | unmapped | Manipulations-Checkup |  |  |  |
| DET.4.11 | erhöht | unmapped | Host-basierte Köder |  |  |  |
| DET.4.12 | normal-SdT | unmapped | Anomalien in Netzen und am Perimeter |  |  |  |
| DET.4.13 | normal-SdT | unmapped | Monitoring der Netzverfügbarkeit |  |  |  |
| DET.4.14 | normal-SdT | unmapped | Verfügbarkeit des Hostsystems |  |  |  |
| DET.4.15 | normal-SdT | unmapped | Verfügbarkeit der Anwendung |  |  |  |
| DET.4.16 | normal-SdT | unmapped | Ressourcenauslastung von Hostsystemen |  |  |  |
| DET.4.17 | erhöht | unmapped | Ressourcenauslastung der Server-Dienste |  |  |  |
| DET.4.18 | erhöht | unmapped | Anwendungsbasiertes Kapazitätsmanagement |  |  |  |
| DET.4.19 | erhöht | unmapped | Öffentliche Blocklisten |  |  |  |
| DET.4.20 | erhöht | unmapped | Unautorisierte Sendeanlagen |  |  |  |
| DET.5.1 | normal-SdT | unmapped | Zeitnahes Schwachstellenmanagement |  |  |  |
| DET.5.2 | normal-SdT | unmapped | Schwachstellenregister |  |  |  |
| DET.5.3 | normal-SdT | unmapped | Schwachstellenscans |  |  |  |
| DET.5.4 | erhöht | unmapped | Regelmäßige Penetrationstests |  |  |  |
| DET.5.5 | erhöht | unmapped | Red Teaming |  |  |  |
| DET.5.6 | erhöht | unmapped | Threat Hunting |  |  |  |
| DET.5.7 | erhöht | unmapped | Analyse verdeckter Kanäle |  |  |  |
| DET.5.8 | normal-SdT | unmapped | Bedrohungsanalyse |  |  |  |
| DET.5.9 | normal-SdT | unmapped | Koordinierte Offenlegung von Sicherheitslücken |  |  |  |
| DET.5.10 | normal-SdT | unmapped | Zeitnahes Patchmanagement |  |  |  |
| DET.5.11 | normal-SdT | partial | Automatisierte Überwachung von Systemupdates | [`modules/det/5-11-update-status-monitoring.nix`](../modules/det/5-11-update-status-monitoring.nix)<br>[`modules/konf/8-1-update-monitoring.nix`](../modules/konf/8-1-update-monitoring.nix) | [`tests/konf-8-1.nix`](../tests/konf-8-1.nix) | KONF.8.1 is the automated mechanism: system.autoUpgrade checks the configured flake for a new revision (method autoUpgrade), or a timer warns once nixpkgs is older than maxAge days (method notify). Enables KONF.8.1 and fails evaluation while it is disabled or exempted; hosts whose updates are pushed centrally exempt both and name the monitoring of that process. Not covered: fleet-wide patch metrics (mean time to patch, share of patched systems). |
| DET.5.12 | erhöht | unmapped | Automatisierte Überwachung von Anwendungsupdates |  |  |  |
| DET.6.1 | normal-SdT | unmapped | Beurteilung von Ereignissen |  |  |  |
| DET.6.2 | normal-SdT | unmapped | Beurteilung von Eingängen |  |  |  |

## KONF: Konfiguration

| ID | Level | Status | Title | Modules | Tests | Notes |
|---|---|---|---|---|---|---|
| KONF.1.1 | normal-SdT | manual | Verfahren und Regelungen |  |  | Process/policy for configuration management. The flake repo with review and CI is the technical foundation, but the policy itself is organizational. |
| KONF.1.2 | normal-SdT | manual | Regelmäßige Überprüfung |  |  | Periodic review of the policies; organizational. |
| KONF.1.3 | normal-SdT | manual | Management von Werkzeugen |  |  | Documentation of config tools and their origin; flake.lock pins provenance, the documentation is organizational. |
| KONF.1.4 | normal-SdT | manual | Einschränkung des Zugriffs auf Dokumentation |  |  | Access restriction on configuration documentation (git repo permissions); outside the NixOS config. |
| KONF.1.5 | normal-SdT | manual | Verschlüsselung von Konfigurationsgeheimnissen |  |  | Secrets in config should be encrypted (sops-nix/agenix). Cannot be detected generically; KONF.2.3 already rejects plaintext user passwords. |
| KONF.2.1 | normal-SdT | manual | Grundkonfiguration für Systeme |  |  | The NixOS configuration is the documented baseline; documenting it is up to the user. |
| KONF.2.2 | normal-SdT | partial | Kryptographische Verfahren in IT-Systemen | [`modules/konf/2-2-cryptographic-algorithms.nix`](../modules/konf/2-2-cryptographic-algorithms.nix) | [`tests/konf-ssh.nix`](../tests/konf-ssh.nix) | SSH only. The guidance defers to established algorithms; we use BSI TR-02102-4 (2026-01) tables 2-5 as that standard. sshd and the ssh client are limited to the listed key exchange, cipher, MAC and signature algorithms (OpenSSH names), host keys are ECDSA only, rekey after 1 GB/1 h. Consequences: Ed25519, Curve25519 and RSA are not in the TR and are rejected. restrictKeyTypes = false (with a warning) lifts the host key and public key type rules on both sides and keeps KEX, ciphers, MACs and rekeying, for hosts that must reach servers with Ed25519 host keys or keep existing Ed25519/RSA user keys. diffie-hellman-group15-sha512 has no OpenSSH equivalent. Encrypt-then-MAC HMAC variants and sk-ecdsa-sha2-nistp256 are accepted as the same primitives (our interpretation). Not covered: TLS and other protocols, disk encryption algorithms, DH group size in /etc/ssh/moduli. |
| KONF.2.3 | normal-SdT | partial | Default-Zugangsdaten in IT-Systemen | [`modules/konf/2-3-default-credentials.nix`](../modules/konf/2-3-default-credentials.nix) |  | Plaintext passwords in the config are rejected. Well-known default hashes cannot be detected. |
| KONF.2.4 | normal-SdT | partial | Deaktivierung nicht benötigter Systemfunktionen | [`modules/konf/2-4-disable-unneeded-functions.nix`](../modules/konf/2-4-disable-unneeded-functions.nix) | [`tests/konf-2-4.nix`](../tests/konf-2-4.nix) | Disables Bluetooth, FireWire, rarely used network protocols/filesystems (kernel modules), avahi, printing and the default package set. List is a starting point, not exhaustive. Deviations via keepKernelModules and keepServices. Not covered: weak crypto algorithms (KONF.2.2), unneeded users, firmware features. |
| KONF.2.5 | normal-SdT | partial | Überprüfung der Systemkonfiguration | [`modules/konf/2-5-configuration-review.nix`](../modules/konf/2-5-configuration-review.nix) | [`tests/konf-2-5.nix`](../tests/konf-2-5.nix) | The flake in git is the reference state and the system closure is immutable. Asserted: system.configurationRevision is set (nixos-version --configuration-revision) and not a dirty tree unless allowDirty. Not covered: mutable state outside the closure (/var, unmanaged /etc files, imperative changes) is not compared against the reference. |
| KONF.2.6 | normal-SdT | manual | Mobile Device Management |  |  | Applies to laptops, which the catalog counts as mobile devices (KONF.3.4 guidance), since the desktop profile covers them. MDM products do not manage NixOS; the equivalent central management is the flake repository with pull (system.autoUpgrade, KONF.8.2) or push deployment (colmena, deploy-rs). Choosing and operating it is organizational. |
| KONF.2.7 | erhöht | manual | Souveräne Werkzeuge |  |  | Level erhöht, optional (KANN). Sovereign tooling is a procurement decision. |
| KONF.2.8 | erhöht | manual | Alternative Administrationszugänge |  |  | Level erhöht, optional. Alternative admin access (e.g. serial/out-of-band) is deployment specific. |
| KONF.2.9 | erhöht | planned | Abgesicherter und authentisierter Bootprozess |  |  | Level erhöht. Assert Secure Boot is active (e.g. lanzaboote) when the option is available; exempt for VMs. |
| KONF.3.1 | normal-SdT | partial | Kryptographischer Hardwarespeicher | [`modules/konf/3-1-cryptographic-hardware-storage.nix`](../modules/konf/3-1-cryptographic-hardware-storage.nix) | [`tests/konf-3-1.nix`](../tests/konf-3-1.nix) | A TPM 2.0 is the cryptographic hardware storage. The TPM2 stack (security.tpm2: udev rules, tss group owning /dev/tpmrm0) is enabled and asserted, so systemd-cryptenroll, systemd-creds and services can use it; the VM test uses an emulated TPM. Hardware or VMs without TPM set the requirement exempt. Not covered: whether a TPM is present and whether keys are actually stored in it (cannot be seen at evaluation time). |
| KONF.3.2 | normal-SdT | partial | Speicherverschlüsselung | [`modules/konf/3-2-storage-encryption.nix`](../modules/konf/3-2-storage-encryption.nix) |  | At least one boot.initrd.luks.devices entry must exist (fileSystems.<n>.encrypted and disko LUKS layouts create one). Encryption invisible to the NixOS configuration (ZFS native, bcachefs, self-encrypting drives) is declared in otherEncryption. Unencrypted cloud volumes need an exemption. Not covered: that every persistent filesystem is on an encrypted device, and the LUKS cipher (TR-02102-1). Booting from LUKS is not VM-tested. |
| KONF.3.3 | normal-SdT | manual | SIM-PIN |  |  | Applies to every system with a cellular modem or eSIM, e.g. laptops with WWAN; the guidance includes stationary systems. The PIN is stored on the SIM card and set with the provider's tools or mmcli; the NixOS configuration cannot check it. |
| KONF.3.4 | erhöht | manual | Physischer Diebstahlschutz |  |  | Level erhöht, optional (KANN). Cable locks and similar for laptops and workstations; a physical measure outside the configuration. |
| KONF.3.5 | erhöht | manual | Standortbestimmung |  |  | Level erhöht, optional (KANN). Locating a device remotely needs an agent that reports to a central service; geoclue only gives the location to local applications. Deployment specific. |
| KONF.3.6 | erhöht | manual | Fernlöschung oder -sperre |  |  | Level erhöht, optional (KANN). Applies to laptops; the guidance exempts stationary devices. NixOS has no remote wipe or lock agent; such a function is a product or deployment decision. With KONF.3.2, the data of a lost laptop is encrypted at rest. |
| KONF.3.7 | normal-SdT | planned | Einschränkung angeschlossener Peripherie |  |  | Restrict attached peripherals: services.usbguard and/or blacklist usb-storage. Needs an allowlist option per deployment. |
| KONF.3.8 | normal-SdT | partial | Einschränkung von Wechselmedien | [`modules/konf/3-8-removable-media.nix`](../modules/konf/3-8-removable-media.nix) | [`tests/konf-mounts-privileges.nix`](../tests/konf-mounts-privileges.nix)<br>[`tests/konf-3-8.nix`](../tests/konf-3-8.nix) | automount = "off" (default): disables automounters (udisks2, devmon, gvfs, autofs). automount = "noexec" (desktop profile): udisks2/gvfs may mount removable media, but only noexec,nosuid,nodev, and users cannot request exec, suid or dev; devmon and autofs stay off. Not covered: manual mounts by root are not forced to noexec. |
| KONF.4.1 | normal-SdT | manual | Anbindung an Verzeichnisdienst |  |  | Directory service attachment depends on the organization (SSSD/LDAP); not generically enforceable. |
| KONF.4.2 | normal-SdT | planned | DNS-Anbindung |  |  | Resolvers must be authorized. Plan: option listing allowed resolvers, assert networking.nameservers/resolved DNS is a subset. |
| KONF.4.3 | normal-SdT | partial | Authentifizierung von Fernwartungsfunktionen | [`modules/konf/4-3-remote-maintenance-authentication.nix`](../modules/konf/4-3-remote-maintenance-authentication.nix) | [`tests/konf-ssh.nix`](../tests/konf-ssh.nix) | SSH only. Public key authentication only; password, keyboard-interactive, empty-password and host-based authentication are off. Other remote maintenance protocols (RDP, SNMP, vendor tools) are not covered. |
| KONF.4.4 | normal-SdT | partial | Einschränkung von Fernwartungsfunktionen | [`modules/konf/4-4-remote-maintenance-restriction.nix`](../modules/konf/4-4-remote-maintenance-restriction.nix) | [`tests/konf-ssh.nix`](../tests/konf-ssh.nix) | SSH only. No root login, login restricted to allowGroups (default wheel), TCP/agent/X11 forwarding, gateway ports and tunnels off unless allowForwarding is set. Deploy tools need a normal admin user with sudo instead of root. Lockout guard: evaluation fails if no user in allowGroups has an authorized key (ECDSA when KONF.2.2 is on). |
| KONF.4.5 | normal-SdT | partial | Zeitquellen | [`modules/konf/4-5-time-sources.nix`](../modules/konf/4-5-time-sources.nix) | [`tests/konf-4-5.nix`](../tests/konf-4-5.nix) | Authorized time sources are listed in allowedTimeServers (no default). networking.timeServers and timesyncd NTP=/FallbackNTP= are set to it; timesyncd, chrony and ntpd are asserted to use only listed servers. Not covered: NTP servers from DHCP (networkd UseNTP, dhcpcd), ntpd-rs custom sources, authenticated NTP (NTS). |
| KONF.4.6 | normal-SdT | unmapped | Automatischer Rückfallmodus |  |  |  |
| KONF.5.1 | normal-SdT | partial | Authentifizierung am System | [`modules/konf/5-1-system-authentication.nix`](../modules/konf/5-1-system-authentication.nix) |  | Every login must authenticate: users.allowNoPasswordLogin false, no console autologin, no user with an empty hashed password, no PAM service accepting empty passwords. The login PAM service is forced to false because NixOS enables it by default, and so is the Plasma 6 screen locker (PAM service kde) while Plasma is enabled. Covered by the eval assertion test and the profile check only: NixOS VM tests cannot enable it, since the test driver uses an empty root password. The screen lock is BER.3.12; MFA (BER.5.9) is not covered. |
| KONF.5.2 | normal-SdT | planned | Keine Mehrfachanmeldung |  |  | Relevant for the desktop profile: one person logged in under several accounts at once is what fast user switching allows. Plan: disable user switching in GNOME (locked dconf key org/gnome/desktop/lockdown/disable-user-switching) and Plasma (kdeglobals [KDE Action Restrictions] action/switch_user=false), like BER.3.12 does for the screen lock. On servers, administrators change accounts with sudo/run0 (KONF.6.4), which this requirement does not target. |
| KONF.6.1 | normal-SdT | planned | Minimal erforderliche Berechtigungen für Anwendungen |  |  | Minimal privileges for applications: systemd sandboxing defaults for services we manage, plus AppArmor. Large; split per service later. |
| KONF.6.2 | normal-SdT | deferred | Gemeinsam genutzte Verzeichnisse |  |  | File server role only; handle in a role-specific module (Samba/NFS). |
| KONF.6.3 | erhöht | manual | Kiosk-Modus |  |  | Level erhöht, optional (KANN). Applies to laptops, which the catalog counts as mobile devices. Resetting a device to a defined state after each use is possible on NixOS with a tmpfs root or home (e.g. impermanence) for a guest account; whether a device is used that way is a deployment decision. |
| KONF.6.4 | normal-SdT | partial | Privilegierte Systemfunktionen | [`modules/konf/6-4-privileged-functions.nix`](../modules/konf/6-4-privileged-functions.nix) | [`tests/konf-mounts-privileges.nix`](../tests/konf-mounts-privileges.nix) | sudo executable only for group wheel, sudo asks wheel members for a password (opt-out allowPasswordlessSudo), su requires wheel. privilegeEscalation = run0 replaces sudo with systemd run0 (polkit, no setuid sudo). Not covered: role-based administration (KANN), inventory of setuid wrappers. |
| KONF.6.5 | erhöht | manual | Dynamische Zugriffskontrolle im System |  |  | Level erhöht, optional (KANN). Dynamic access control means context-dependent access decisions (device state, location, time, data classification) under a fixed policy. That is an identity/application-level mechanism; AppArmor or SELinux are static mandatory access control and do not implement it, so there is no generic NixOS setting for it. |
| KONF.6.6 | normal-SdT | deferred | Getrennte Datenhaltung |  |  | Application level. |
| KONF.6.7 | normal-SdT | deferred | Privilegierte Funktionen der Anwendung |  |  | Application level. |
| KONF.6.8 | normal-SdT | deferred | Berechtigungen des Webserver-Prozesses |  |  | Web server role. |
| KONF.6.9 | normal-SdT | deferred | Zugriff auf Code |  |  | Web server role. |
| KONF.6.10 | normal-SdT | deferred | Auflistung von Verzeichnisinhalten |  |  | Web server role. |
| KONF.6.11 | normal-SdT | deferred | Einschränkung von Uploads |  |  | Web server role. |
| KONF.6.12 | normal-SdT | not-applicable | Konferenzmoderation |  |  | Video conferencing application. |
| KONF.6.13 | erhöht | deferred | Dynamische Zugriffskontrolle in der Anwendung |  |  | Application level, optional. |
| KONF.6.14 | normal-SdT | planned | Browser Sandboxing |  |  | Relevant for the desktop profile. Firefox and Chromium sandbox their processes by default on Linux (seccomp-bpf, namespaces). Plan: keep that from being switched off: lock the Firefox sandbox preferences through programs.firefox policies, and assert that unprivileged user namespaces, which the Chromium sandbox needs, stay available. |
| KONF.6.15 | erhöht | manual | Virtualisierte Browser-Umgebung |  |  | Level erhöht, optional (KANN). A virtualized browser environment (e.g. ReCoBS) runs on separate infrastructure; the client only gets a viewer. |
| KONF.6.16 | erhöht | deferred | Datenaustausch in der Virtualisierung |  |  | Virtualization hosts only; handle with a virtualization role. |
| KONF.7.1 | normal-SdT | planned | Echtzeitscanner |  |  | Malware scanning on file access: ClamAV (services.clamav, on-access). Needs an agreed scope of paths. |
| KONF.7.2 | normal-SdT | planned | Regelmäßige Scans |  |  | Regular scans: services.clamav.scanner with interval. |
| KONF.7.3 | erhöht | planned | Host-basierte Angriffserkennung |  |  | Level erhöht. Host-based detection (auditd rules, AIDE); verify which options nixpkgs provides. |
| KONF.7.4 | erhöht | manual | Angriffserkennung anhand von Netzverkehr |  |  | Level erhöht. Network IDS is usually a separate system. |
| KONF.7.5 | normal-SdT | planned | Alarmierung |  |  | Alerting on malware findings. Assert a notification path (mail/webhook) is configured once 7.1/7.2 exist. |
| KONF.7.6 | normal-SdT | planned | Automatische Updates |  |  | Automatic signature updates: services.clamav.updater. |
| KONF.7.7 | erhöht | manual | Regelmäßiger Funktionstest |  |  | Level erhöht. Periodic test of the scanner (EICAR); operational procedure. |
| KONF.7.8 | erhöht | manual | Dual-Engine-Strategie |  |  | Level erhöht. Multiple scan engines; product decision. |
| KONF.7.9 | normal-SdT | partial | Einschränkung der Installation | [`modules/konf/7-9-installation-restriction.nix`](../modules/konf/7-9-installation-restriction.nix) | [`tests/konf-7-9.nix`](../tests/konf-7-9.nix) | Software is installed through the Nix daemon: nix.settings.allowed-users is limited to allowedUsers (default root and @wheel), and neither allowed-users nor trusted-users may contain "*". The system closure is read-only. Not covered: users downloading and running binaries in writable locations such as /home (see KONF.7.10). |
| KONF.7.10 | normal-SdT | partial | Einschränkung der Ausführung | [`modules/konf/7-10-execution-restriction.nix`](../modules/konf/7-10-execution-restriction.nix) | [`tests/konf-mounts-privileges.nix`](../tests/konf-mounts-privileges.nix) | noexec,nosuid,nodev on /tmp (tmpfs), /var/tmp (bind mount) and /dev/shm. Opt-out via keepExec; Nix builds in /tmp need it. Not covered: application allowlisting (AppArmor/SELinux, code signing), data mounts such as /home or /srv (site specific). |
| KONF.7.11 | erhöht | manual | Einschränkung von Softwarebibliotheken |  |  | Level erhöht. Library execution control; no standard NixOS mechanism. |
| KONF.7.12 | erhöht | manual | Einschränkung von Skripten |  |  | Level erhöht. Script execution control; no standard NixOS mechanism. |
| KONF.7.13 | erhöht | deferred | Einschränkung von Systemaufrufen |  |  | Level erhöht. Per-service systemd SystemCallFilter; part of per-service hardening (see 6.1). |
| KONF.7.14 | normal-SdT | planned | Code-Signierung im Betriebssystemkern |  |  | Module signature enforcement. NixOS kernels do not sign modules by default; investigate security.lockKernelModules and a signed-kernel option first. |
| KONF.7.15 | normal-SdT | partial | Lokale Firewall | [`modules/konf/7-15-local-firewall.nix`](../modules/konf/7-15-local-firewall.nix) | [`tests/konf-7-15.nix`](../tests/konf-7-15.nix) | Host firewall is enabled and asserted. Outbound allowlisting is application-specific and not enforced. |
| KONF.7.16 | normal-SdT | implemented | Anti-Exploit | [`modules/konf/7-16-anti-exploit.nix`](../modules/konf/7-16-anti-exploit.nix) | [`tests/konf-7-16.nix`](../tests/konf-7-16.nix) | Interpretation: kernel exploit mitigations. Sysctl limits (kptr_restrict, dmesg_restrict, unprivileged BPF, BPF JIT hardening, ASLR, ptrace_scope, perf_event_paranoid), hardened boot parameters (slab_nomerge, init_on_alloc/free, page_alloc.shuffle, randomize_kstack_offset, vsyscall=none), page table isolation, kexec disabled. Contradicting user settings are reported via assertions. |
| KONF.8.1 | normal-SdT | partial | Automatische Überprüfung | [`modules/konf/8-1-update-monitoring.nix`](../modules/konf/8-1-update-monitoring.nix) | [`tests/konf-8-1.nix`](../tests/konf-8-1.nix) | method = "autoUpgrade" (default): system.autoUpgrade must be enabled; centrally pushed deployments (CI, colmena, deploy-rs) set the requirement exempt. autoUpgrade only finds updates that reach the flake lock file; bumping inputs is up to the user. method = "notify" (desktop profile): a systemd user timer warns in the journal and with a desktop notification once the nixpkgs revision of the running system is older than maxAge days (default 14); the guidance names notifying administrators and users as an alternative to automatic rollout. Not covered: comparison against upstream, inputs other than nixpkgs, notification by mail or ticket. |
| KONF.8.2 | normal-SdT | partial | Automatische Updates der Anwendung | [`modules/konf/8-2-automatic-updates.nix`](../modules/konf/8-2-automatic-updates.nix) |  | Applications are part of the NixOS closure, so system.autoUpgrade must be enabled and activate updates (operation switch, or boot with allowReboot). Not covered: software updated outside Nix (containers, language package managers), and updates only arrive once the lock file is bumped. |
| KONF.9.1 | normal-SdT | planned | Speicherplatzbegrenzung |  |  | Guidance: limit storage for non-system services via quotas/separate filesystems. Plan: assert separate /var and /home mounts or quotas. |
| KONF.9.2 | erhöht | manual | Begrenzung der Hostleistung |  |  | Level erhöht. Host CPU limits for guests; part of virtualization role. |
| KONF.9.3 | erhöht | manual | Alternative Komponenten für kritische Funktionen |  |  | Level erhöht. Redundant components for critical functions; architecture decision. |
| KONF.10.1 | normal-SdT | deferred | Grundkonfiguration für Anwendungen |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.10.2 | normal-SdT | deferred | Kryptographische Verfahren in Anwendungen |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.10.3 | normal-SdT | deferred | Default-Zugangsdaten in Anwendungen |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.10.4 | normal-SdT | deferred | Deaktivierung nicht benötigter Anwendungsfunktionen |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.10.5 | normal-SdT | deferred | Überprüfung der Konfiguration |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.11.1 | normal-SdT | deferred | Authentifizierung vor dem Zugriff |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.11.2 | normal-SdT | deferred | Warteraum |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.11.3 | normal-SdT | deferred | Veröffentlichung von Domain-Infomationen |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.11.4 | normal-SdT | deferred | Erraten von Zugriffslinks |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.11.5 | normal-SdT | deferred | Einschränkung unauthentifizierter Anschlüsse |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.11.6 | erhöht | deferred | Übersicht angemeldeter Verbindungen |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.11.7 | normal-SdT | deferred | Einschränkung von Schnittstellen |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.11.8 | erhöht | deferred | Verschlüsselung schützenswerter Daten (at-rest) |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.12.1 | normal-SdT | deferred | Eingabevalidierung |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.12.2 | normal-SdT | deferred | Verschlüsselungsstatus der aktuellen Verbindung |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.12.3 | normal-SdT | deferred | Cookies |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.12.4 | normal-SdT | deferred | Speicherung von Zugangsdaten |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.12.5 | normal-SdT | deferred | Auto-Vervollständigung von Daten |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.12.6 | erhöht | deferred | Browser-Historie |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.12.7 | normal-SdT | deferred | Erweiterte Attribute |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.12.8 | normal-SdT | deferred | Teilnahme per Default ohne Bild und Ton |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.12.9 | normal-SdT | deferred | Keine heimliche Aufzeichnung |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.12.10 | normal-SdT | deferred | Cookie-Attribute |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.12.11 | erhöht | deferred | Anonyme oder Pseudonyme Kommunikation |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.12.12 | normal-SdT | deferred | Verbindungsprotokoll |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.12.13 | normal-SdT | deferred | Sendebericht |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.12.14 | normal-SdT | deferred | DNS-Falschinformationen |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.13.1 | normal-SdT | deferred | Filtern schädlicher Nachrichten |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.13.2 | normal-SdT | deferred | Authentizität von Nachrichten |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.13.3 | normal-SdT | deferred | Kryptographische Signatur des Mailservers |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.13.4 | erhöht | deferred | Kryptographische Signatur durch Nutzende |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.13.5 | normal-SdT | deferred | Publikation der Sendeberechtigung |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.13.6 | normal-SdT | deferred | Publikation der Serversignatur |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.13.7 | erhöht | deferred | TLS-Reports |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.13.8 | erhöht | deferred | DMARC-Reports |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.13.9 | normal-SdT | deferred | Publikation der DMARC-Richtlinie |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.13.10 | normal-SdT | deferred | Authentifizierung der Server-Zertifikate über DNS |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.13.11 | normal-SdT | deferred | MTA-STS |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.14.1 | normal-SdT | deferred | Verschlüsselung beim Transport |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.14.2 | normal-SdT | deferred | Source Port Randomisierung |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.14.3 | normal-SdT | deferred | Iterative Beantwortung |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.14.4 | erhöht | deferred | Caching |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.14.5 | normal-SdT | deferred | Zeitüberschreitung von Netzverbindungen |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.15.1 | erhöht | deferred | Begrenzung des Speicherplatzes |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.15.2 | erhöht | deferred | Begrenzung der Rechenleistung |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.15.3 | erhöht | deferred | Schutz gegen Denial of Service |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |
| KONF.15.4 | erhöht | deferred | Überbuchung von virtualisierten Ressourcen |  |  | Application- or service-specific (KONF.10 to KONF.15); to be handled in per-service/role modules. |

## Groups without a table

These groups have no implemented, partial or planned control, so their controls are not listed individually (see the summary for counts): GC, STM, UMS, VRB, PERF, RRM, RBT, ASST, PERS, BES, DLS, TEST, GEB, SENS, ARCH, NOT, REA, DEV.
The full list is in the [catalog](https://github.com/BSI-Bund/Stand-der-Technik-Bibliothek).

