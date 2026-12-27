{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  nativeBuildInputs = [
    (pkgs.callPackage ./default.nix {} )
  ];

  packages = with pkgs; [
    wiimms-iso-tools
  ];
}
