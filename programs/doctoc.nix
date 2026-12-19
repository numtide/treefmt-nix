{ mkFormatterModule, ... }:
{
  meta.maintainers = [ "itsabdelrahman" ];

  imports = [
    (mkFormatterModule {
      name = "doctoc";
      args = [
        "--toc-pragma-style"
        "compact"
        "--update-only"
      ];
      includes = [
        "*.md"
      ];
    })
  ];
}
