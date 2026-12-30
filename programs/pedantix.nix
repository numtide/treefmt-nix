{
  lib,
  pkgs,
  config,
  mkFormatterModule,
  ...
}:
let
  cfg = config.programs.pedantix;
  configFormat = pkgs.formats.toml { };
in
{
  meta.maintainers = [ ];

  imports = [
    (mkFormatterModule {
      name = "pedantix";
      includes = [ "*.nix" ];
    })
  ];

  options.programs.pedantix.settings = lib.mkOption {
    description = ''
      Configuration to generate `pedantix.toml` with. When set, it replaces any
      `pedantix.toml` in the project.

      See <https://swarsel.github.io/pedantix/configuration.html> for the
      supported values.
    '';
    type = configFormat.type;
    default = { };
    example = {
      preset = "nixos-module";
      attrs.flatten = true;
      lets.sort = true;
    };
  };

  config = lib.mkIf cfg.enable {
    # pedantix looks up its base formatter on PATH: nixfmt by default, or
    # another one depending on its configuration.
    programs.pedantix.finalPackage = pkgs.writeShellApplication {
      name = "pedantix";
      runtimeInputs = [
        cfg.package
        config.programs.alejandra.package
        config.programs.nixfmt.package
        config.programs.nixpkgs-fmt.package
      ];
      text = ''exec pedantix "$@"'';
    };

    settings.formatter.pedantix.options = lib.optionals (cfg.settings != { }) [
      "--config"
      (toString (configFormat.generate "pedantix.toml" cfg.settings))
    ];
  };
}
