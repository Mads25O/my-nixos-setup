{ self, inputs, ... }: {

  perSystem = { pkgs, system, ... }: {

    packages.myNoctalia = inputs.wrapper-modules.wrappers.noctalia-shell.wrap {
      inherit pkgs;
      # v4 was removed from unstable, so take it from 26.05
      package = inputs.nixpkgs-noctalia.legacyPackages.${system}.noctalia-shell;
      settings =
        (builtins.fromJSON
          (builtins.readFile ./noctalia.json)).settings;
    };

  };

}
