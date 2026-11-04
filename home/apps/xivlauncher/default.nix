{
  inputs,
  lib,
  pkgs,
  ...
}:
let
  shaders = import ./shaders.nix { inherit lib pkgs; };
  presetsFrom = import ./presets.nix { inherit lib; };
in
{

  imports = [ inputs.xiv-flake.homeManagerModules.default ];
  programs.xivlauncher = {
    enable = true;
    game = {
      reshade = {
        enable = true;
        shaders = [
          shaders.gposingway
          shaders.ipsushade
        ]
        ++ shaders.base;

        presets =
          presetsFrom {
            inherit (shaders.gposingway) src;
            collection = "GPosingway";
            # GPosingway bundles its own edited copy of ipsuShade; use upstream's.
            exclude = [ "ipsuShade" ];
          }
          // presetsFrom {
            inherit (shaders.ipsushade) src;
            collection = "ipsuShade";
          };

        d3dcompiler = {
          enable = true;
          hash = "sha256-RDK70aOQh08/ClA9RcxI00arw6jAITwon0thW/DuhPM=";
        };
      };
    };
  };
}
