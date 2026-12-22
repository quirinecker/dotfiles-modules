{ ... }:
{
  flake.modules.nixos.unsloth = { pkgs, ... }: {
    environment.systemPackages = [
      pkgs.unsloth-desktop
    ];
  };
}
