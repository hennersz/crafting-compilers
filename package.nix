{
  lib,
  version,
  buildGradleApplication,
  pkgs,
  buildTask ? "installDist"
}:
buildGradleApplication {
  inherit buildTask;
  pname = "klox";
  version = version;
  src = ./klox;
  # mirror first: Maven Central and the plugin portal rate limit CI runners (429)
  repositories = [
    "https://maven-central.storage-download.googleapis.com/maven2/"
    "https://plugins.gradle.org/m2/"
    "https://repo1.maven.org/maven2/"
  ];
  meta = with lib; {
    description = "A lox interpreter written in kotlin";
    longDescription = ''
        An implementation of a lox interpreter, written in kotlin and
        based on the book https://craftinginterpreters.com
    '';
    sourceProvenance = with sourceTypes; [
      fromSource
      binaryBytecode
    ];
    platforms = platforms.unix;
  };
}