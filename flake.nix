{
  inputs = {
    unstable.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };
  outputs =
    { nixpkgs, ... }:
    let
      eachSupportedSystem = nixpkgs.lib.genAttrs nixpkgs.lib.systems.flakeExposed;
      eachPkgs = f: eachSupportedSystem (system: f nixpkgs.legacyPackages.${system});
    in
    builtins.mapAttrs (_: eachPkgs) rec {
      formatter = pkgs: pkgs.nixfmt;

      devShells = pkgs: {
        default = (packages pkgs).default.override (old: {
          packages = (old.packages or [ ]) ++ [
            pkgs.rustc
            pkgs.cargo
            pkgs.clippy
            pkgs.rustfmt
            pkgs.rust-analyzer
          ];
        });
      };

      packages = pkgs: rec {
        default = pkgs.callPackage ./nix/package.nix { };
        wlpp = default;
      };
    };
}
