{
  nix-snapd = {
    url = "github:nix-community/nix-snapd";
    inputs.nixpkgs.follows = "nixpkgs";
  };
}
