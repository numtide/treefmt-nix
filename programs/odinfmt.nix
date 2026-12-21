{
  config,
  lib,
  mkFormatterModule,
  pkgs,
  ...
}:
let
  cfg = config.programs.odinfmt;
in
{
  meta.maintainers = [ ];

  imports = [
    (mkFormatterModule {
      name = "odinfmt";
      package = "ols";
      mainProgram = "odinfmt";
      includes = [
        "*.odin"
      ];
    })
  ];

  config = lib.mkIf cfg.enable {
    settings.formatter.odinfmt = {
      # odinfmt doesn't support multiple file targets
      # https://github.com/DanielGavin/ols/issues/1585
      command = pkgs.writeShellApplication {
        name = "odinfmt-wrapper";
        runtimeInputs = [ pkgs.diffutils ];
        text = ''
          odinfmt=${cfg.package}/bin/odinfmt
          for file in "$@"; do
            # `-w` rewrites the file even if it is already formatted.
            # Don't write the printed output ourselves: on a syntax error,
            # odinfmt prints nothing and exits zero unless `-w` is used.
            if ! "$odinfmt" "$file" 2>/dev/null | cmp -s - "$file"; then
              "$odinfmt" -w "$file"
            fi
          done
        '';
      };
    };
  };
}
