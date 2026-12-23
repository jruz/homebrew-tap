{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-26.11";
    flake-utils.url = "github:numtide/flake-utils";
    homebrew = {
      url = "github:Homebrew/brew/7.0.22";
      flake = false;
    };
  };

  outputs =
    {
      nixpkgs,
      flake-utils,
      homebrew,
      ...
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          meta.license = pkgs.lib.licenses.eupl12;
          BREW_SOURCE = homebrew;
          packages = with pkgs; [
            deadnix
            fd
            gh
            git
            just
            nixfmt
            nushell
            rubocop
            statix
          ];

          shellHook = ''
            echo ""
            echo "  Development Shell"
            echo "  ─────────────────"
            echo "  nixpkgs      ${pkgs.lib.trivial.release}"
            echo "  rubocop      ${pkgs.rubocop.version}"
            echo ""
          '';
        };
      }
    );
}
