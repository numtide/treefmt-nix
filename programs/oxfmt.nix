{ mkFormatterModule, ... }:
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
}
