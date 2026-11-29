{ ... }: {
  flake.nixosModules.gamedev =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        claude-code
        godot_4
      ];
    };
}
