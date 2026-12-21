# Declares a requirement that the modules of other requirements already cover,
# e.g. DET.5.11 (monitoring of the patch status) by KONF.8.1:
#
#   mkCoveredRequirement { id = "DET.5.11"; by = [ "KONF.8.1" ]; }
#
# Enabling it enables the covering requirements (lib.mkDefault). Evaluation
# fails while one of them is disabled or exempted, so a deviation has to be
# stated for this requirement as well (its own `exempt`).
# `extraAssertions` (a function of the module args) adds conditions on the
# covering requirements' options, e.g. that KONF.2.2 restricts key types.
{
  id,
  by,
  extraAssertions ? _: [ ],
}:
import ./mkRequirement.nix {
  inherit id;
  apply =
    args@{ config, lib, ... }:
    {
      grundschutz.requirements = lib.genAttrs by (_: {
        enable = lib.mkDefault true;
      });
      assertions =
        map (
          other:
          let
            r = config.grundschutz.requirements.${other};
          in
          {
            assertion = r.enable && r.exempt == null;
            message = "${id}: is covered by ${other}, which is ${
              if r.enable then "exempted" else "disabled"
            }. Enable ${other}, or set grundschutz.requirements.\"${id}\".exempt as well.";
          }
        ) by
        ++ extraAssertions args;
    };
}
