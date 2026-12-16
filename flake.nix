{
  description = "My business card website + resume declarative deployment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs = inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      imports = [  ];
      perSystem = { pkgs, ... }: {
        packages.site = pkgs.runCommand "site" { src = ./.; } ''
          mkdir -p $out
          for f in $src/content/*.md; do
            name=$(basename "$f" .md)
            ${pkgs.pandoc}/bin/pandoc "$f" -s --css $src/content/q.css -o "$out/$name.html"
          done
        '';
      };
    };
}
