{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };

        flutter = pkgs.flutter;

      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            flutter
            dart

            clang
            cmake
            ninja
            gtk3
            glib
            pcre2
            libsecret
          ];

          LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [
            pkgs.stdenv.cc.cc.lib
            pkgs.zlib
            pkgs.glib
            pkgs.gtk3
            pkgs.libsecret
          ];
        };
      }
    );
}
