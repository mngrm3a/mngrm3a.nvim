{
  description = "mngrm3a.nvim";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        inputs = with pkgs; [ lua-language-server ];
        nvimLocal = pkgs.writeShellApplication {
          name = "nvim-local";
          runtimeInputs = inputs;
          text = ''
            exec nvim "$@"
          '';
        };
      in
      {
        devShells.default = pkgs.mkShell {
          name = "mngrm3a.nvim";
          buildInputs = inputs;
        };

        apps.default = {
          type = "app";
          program = "${nvimLocal}/bin/nvim-local";
        };
      }
    );
}
