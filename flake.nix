{
  description = "Dotfiles: the user layer for Conveo OS workspaces and my Mac";

  inputs = {
    # Same channel as Conveo OS, so both resolve to packages the binary cache has.
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    { nixpkgs, home-manager, ... }:
    let
      themes = import ./home/themes.nix;

      mkHome =
        {
          system,
          username,
          homeDirectory,
          theme,
          module,
        }:
        home-manager.lib.homeManagerConfiguration {
          pkgs = nixpkgs.legacyPackages.${system};
          extraSpecialArgs.theme = themes.${theme};
          modules = [
            ./home/common.nix
            module
            {
              home = {
                inherit username homeDirectory;
                stateVersion = "26.05";
              };
            }
          ];
        };
    in
    {
      homeConfigurations = {
        # Conveo OS requires exactly this user, home and system.
        coder = mkHome {
          system = "x86_64-linux";
          username = "coder";
          homeDirectory = "/home/coder";
          # Matches Ghostty on the Mac, which is what draws this terminal.
          theme = "catppuccin-frappe";
          module = ./home/conveo-os.nix;
        };

        mac = mkHome {
          system = "aarch64-darwin";
          username = "ludov";
          homeDirectory = "/Users/ludov";
          theme = "catppuccin-mocha";
          module = ./home/mac.nix;
        };
      };

      formatter = nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-darwin" ] (
        system: nixpkgs.legacyPackages.${system}.nixfmt-tree
      );
    };
}
