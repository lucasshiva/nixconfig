{
  description = "NixOS & Home Manager configuration using Yen.";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    yen.url = "github:vic/yen";
    yen-std.url = "github:vic/yen?dir=std";
  };

  outputs =
    inputs:
    inputs.yen.mkFlake {
      inherit inputs;
      inherit (inputs.nixpkgs) lib;
    } ./modules;
}
