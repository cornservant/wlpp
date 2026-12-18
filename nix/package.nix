{
  lib,
  rustPlatform,
  pkg-config,
  libxkbcommon,
  ...
}:
rustPlatform.buildRustPackage {
  pname = "wlpp";
  version = "0.1.0";
  cargoHash = "sha256-v6BDqElcE7etLTOdV6NlhKhTZxdP4MtSiokDN/bs4Bs=";

  nativeBuildInputs = [
    pkg-config
  ];
  buildInputs = [
    libxkbcommon
  ];

  src = lib.fileset.toSource {
    root = ./..;
    fileset = lib.fileset.intersection (lib.fileset.fromSource (lib.sources.cleanSource ./..)) (
      lib.fileset.unions [
        ../src
        ../Cargo.toml
        ../Cargo.lock
      ]
    );
  };
}
