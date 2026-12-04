{inputs, ...}: {
  imports = [inputs.treefmt.flakeModule];

  perSystem = {...}: {
    treefmt.programs = {
      air.enable = true;
      alejandra.enable = true;
    };
  };
}
