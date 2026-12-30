{
  description = "ATek Flake";

  inputs = {
    arem.url = "github:Logan-010/arem";
    flake-utils.follows = "arem/flake-utils";
  };

  outputs = { arem, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system: {
      packages.default = arem.lib.${system}.buildAremPackage {
        pname = "atek";
        version = "0.1.0";
        src = builtins.path {
          path = ./.;
          name = "atek-source";
          filter = path: _: !(builtins.elem (baseNameOf path) [ ".git" "result" "target" ]);
        };
      };

      devShells.default = arem.devShells.${system}.arem;
    });
}
