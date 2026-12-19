{
  config,
  lib,
  mkFormatterModule,
  pkgs,
  ...
}:
let
  cfg = config.programs.roc;
  roc = lib.getExe cfg.package;
in
{
  meta = {
    maintainers = [ "SebastianStork" ];
    platforms = pkgs.roc.meta.platforms;
  };

  imports = [
    (mkFormatterModule {
      name = "roc";
      includes = [ "*.roc" ];
    })
  ];

  config = lib.mkIf cfg.enable {
    settings.formatter.roc.command = pkgs.writeShellApplication {
      name = "roc-formatter";
      text = ''
        # Older Roc releases call the formatter `format` instead of `fmt`.
        if ${roc} help fmt >/dev/null 2>&1; then
          subcommand=fmt
        else
          subcommand=format
        fi

        # Roc rewrites files even when they are already formatted.
        for file in "$@"; do
          if ! ${roc} "$subcommand" --check -- "$file" >/dev/null 2>&1; then
            ${roc} "$subcommand" -- "$file"
          fi
        done
      '';
    };
  };
}
