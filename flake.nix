{
  description = "Flake for garage-opener.";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = {nixpkgs, ...}: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};

    python = pkgs.python3.override {
      self = python;
      packageOverrides = pyfinal: pyprev: {
        garage_admin_sdk = pyfinal.callPackage ./garage_sdk.nix {};
      };
    };
  in {
    devShells.${system}.default = pkgs.mkShell {
      nativeBuildInputs = with pkgs; [
        (python.withPackages
          (pypkgs:
            with pypkgs; [
              fastapi

              garage_admin_sdk
              minio
            ]))
      ];
    };

    doCheck = false;
  };
}
