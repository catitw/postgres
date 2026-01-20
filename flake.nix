{
  description = "PostgreSQL development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            # Core build tools
            gnumake
            meson
            ninja

            # C compiler
            gcc

            # Required tools
            flex
            bison
            perl
            pkg-config

            # Compression
            zlib
            zlib.dev
            lz4
            zstd

            # Libraries
            readline
            libedit
            icu
            icu.dev

            # Optional but commonly needed
            openssl
            curl
            python3
            libxml2
            libxslt

            # For PL/Languages
            tcl

            # Authentication/Security
            openldap
            pam

            # NLS support
            gettext

            # Additional useful tools for development
            ccache
            gdb
            valgrind
            strace
            ltrace
          ];

          shellHook = ''
            echo "PostgreSQL development environment loaded"
            echo "Available packages:"
            echo "  - GNU Make: $(make --version | head -n1)"
            echo "  - GCC: $(gcc --version | head -n1)"
            echo "  - Perl: $(perl --version | head -n2 | tail -n1)"
            echo "  - Python: $(python3 --version)"
            echo "  - Bison: $(bison --version | head -n1)"
            echo "  - Flex: $(flex --version | head -n1)"
            echo ""
            echo "To build PostgreSQL:"
            echo "  ./configure --prefix=$HOME/local/pgsql"
            echo "  make"
            echo "  make install"
            echo ""
            echo "Or with Meson (experimental):"
            echo "  meson setup build --prefix=$(pwd)/install --debug --optimization=0"
            echo "  meson compile -C build"
          '';

          # Environment variables for build
          hardeningDisable = [ "fortify" ];
        };
      }
    );
}
