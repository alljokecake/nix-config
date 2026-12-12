{ inputs, ... }:
{
  perSystem =
    { pkgs, system, ... }:
    {
      formatter = pkgs.nixfmt;
      devShells.default = pkgs.mkShellNoCC {
        packages =
          with pkgs;
          [
            nixd
            nixfmt
          ]
          ++ lib.optionals stdenv.hostPlatform.isDarwin [
            (writeShellApplication {
              name = "nixup";
              runtimeInputs = [ inputs.nix-darwin.packages.${system}.darwin-rebuild ];
              text = ''
                sudo darwin-rebuild switch --flake ".#dakota"
                echo "Successful"
              '';
            })
          ];
      };
    };
}
