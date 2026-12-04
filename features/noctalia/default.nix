{inputs, ...}: let
  # Noctalia v5 uses TOML. This replaces the old v4 settings.json.
  noctaliaSettings =
    builtins.fromTOML (builtins.readFile ./settings.toml);
in {
  imports = [
    inputs.noctalia.homeModules.default
  ];

  programs.noctalia = {
    enable = true;
    settings = noctaliaSettings;
  };
}
