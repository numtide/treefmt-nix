{ mkFormatterModule, ... }:
{
  meta.maintainers = [ ];

  imports = [
    (mkFormatterModule {
      name = "rubyfmt";
      args = [ "--in-place" ];
      stdinArgs = [
        "--stdin-filepath"
        "$path"
      ];
      includes = [ "*.rb" ];
    })
  ];
}
