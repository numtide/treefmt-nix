{
  lib,
  pkgs,
  config,
  mkFormatterModule,
  ...
}:
let
  cfg = config.programs.dune;
in
{
  meta.maintainers = [ "shunueda" ];

  imports = [
    (mkFormatterModule {
      name = "dune";
      includes = [
        "dune"
        "*/dune"
        "dune-project"
        "*/dune-project"
        "dune-workspace"
        "*/dune-workspace"
      ];
    })
  ];

  config = lib.mkIf cfg.enable {
    # `dune format-dune-file` accepts a single file and prints the result to stdout
    settings.formatter.dune.command = pkgs.writeShellApplication {
      name = "dune-wrapper";
      text = ''
        build_dir=$(mktemp -d)
        trap 'rm -rf "$build_dir"' EXIT

        for file in "$@"; do
          formatted=$(${lib.getExe cfg.package} format-dune-file --no-print-directory --build-dir "$build_dir" "$file")
          original=$(<"$file")
          if [[ "$formatted" != "$original" ]]; then
            echo "$formatted" >"$file"
          fi
        done
      '';
    };
  };
}
