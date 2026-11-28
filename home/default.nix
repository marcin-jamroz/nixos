{ username, ... }:

{

  imports = [
    ./shell
    ./desktop
    ./game
    ./code
    ./programs
    ./packages.nix
  ];

  home.username = username;
  home.homeDirectory = "/home/${username}";
  home.stateVersion = "23.11";
  home.pointerCursor.enable = true;
  home.sessionVariables = {
    EDITOR = "vim";
    BROWSER = "firefox";
    TERMINAL = "kitty";
    NIXOS_OZONE_WL = "1";
  };

  programs.git = {
    enable = true;
    settings = {
      init = {
        defaultBranch = "master";
      };
      user = {
        name = "marcin-jamroz";
        email = "17850284+marcin-jamroz@users.noreply.github.com";
      };
    };
    signing = {
      format = null;
    };
  };

  stylix.targets = {
    waybar.enable = false;
    hyprlock.enable = false;
    wayprompt.enable = false;
  };

  programs.home-manager.enable = true;
}
