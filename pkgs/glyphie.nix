{
  lib,
  rustPlatform,
  fetchFromGitHub,
  libcosmicAppHook,
  wl-clipboard,
  nix-update-script,
}:
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "glyphie";
  version = "0.4.0";

  src = fetchFromGitHub {
    owner = "lkbddh";
    repo = "glyphie";
    tag = "v${finalAttrs.version}";
    hash = "sha256-GkzH9SsJ8p80eilGqRkwlq5u681Jb64UXVruYxJpA/A=";
  };

  cargoHash = "sha256-iLiVHWyQgH/3OF6wOo1QHdhY+Q9ZqnIVXct3VAICXQc=";

  nativeBuildInputs = [libcosmicAppHook];

  # Upstream tests add a second full dependency build for little coverage
  doCheck = false;

  # The same files upstream's `just install` puts in place. The emoji font is
  # compiled into the binary, so it isn't installed separately.
  postInstall = ''
    install -Dm0644 com.lkbddh.Glyphie.desktop -t $out/share/applications
    install -Dm0644 com.lkbddh.Glyphie.metainfo.xml -t $out/share/metainfo
    install -Dm0644 icons/hicolor/scalable/apps/glyphie.svg $out/share/icons/hicolor/scalable/apps/com.lkbddh.Glyphie.svg
  '';

  # Copying an emoji runs wl-copy
  preFixup = ''
    libcosmicAppWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [wl-clipboard]})
  '';

  passthru.updateScript = nix-update-script {};

  meta = {
    description = "Fast, lightweight, libcosmic-native emoji picker for COSMIC";
    homepage = "https://github.com/lkbddh/glyphie";
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.linux;
    mainProgram = "glyphie";
  };
})
