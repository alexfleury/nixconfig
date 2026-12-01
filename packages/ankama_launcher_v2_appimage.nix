{
  lib,
  appimageTools,
  requireFile,
}:
let
  pname = "ankama-launcher-v2";
  version = "0.16";
  src = requireFile {
    name = "Ankama_Launcher_production_x86_64.AppImage";
    url = "https://www.dofus.com/fr/mmorpg/telecharger";
    sha256 = "hsxXh9XEATe8lwqrMlBir7wo11i7VyIJ6bRORtG41Zo=";
  };
  appimageContents =  appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 rec {
  inherit pname pkgs version src;
  #extraPkgs = pkgs: [ pkgs.wine ];

  extraInstallCommands = ''
    substituteInPlace $out/ankama-launcher-2.desktop \
      --replace-fail 'Exec=AppRun' 'Exec=${pname} %U'
  '';

  #install -m 444 -D ${appimageContents}/ $out
  #install -m 444 -D ${appimageContents}/ankama-launcher-2.desktop $out/share/applications/ankama-launcher.desktop
  #sed -i "s|^Exec=.*|Exec=${pname} %U|" $out/share/applications/ankama-launcher.desktop
  #install -m 444 -D ${appimageContents}/ankama-launcher-2.png $out/share/icons/hicolor/256x256/apps/ankama-launcher-2.png
  #sed -i "s|^url: .*|url: http://127.0.0.1:9|" $out/resources/app-update.yml
  meta = {
    description = "Ankama Launcher";
    longDescription = ''
      Ankama Launcher is a portal that allows you to access Ankama's video games, VOD animations, webtoons, and livestreams, as well as download updates, stay up to date with the latest news, and chat with your friends.
    '';
    homepage = "https://www.ankama.com/en/launcher";
    license = lib.licenses.unfree;
    mainProgram = "ankama-launcher";
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
  };
}