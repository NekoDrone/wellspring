{
  imports = [
    ./xivlauncher
    ./discord.nix
    ./ghostty.nix
    ./browser.nix
    # ./lutris.nix
    ./obs.nix
    ./prism-launcher.nix
    ./vscode.nix
    ./zed.nix
  ];

  programs = {
    obsidian = {
      enable = true;
    };
  };
}
