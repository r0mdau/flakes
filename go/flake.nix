{
  description = "Go development shell template";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in {
        # Default dev shell
        devShells.default = pkgs.mkShell {
          name = "go";
          packages = with pkgs; [
            go
            go-tools
            gopls
            golangci-lint
            golint
            gotestsum
            delve
            git
            gnumake
            which
            pkg-config
            protobuf
            docker
            docker-compose
            openssl
            cacert
          ];

          shellHook = ''
            export GOPATH="$PWD/.gopath"
            export GOBIN="$GOPATH/bin"
            export PATH="$GOBIN:$PATH"
            export GO111MODULE=on
            export CGO_ENABLED=1
            unset GOENV_ROOT
            unset GOROOT
            echo "Loaded Go development shell (Go ${pkgs.go.version})"
          '';
        };
      });
}
