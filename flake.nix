{
  description = "Switch between zellij sessions like Alt Tab";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      inherit (nixpkgs) lib;
      forAllSystems = lib.genAttrs [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];
      pkgsFor = system: nixpkgs.legacyPackages.${system};
    in
    {
      packages = forAllSystems (system: {
        default = (pkgsFor system).callPackage ./package.nix { };
      });

      checks = forAllSystems (
        system:
        let
          pkgs = pkgsFor system;
        in
        {
          package = self.packages.${system}.default;
          lint =
            pkgs.runCommand "lint"
              {
                nativeBuildInputs = [
                  pkgs.shellcheck
                  pkgs.shfmt
                ];
              }
              ''
                cd ${self}
                shellcheck zellij-quickswitch tests/run
                shfmt --diff --indent 2 --case-indent zellij-quickswitch tests/run
                touch $out
              '';
        }
      );

      # Everything that tests/run needs
      devShells = forAllSystems (
        system:
        let
          pkgs = pkgsFor system;
        in
        {
          default = pkgs.mkShellNoCC {
            packages = [
              pkgs.bash
              pkgs.fzf
              pkgs.git
              pkgs.jq
              pkgs.shellcheck
              pkgs.shfmt
              pkgs.tmux
              pkgs.zellij
              pkgs.zoxide
            ];
          };
        }
      );

      formatter = forAllSystems (system: (pkgsFor system).nixfmt-tree);
    };
}
