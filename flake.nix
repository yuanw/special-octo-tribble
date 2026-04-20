{
  description = "Zig development shell";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    zig.url = "github:mitchellh/zig-overlay";
  };

  outputs = { self, nixpkgs, zig }:
    let
      # TODO: change to match your system
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          zig.packages.${system}.master
          zls           # Zig Language Server
          gdb           # debugger
          valgrind      # memory debugger
        ];

        buildInputs = with pkgs; [
          SDL2
          SDL2_image
          SDL2_ttf
          SDL2_mixer
        ];

        ZIG_LOCAL_CACHE_DIR = ".cache/zig";
        ZIG_GLOBAL_CACHE_DIR = ".cache/zig";

        shellHook = ''
          echo "zig shell"
          mkdir -p .cache/zig
        '';
      };
    };
}