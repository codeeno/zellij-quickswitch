{
  bash,
  coreutils,
  fzf,
  git,
  jq,
  lib,
  procps,
  stdenvNoCC,
  zoxide,
}:
stdenvNoCC.mkDerivation {
  pname = "zellij-quickswitch";
  version = "0.2.0";
  src = lib.fileset.toSource {
    root = ./.;
    fileset = ./zellij-quickswitch;
  };

  buildInputs = [ bash ]; # for the shebang
  dontBuild = true;

  # Not wrapped, as the script calls itself through $0. Zellij is taken from the
  # PATH, as it has to be the version that the sessions run with
  installPhase = ''
    runHook preInstall
    install -Dm755 zellij-quickswitch -t $out/bin
    substituteInPlace $out/bin/zellij-quickswitch --replace-fail \
      'set -euo pipefail' \
      'set -euo pipefail
    export PATH=${
      lib.makeBinPath [
        coreutils
        fzf
        git
        jq
        procps
        zoxide
      ]
    }:$PATH'
    runHook postInstall
  '';

  meta = {
    description = "Switch between zellij sessions like Alt Tab";
    homepage = "https://github.com/codeeno/zellij-quickswitch";
    license = lib.licenses.mit;
    mainProgram = "zellij-quickswitch";
    platforms = lib.platforms.unix;
  };
}
