{
  inputs,
  lib,
  pkgs,
  ...
}:
let
  shaders = import ./shaders.nix { inherit lib pkgs; };
  presetsFrom = import ./presets.nix { inherit lib; };

  gposingwayDirs = lib.attrNames (
    lib.filterAttrs (_: type: type == "directory") (
      builtins.readDir "${shaders.gposingway.src}/${shaders.gposingway.shaderDir}"
    )
  );
  base = builtins.filter (s: !(builtins.elem (s.installDir or "") gposingwayDirs)) shaders.base;
in
{

  imports = [ inputs.xiv-flake.homeManagerModules.default ];

  nixpkgs.overlays = [ inputs.xiv-flake.overlays.default ];

  programs.xivlauncher = {
    enable = true;
    game = {
      reshade = {
        enable = true;
        shaders = [
          shaders.gposingway
          shaders.ipsushade
        ]
        ++ base;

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
          package = pkgs.xivlauncher-d3dcompiler-url;
        };
      };
    };
  };
}
