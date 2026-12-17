{
  lib,
  pkgs,
  config,
  mkFormatterModule,
  ...
}:
let
  cfg = config.programs.detekt;
  # detekt 2 separates paths with ':' (';' on Windows), detekt 1 with ','.
  separator = if lib.versionAtLeast (lib.getVersion cfg.package) "2" then ":" else ",";
in
{
  meta.maintainers = [
    "raphiz"
  ];

  imports = [
    (mkFormatterModule {
      name = "detekt";
      args = [
        "--auto-correct"
        "--parallel"
      ];
      includes = [
        "*.kt"
        "*.kts"
      ];
    })
  ];

  options.programs.detekt = {
    configFile = lib.mkOption {
      type = lib.types.nullOr lib.types.path;
      default = null;
      example = "./detekt-config.yml";
      description = "Path to detekt configuration file";
    };

    buildUponDefaultConfig = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Preconfigures detekt with a bunch of rules and some opinionated defaults for you. Allows additional provided configurations to override the defaults.";
    };

    plugins = lib.mkOption {
      type = lib.types.listOf lib.types.path;
      default = [ ];
      example = lib.literalExpression ''[ "''${my-rules}/share/java/rules.jar" ]'';
      description = "Paths to jars with extra rule sets (`--plugins`).";
    };
  };

  config = lib.mkIf cfg.enable {
    settings.formatter.detekt = {
      options =
        lib.optional (cfg.buildUponDefaultConfig) "--build-upon-default-config"
        ++ lib.optional (cfg.configFile != null) "--config"
        ++ lib.optional (cfg.configFile != null) "${cfg.configFile}"
        ++ lib.optionals (cfg.plugins != [ ]) [
          "--plugins"
          (lib.concatStringsSep separator cfg.plugins)
        ];

      command = pkgs.writeShellApplication {
        name = "detekt-wrapper";
        text = ''
          # detekt takes the files as one value: `--input "a,b,c"` (detekt 1) or `--input "a:b:c"` (detekt 2).
          # To build that value, we first skip all options passed to the wrapper and add them manually later.
          skipN="${toString (builtins.length config.settings.formatter.detekt.options)}"
          shift "$skipN"

          files=$(
            IFS='${separator}'
            printf '%s' "$*"
          )

          exec ${lib.getExe cfg.package} \
              ${lib.escapeShellArgs config.settings.formatter.detekt.options} \
              --input "$files"
        '';
      };
    };
  };
}
