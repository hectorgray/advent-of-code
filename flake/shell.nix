{...}: {
  perSystem = {pkgs, ...}: {
    devShells.default = pkgs.mkShell {
      packages =
        (with pkgs; [
          R
          arf
        ])
        ++ (with pkgs.rPackages; [
          tidyverse
          languageserver
        ]);
    };
  };
}
