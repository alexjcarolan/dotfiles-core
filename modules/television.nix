{
  flake.modules.homeManager.core =
    { pkgs, ... }:
    let
      cable = pkgs.runCommand "television-cable" { } ''
        cp -r ${pkgs.television.src}/cable/unix $out
        chmod -R u+w $out
        substituteInPlace $out/git-repos.toml --replace-fail 'enter = "actions:cd"' 'ctrl-c = "actions:cd"'
      '';
    in
    {
      programs.television.enable = true;

      xdg.configFile."television/cable".source = cable;
    };
}
