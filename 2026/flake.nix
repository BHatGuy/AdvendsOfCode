{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          pkgs.beamPackages.erlang
          pkgs.beamPackages.elixir
          pkgs.inotify-tools # live reload for Phoenix
          pkgs.elixir-ls # language server for your editor
          pkgs.fish
        ];

        # keep Mix/Hex state inside the project instead of ~
        shellHook = ''
          export MIX_HOME="$PWD/.nix-mix"
          export HEX_HOME="$PWD/.nix-hex"
          export PATH="$MIX_HOME/bin:$HEX_HOME/bin:$PATH"
          export ERL_AFLAGS="-kernel shell_history enabled"

          # Switch to fish only for interactive `nix develop`
          if [[ $- == *i* ]]; then
            exec fish
          fi
        '';
      };
    };
}
