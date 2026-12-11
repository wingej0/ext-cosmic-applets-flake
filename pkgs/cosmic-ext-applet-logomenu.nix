{
  lib,
  fetchFromGitHub,
  libcosmicAppHook,
  rustPlatform,
  just,
  stdenv,
  nix-update-script,
}:
rustPlatform.buildRustPackage {
  pname = "cosmic-ext-applet-logomenu";
  version = "unstable-2026-12-08";

  src = fetchFromGitHub {
    owner = "cosmic-utils";
    repo = "cosmic-ext-applet-logomenu";
    rev = "795cc67d769960a1e3c976f10fea1eb3c33a97ec";
    hash = "sha256-Qxww0lC9fKiTB1jEH6LLnrlioXhYr6KYvQ/3U/X8ncs=";
  };

  cargoHash = "sha256-R1drmO/RVU6xskK5/Io6ceOPu0He1awFi+6MQP6C/+c=";

  nativeBuildInputs = [
    libcosmicAppHook
    just
  ];

  dontUseJustBuild = true;
  dontUseJustCheck = true;

  justFlags = [
    "--set"
    "prefix"
    (placeholder "out")
    "--set"
    "bin-src1"
    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-ext-applet-logomenu"
    "--set"
    "bin-src2"
    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-ext-logomenu-settings"
  ];

  # The applet launches the settings app by name, so make sure it can find it
  preFixup = ''
    libcosmicAppWrapperArgs+=(--prefix PATH : "$out/bin")
  '';

  # Upstream tests add a second full dependency build for little coverage
  doCheck = false;

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "A customisable menu applet for the COSMIC desktop";
    homepage = "https://github.com/cosmic-utils/cosmic-ext-applet-logomenu";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [
      wingej0
      gurjaka
    ];
    platforms = lib.platforms.linux;
    mainProgram = "cosmic-ext-applet-logomenu";
  };
}
