{
  flakoboros,
  gazebros2nix,
  ...
}:
{
  lib,
  self,
  ...
}:
{
  imports = [ gazebros2nix.flakeModule ];

  config = {
    flake.overlays.gepetto-pkgs = import ./overlay.nix {
      inherit lib;
      inherit (flakoboros.lib) tmpOverride;
    };
    flakoboros.overlays = [ self.overlays.gepetto-pkgs ];
  };
}
