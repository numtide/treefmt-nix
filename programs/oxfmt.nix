{
  lib,
  pkgs,
  config,
  mkFormatterModule,
  ...
}:
let
  cfg = config.programs.oxfmt;

  settingsFormat = pkgs.formats.json { };
in
{
  meta.maintainers = [ "jnsgruk" ];

  imports = [
    (mkFormatterModule {
      name = "oxfmt";
      includes = [
        "*.cjs"
        "*.css"
        "*.cts"
        "*.gql"
        "*.graphql"
        "*.graphqls"
        "*.handlebars"
        "*.hbs"
        "*.htm"
        "*.html"
        "*.js"
        "*.json"
        "*.json5"
        "*.jsonc"
        "*.jsx"
        "*.less"
        "*.markdown"
        "*.md"
        "*.mdx"
        "*.mjml"
        "*.mjs"
        "*.mts"
        "*.mustache"
        "*.pcss"
        "*.postcss"
        "*.scss"
        "*.toml"
        "*.ts"
        "*.tsx"
        "*.vue"
        "*.xhtml"
        "*.yaml"
        "*.yml"
      ];
    })
  ];

  options.programs.oxfmt = {
    settings = lib.mkOption {
      type = lib.types.submodule { freeformType = settingsFormat.type; };
      default = { };
      example = {
        printWidth = 100;
        semi = false;
        singleQuote = true;
      };
      description = ''
        Configuration for oxfmt, see
        <link xlink:href="https://oxc.rs/docs/guide/usage/formatter/config-file-reference.html"/>
        for supported values.
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    settings.formatter.oxfmt = {
      options = lib.optionals (cfg.settings != { }) [
        "-c"
        "${settingsFormat.generate "oxfmtrc.json" cfg.settings}"
      ];
    };
  };
}
