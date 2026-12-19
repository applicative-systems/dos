{
  description = "NixOS modules implementing BSI Grundschutz++ requirements";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    # BSI Grundschutz++ catalog (OSCAL JSON, CC BY-SA 4.0); only checks and
    # documentation read it (nix/packages.nix).
    bsi-sdt = {
      url = "github:BSI-Bund/Stand-der-Technik-Bibliothek";
      flake = false;
    };
    zensical-flake = {
      url = "github:applicative-systems/zensical-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
    };
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } (
      { self, lib, ... }:
      {
        imports = [ inputs.zensical-flake.flakeModules.default ];

        systems = [
          "x86_64-linux"
          "aarch64-linux"
          "aarch64-darwin"
        ];

        flake = {
          # One module per requirement, plus `default` importing all.
          nixosModules = import ./nix/requirement-modules.nix { inherit lib; } // {
            default = ./modules;
          };

          # Non-standard output: bundles enable sets of requirements.
          nixosProfiles = {
            konf-normal-sdt = ./profiles/konf-normal-sdt.nix;
            konf-normal-sdt-desktop = ./profiles/konf-normal-sdt-desktop.nix;
          };
        };

        perSystem =
          {
            self',
            pkgs,
            system,
            ...
          }:
          {
            # docs, modules-markdown, status (documentation: see below)
            packages = import ./nix/packages.nix { inherit self lib pkgs; };

            # VM tests (tests/), assertion and evaluation checks, repository
            # checks (checks/); NixOS tests and evaluations need Linux.
            checks = lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux (
              import ./checks {
                inherit
                  self
                  lib
                  pkgs
                  system
                  ;
              }
              # built with --strict: broken links fail
              // {
                inherit (self'.packages) documentation;
              }
            );

            # Website: `nix build .#documentation`; see nix/documentation.nix.
            documentation = import ./nix/documentation.nix { inherit self' pkgs; };

            devShells.default = pkgs.mkShell {
              packages = [
                pkgs.jq
                pkgs.reuse
                self'.formatter
              ];
            };

            formatter = import ./nix/treefmt.nix { inherit lib pkgs; };
          };
      }
    );
}
