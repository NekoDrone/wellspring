{
  imports = [
    ./discord.nix
    ./ghostty.nix
    ./browser.nix
    # ./lutris.nix
    ./obs.nix
    ./prism-launcher.nix
    ./vscode.nix
    ./xivlauncher
  ];

  programs = {
    obsidian = {
      enable = true;
    };
  };
}
