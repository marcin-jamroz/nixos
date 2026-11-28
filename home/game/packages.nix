{ pkgs, ... }:

{
  home.packages = with pkgs; [
    mangohud
    discord
    vesktop
    protonup-qt
    phoronix-test-suite
    rusty-path-of-building
    (awakened-poe-trade.override {
      electron = electron_43; # or electron_43 / electron_41 depending on your nixpkgs channel
    })
  ];
}
