{
  inputs,
  ...
}:
{
  flake.modules.nixos.printy =
    { ... }:
    {
      imports = with inputs.self.modules.nixos; [
        inputs.nixos-hardware.nixosModules.raspberry-pi-4

        thestachelfisch
      ];

      home-manager.users.thestachelfisch = {
        imports = with inputs.self.modules.homeManager; [
          thestachelfisch
        ];
      };
    };
}
