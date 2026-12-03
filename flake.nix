{
  description = "Brooks' dotfiles: nix-darwin on macOS, home-manager on Linux";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.11";
    nix-darwin.url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    home-manager.url = "github:nix-community/home-manager/release-26.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
  };

  outputs = { self, nixpkgs, nix-darwin, home-manager, nix-homebrew }:
    let
      inherit (nixpkgs) lib;
      inherit (import ./lib.nix { inherit lib; }) linkFiles;
      linux = [ "x86_64-linux" "aarch64-linux" ];

      # nixpkgs classes vim-ruby's license as unfree, which needs an explicit yes.
      config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "vim-ruby" ];

      # Linux: home-manager on its own. It manages $HOME and nothing else.
      mkHome =
        { system, username ? "brooks", homeDirectory ? "/home/${username}", modules ? [ ] }:
        home-manager.lib.homeManagerConfiguration {
          pkgs = import nixpkgs { inherit system config; };
          extraSpecialArgs = { inherit linkFiles; };
          modules = [ ./home { home = { inherit username homeDirectory; }; } ] ++ modules;
        };

      # macOS: nix-darwin for the system, with the same home-manager modules inside it.
      mkDarwin =
        { system ? "aarch64-darwin", username ? "brooks", modules ? [ ], homeModules ? [ ] }:
        nix-darwin.lib.darwinSystem {
          specialArgs = { inherit username; };
          modules = [
            ./darwin
            home-manager.darwinModules.home-manager
            nix-homebrew.darwinModules.nix-homebrew
            {
              nixpkgs = { inherit config; hostPlatform = system; };
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                # Move a file that is already in the way aside instead of failing.
                backupFileExtension = "before-nix";
                extraSpecialArgs = { inherit linkFiles; };
                users.${username}.imports = [ ./home ] ++ homeModules;
              };
            }
          ] ++ modules;
        };
    in
    {
      # A private overlay flake builds its machines with these; see the README.
      lib = { inherit mkHome mkDarwin; };

      # The work layer, for that overlay flake to list among its modules: the
      # first on Linux, the second on a Mac.
      homeModules.work = ./work;
      darwinModules.work = ./work/darwin.nix;

      # One per Mac, named after the Mac (`scutil --get LocalHostName`), which is
      # how `darwin-rebuild switch --flake .` finds its own.
      darwinConfigurations.studio = mkDarwin { modules = [ ./hosts/studio.nix ]; };
      darwinConfigurations.brooks-laptop = mkDarwin { modules = [ ./hosts/laptop.nix ]; };

      # home-manager switch --flake .#x86_64-linux
      homeConfigurations = lib.genAttrs linux (system: mkHome { inherit system; modules = [ ./personal ]; });

      # `nix flake check` builds the whole Linux home.
      checks = lib.genAttrs linux (system: {
        home = self.homeConfigurations.${system}.activationPackage;
      });
    };
}
