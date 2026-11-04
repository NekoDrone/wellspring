{ lib }:
{
  src,
  collection,
  exclude ? [ ],
}:
let
  root = "${src}/reshade-presets";

  sanitize =
    s:
    lib.concatStrings (
      builtins.filter (c: builtins.match "[A-Za-z0-9._ -]" c != null) (lib.stringToCharacters s)
    );

  toPreset =
    file:
    let
      parts = lib.splitString "/" (
        builtins.unsafeDiscardStringContext (lib.removePrefix "${root}/" file)
      );
      group = if builtins.length parts > 1 then builtins.head parts else collection;
    in
    {
      inherit group;
      name = sanitize "${group} - ${lib.removeSuffix ".ini" (lib.last parts)}";
      value = file;
    };

  presets = map toPreset (
    builtins.filter (lib.hasSuffix ".ini") (lib.filesystem.listFilesRecursive root)
  );
in
lib.listToAttrs (builtins.filter (p: !(builtins.elem p.group exclude)) presets)
