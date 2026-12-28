{
  description = "canister nixos flake with modular flake-parts";

  inputs = {
    ########################################################################################################################
    # nixpkgs & base layers
    ########################################################################################################################

    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs-old.url = "github:nixos/nixpkgs/nixos-25.11";

    nix-alien = {
      url = "github:thiagokokada/nix-alien";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ########################################################################################################################
    # flake framework
    ########################################################################################################################

    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    ########################################################################################################################
    # home manager
    ########################################################################################################################

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ########################################################################################################################
    # desktop, shells & editor
    ########################################################################################################################

    hyprland.url = "github:hyprwm/hyprland";

    gloview = {
      url = "github:fedsfarm/gloview";
      inputs.hyprland.follows = "hyprland";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    caelestia-shell = {
      url = "github:caelestia-dots/shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    qylock.url = "github:darkkal44/qylock";

    ########################################################################################################################
    # boot & kernels
    ########################################################################################################################

    lanzaboote = {
      url = "github:nix-community/lanzaboote";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-cachyos-kernel = {
      url = "github:xddxdd/nix-cachyos-kernel";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ########################################################################################################################
    # theming
    ########################################################################################################################

    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ########################################################################################################################
    # applications, browsers & container/vm stacks
    ########################################################################################################################
    rscode = {
      url = "github:rokartur/rscode";
    };

    helium = {
      url = "github:schembriaiden/helium-browser-nix-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";

    nix-snapd = {
      url = "github:nix-community/nix-snapd";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixda-stack = {
      url = "git+https://codeberg.org/nixda/nixda-stack";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ########################################################################################################################
    # canister custom packages
    ########################################################################################################################

    canister-nixpkgs-unstable = {
      url = "github:Madhanraj-official/canister-nixpkgs-unstable";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ########################################################################################################################
    # Nix User Repository
    ########################################################################################################################   
    
    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ########################################################################################################################
    # Droid loom
    ########################################################################################################################
    droidloom = {
      url = "github:denialwm/droidloom/nixos";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  #########################################################################################################################
  # outputs
  #########################################################################################################################

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake {inherit inputs;} (
      inputs.import-tree [
        ./dotfiles
        ./environment
        ./homes
        ./modules
        ./profiles
        ./systems
        ./shells
      ]
    );
}
