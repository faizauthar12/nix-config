{
  description = "Cross-platform development shell with git, neovim, and go";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachSystem [ "aarch64-darwin" "x86_64-linux" ] (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
      in
      {
        devShells.default = pkgs.mkShell {
          name = "dev-shell";

          buildInputs = with pkgs; [
            git
            neovim
            go
            protobuf
            protoc-gen-go
            pnpm
            biome
            fzf
          ];

          shellHook = ''
            echo "Development shell loaded!"
            echo "System: ${system}"
            echo ""
            echp "faizauthar12"
            echo "Available tools:"
            echo "  - git:  $(git --version)"
            echo "  - nvim: $(nvim --version | head -n 1)"
            echo "  - go:   $(go version)"
            echo "  - protobuf $(protoc --version)"
            echo "  - pnpm: $(pnpm --version)"
            echo "  - biome: $(biome --version)"
            echo "  - fzf:  $(fzf --version)"
            echo ""
          '';
        };
      }
    );
}
