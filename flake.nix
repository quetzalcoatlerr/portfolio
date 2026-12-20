{
  description = "My business card website + resume declarative deployment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";

    wrangler = {
      url = "github:emrldnix/wrangler";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    agenix-shell.url = "github:aciceri/agenix-shell";

    jsonresume-nix.url = "github:etu/jsonresume-nix";
  };

  outputs = inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      imports = [
        inputs.agenix-shell.flakeModules.default
        ./resume/resume-mod.nix
      ];

      # secrets for the shell
      agenix-shell = {
        identityPaths = [ "$HOME/.config/age/keys.txt" ];
        secrets = {
          CLOUDFLARE_API_TOKEN.file = ./secrets/cloudflare_api_token.age;
          CLOUDFLARE_ACCOUNT_ID.file = ./secrets/cloudflare_account_id.age;
        };
      };
      
      perSystem = { pkgs, lib, config, inputs', self', ... }: {
        
        packages.site-base = pkgs.runCommand "site" { src = ./.; } ''
          mkdir -p $out
          
          toc_f=""
          embed_f="-s --embed-resources --css $src/content/q.css"
          
          for f in $src/content/*.md; do
            name=$(basename "$f" .md)
            
            if [ "$name" = "index" ]; then
              toc_f="--toc --toc-depth=2"
            fi

            ${pkgs.pandoc}/bin/pandoc "$f" $embed_f $toc_f -o "$out/$name.html"
          done
        '';

        packages.site = pkgs.symlinkJoin {
          name = "site";
          paths = [
            self'.packages.site-base
            self'.packages.resume
          ];
        };

        apps.deploy = {
          type = "app";
          program = "${inputs'.wrangler.packages.wrangler}/bin/wrangler";
        };

        devShells.default = pkgs.mkShell {
          buildInputs = [
            inputs'.wrangler.packages.wrangler
          ];

          shellHook = ''
            source ${lib.getExe config.agenix-shell.installationScript}
          '';
        }; 
      };
    };
}
