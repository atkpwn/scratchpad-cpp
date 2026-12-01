{
  description = "C++ Scratchpad";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs =
    {
      self,
      nixpkgs,
    }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f (import nixpkgs {
        inherit system;
        overlays = [];
      }));
    in
    {
      packages = forAllSystems (pkgs: {
        default = pkgs.stdenv.mkDerivation {
          pname = "scratchpad-cpp";
          version = "0.1.0";
          src = ./.;

          nativeBuildInputs = with pkgs; [
            llvmPackages_23.clang
            cmakeCurses
            ninja
            pkg-config
          ];

          buildInputs = with pkgs; [
          ];

          cmakeBuildType = "Release";
        };
      });

      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          inputsFrom = [
            self.packages.${pkgs.stdenv.hostPlatform.system}.default
          ];

          packages =
            with pkgs;
            [
              ccache
              llvmPackages_23.clang-tools # clangd, clang-format, clang-tidy
              cmake-language-server
              just
            ]
            ++ lib.optionals stdenv.hostPlatform.isLinux [
              gdb
              valgrind
            ]
            ++ lib.optionals stdenv.hostPlatform.isDarwin [
              lldb
            ];

          shellHook = ''
            echo "C++ dev shell: $(cmake --version | head -1), $($CXX --version | head -1)"
          '';
        };
      });

      formatter = forAllSystems (pkgs: pkgs.nixfmt-tree);
    };
}
