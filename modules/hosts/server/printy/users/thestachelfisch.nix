{
  inputs,
  ...
}:
{
  flake.modules.nixos.printy =
    { ... }:
    {
      imports = with inputs.self.modules.nixos; [
        thestachelfisch
      ];

      home-manager.users.thestachelfisch = {
        imports = with inputs.self.modules.homeManager; [
          thestachelfisch
        ];
      };
    };
}
