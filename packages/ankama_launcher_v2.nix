{
  lib,
  stdenv,
  fetchurl,
  dpkg,
  autoPatchelfHook,
  alsa-lib,
  at-spi2-core,
  gtk3,
  libnotify,
  libsecret,
  libXScrnSaver,
  libXtst,
  nss,
  util-linux,
  xdg-utils,
  libappindicator-gtk3,
  xdotool,
  jre,
  requireFile,
  mesa,
}:
let
  pname = "ankama-launcher-v2";
  version = "0.16.0";
in
stdenv.mkDerivation {
  inherit pname version;

  #src = fetchurl {
  #  url = "https://launcher2-prod.cdn.ankama.com/installers/production/linux/Ankama_Launcher_production_amd64.deb";
  #  hash = "sha256-s9olnCBLgqwdTS1TZuKZLTlNJNT9QYH2jzJXCQb91D8=";
  #};

  src = requireFile {
    name = "Ankama_Launcher_production_amd64.deb";
    url = "https://www.dofus.com/fr/mmorpg/telecharger";
    sha256 = "s9olnCBLgqwdTS1TZuKZLTlNJNT9QYH2jzJXCQb91D8=";
  };

  nativeBuildInputs = [
    dpkg
    autoPatchelfHook
  ];

  buildInputs = [
    alsa-lib
    at-spi2-core
    gtk3
    libnotify
    libsecret
    libXScrnSaver
    libXtst
    nss
    util-linux
    xdg-utils
    libappindicator-gtk3
    xdotool
    jre
    mesa
  ];

  dontUnpack = true;
  dontStrip = true;
  dontDebug = true;

  extraInstallCommands = ''
    install -m 444 -D ${appimageContents}/ankama-launcher-2.desktop $out/share/applications/ankama-launcher.desktop
    sed -i "s|^Exec=.*|Exec=${pname} %U|" $out/share/applications/ankama-launcher.desktop
    install -m 444 -D ${appimageContents}/ankama-launcher-2.png $out/share/icons/hicolor/256x256/apps/ankama-launcher-2.png
    sed -i "s|^url: .*|url: http://127.0.0.1:9|" ${appimageContents}/resources/app-update.yml
  '';

  installPhase = ''
    runHook preInstall
    dpkg-deb -x "$src" "$out"
    mv "$out/opt/Ankama Launcher 2" "$out/opt/${pname}"
    mkdir -p "$out/bin"

    ln -s "$out/opt/${pname}/ankama-launcher-2" \
      "$out/bin/${pname}"

    sed -i "s|^Exec=.*|Exec=${pname} %U|" "$out/usr/share/applications/ankama-launcher-2.desktop"
    sed -i "s|^url: .*|url: http://127.0.0.1:9|" "$out/opt/${pname}/resources/app-update.yml"

    rm -rf "$out/usr/share/doc"
    runHook postInstall
  '';

  autoPatchelfIgnoreMissingDeps = [
    "libc.musl-x86_64.so.1"
  ];

  meta = {
    description = "A multi-game portal for all Ankama games";
    homepage = "https://www.ankama.com/en/launcher";
    license = lib.licenses.unfree;
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}