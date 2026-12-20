{ inputs, ... }:
{
  perSystem = { inputs', self', pkgs, lib, system, ... }: {
    formatter = pkgs.alejandra;

    packages = {
      builder = inputs'.jsonresume-nix.packages.resumed-macchiato;
      inherit (inputs'.jsonresume-nix.packages) fmt-as-json;

      resume = pkgs.runCommand "resume" { src = ./.; } ''
        ln -s $src/resume/resume.nix resume.nix
        HOME=$(mktemp -d) ${lib.getExe self'.packages.builder}
        mkdir $out
        cp -v resume.html $out/r-general.html
      '';
    };
     
    apps = { 
      live.type = "app";
      live.program = lib.getExe (inputs.jsonresume-nix.lib.${system}.buildLiveServer {
        builderDerivation = self'.packages.builder;
      });

      print.type = "app";
      print.program = lib.getExe (inputs.jsonresume-nix.lib.${system}.buildPrintToPdf {
        builderDerivation = self'.packages.builder;
      });
    };
  };
}
