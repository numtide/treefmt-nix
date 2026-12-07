{ mkFormatterModule, ... }:
{
  meta.maintainers = [ "conao3" ];

  imports = [
    (mkFormatterModule {
      name = "cljstyle";
      args = [ "fix" ];
      includes = [
        "*.clj"
        "*.cljc"
        "*.cljs"
        "*.cljx"
      ];
    })
  ];
}
