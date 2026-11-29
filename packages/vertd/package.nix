{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  openssl,
  vulkan-loader,
  zstd,
  nix-update-script,
}:

rustPlatform.buildRustPackage {
  pname = "vertd";
  version = "nightly-9bf1ea2a2981396d90b11c295d42784c60d1f98f-unstable-2026-10-04";

  __structuredAttrs = true;
  strictDeps = true;

  src = fetchFromGitHub {
    owner = "VERT-sh";
    repo = "vertd";
    rev = "9bf1ea2a2981396d90b11c295d42784c60d1f98f";
    hash = "sha256-ooUYHHx+YeMfXUAjZja6e02yMkqyVMtvsVgKmcnZtic=";
  };

  cargoHash = "sha256-PeGuJzd0Lxycp4x1kGdhhkpVXKfOrTn88bp5nVk6FXo=";

  nativeBuildInputs = [
    pkg-config
  ];

  buildInputs = [
    openssl
    vulkan-loader
    zstd
  ];

  env = {
    ZSTD_SYS_USE_PKG_CONFIG = true;
  };

  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };

  meta = {
    description = "VERT's solution to crappy video conversion services";
    homepage = "https://github.com/VERT-sh/vertd";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ bartoostveen ];
    mainProgram = "vertd";
  };
}
