{ lib, mkFormatterModule, ... }:
{
  meta.maintainers = [
    "NixOS/nixpkgs-ci"
    "katexochen"
  ];
  meta.brokenPlatforms = lib.platforms.darwin;

  imports = [
    (mkFormatterModule {
      name = "zizmor";
      includes = [
        ".github/workflows/*.yml"
        ".github/workflows/*.yaml"
        ".github/actions/**/*.yml"
        ".github/actions/**/*.yaml"
        ".github/dependabot.yml"
        ".github/dependabot.yaml"
        ".pre-commit-config.yaml"
        ".pre-commit-hooks.yaml"
      ];
    })
  ];
}
