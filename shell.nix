{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  nativeBuildInputs = [
    (pkgs.callPackage ./default.nix {} )
  ];

  packages = with pkgs; [
    wiimms-iso-tools
  ];
}

# Wiimms ISO tools is available in nixpkgs, but wiimms SZS is not. You will need to download the executables from the link in README.md, and add them to your path, they do work on nixos
