{ mkFormatterModule, ... }:
{
  meta.maintainers = [ ];

  imports = [
    (mkFormatterModule {
      name = "tombi";
      args = [
        "format"
        "--offline"
      ];
      includes = [ "*.toml" ];
    })
  ];
}
