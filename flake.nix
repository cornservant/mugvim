{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/2786a2a72088ecf32aea5b3ec52099e6a7cff78f";
  };
  outputs =
    { nixpkgs, ... }:
    let
      eachSupportedSystem = nixpkgs.lib.genAttrs nixpkgs.lib.systems.flakeExposed;
      eachPkgs = f: eachSupportedSystem (system: f (nixpkgs.legacyPackages.${system}));
    in
    builtins.mapAttrs (_: eachPkgs) {
      formatter = pkgs: pkgs.nixfmt;
      packages = pkgs: rec {
        default = mugvim;
        mugvim = pkgs.callPackage ./package.nix { };
      };
      devShells =
        pkgs:
        pkgs.mkShell {
          packages = with pkgs; [
            packages.mugvim
            neovim
            tree-sitter
            zig
            nurl
          ];
        };
    };
}
