{ appimageTools, fetchurl }:

let
  pname = "rimstack";
  version = "1.2.1";

  src = fetchurl {
    url = "https://github.com/TheForgotten69/RimStack/releases/download/v${version}/RimStack-${version}-x86_64.AppImage";
    hash = "sha256-+qh8w5Z2DGtjd+M6J2PhPj/2GsAj3a0ipfEvmAbH3cY=";
  };

  appimageContents = appimageTools.extract {
    inherit pname version src;
  };

in 
  appimageTools.wrapType2 {
    inherit pname version src;

    extraInstallCommands = ''
      mkdir -p $out/share/applications
      mkdir -p $out/share/icons/hicolor/512x512/apps

      cp "${appimageContents}/usr/share/applications/rimstack.desktop" "$out/share/applications/RimStack.desktop"
      cp "${appimageContents}/usr/share/icons/hicolor/scalable/apps/rimstack.svg" "$out/share/icons/hicolor/512x512/apps/RimStack.svg"

      substituteInPlace "$out/share/applications/RimStack.desktop" \
        --replace-warn "Exec=RimStack" "Exec=$out/bin/${pname}" \
    '';

    meta = {
      description = "RimWorld mod manager";
      platforms = [ "x86_64-linux" ];
    };
  }
