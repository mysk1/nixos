
let
  # npins stuff
  sources = import ./npins;

  mkHost = {name, nixpkgs}:
    import "${sources.nixpkgs}/nixos" {
      configuration = {
        imports = [ ./hosts/${name}/configuration.nix ];
        nix.nixPath = [ "nixpkgs=${nixpkgs}" ];
      };
    };
in
{
  swallowtail = mkHost { name = "swallowtail"; nixpkgs = sources.nixpkgs; };
  metalmark   = mkHost { name = "metalmark"; nixpkgs = sources.nixpkgs-stable; };
}
