{
  lib,
  config,
  mkFormatterModule,
  pkgs,
  ...
}:
let
  cfg = config.programs.sort;
in
{
  meta.maintainers = [ "MasterEvarior" ];

  imports = [
    (mkFormatterModule {
      name = "sort";
      package = "coreutils";
      includes = [ "*.txt" ];
    })
  ];

  options.programs.sort = {
    ignoreCase = lib.mkOption {
      description = "Fold lower case to upper case characters";
      example = true;
      default = false;
      type = lib.types.bool;
    };
    ignoreLeadingBlanks = lib.mkOption {
      description = "Ignore leading blanks when finding sort keys in each line";
      example = true;
      default = false;
      type = lib.types.bool;
    };
    reverse = lib.mkOption {
      description = "Reverse the result of comparisons";
      example = true;
      default = false;
      type = lib.types.bool;
    };
    mode = lib.mkOption {
      description = "";
      default = "dictionary-order";
      example = "dictionary-order";
      type = lib.types.enum [
        "dictionary-order"
        "general-numeric-sort"
        "month-sort"
        "human-numeric-sort"
        "numeric-sort"
        "random-sort"
      ];
    };
  };

  config = lib.mkIf cfg.enable {
    # sort can not format in-place by itself
    settings.formatter.sort.command = pkgs.writeShellApplication {
      name = "sort-wrapper";
      text =
        let
          sort =
            lib.getExe' cfg.package "sort "
            + "--${cfg.mode}"
            + lib.optionalString cfg.ignoreLeadingBlanks " --ignore-leading-blanks"
            + lib.optionalString cfg.ignoreCase " --ignore-case"
            + lib.optionalString cfg.reverse " --reverse";
        in
        ''
          for file in "$@"; do
            formatted=$(${sort} "$file")
            original=$(<"$file")
            if [[ "$formatted" != "$original" ]]; then
              echo "$formatted" >"$file"
            fi
          done
        '';
    };
  };
}
