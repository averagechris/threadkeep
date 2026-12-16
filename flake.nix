{
  description = "Threadkeep development environment";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = {nixpkgs, ...}: let
    forAllSystems = nixpkgs.lib.genAttrs ["aarch64-darwin" "x86_64-darwin" "aarch64-linux" "x86_64-linux"];
    perSystem = f: forAllSystems (system: f nixpkgs.legacyPackages.${system});
  in {
    formatter = perSystem (pkgs: pkgs.alejandra);
    checks = perSystem (pkgs: {
      docs = pkgs.runCommand "threadkeep-docs" {nativeBuildInputs = [pkgs.alejandra pkgs.lychee];} ''
        cd ${./.}
        alejandra --check flake.nix
        lychee --offline --no-progress README.md AGENTS.md docs
        touch "$out"
      '';
    });
    devShells = perSystem (pkgs: {
      default = pkgs.mkShell {
        packages = with pkgs; [cargo rustc rustfmt clippy rust-analyzer alejandra lychee];
      };
    });
  };
}
