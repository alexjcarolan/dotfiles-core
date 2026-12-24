{
  flake.modules.darwin.core =
    { config, pkgs, ... }:
    let
      user = config.system.primaryUser;
      avatar = pkgs.fetchurl {
        name = "avatar.jpg";
        url = "https://avatars.githubusercontent.com/u/56630980";
        hash = "sha256-1Q4yBaGytfkgsjZqxb8CC5YCm5R/4caVEcyYU2PW0c8=";
      };
    in
    {
      # Required: User picture is stored as image data in the user record so set it through dsimport.
      system.activationScripts.postActivation.text = ''
        if ! dscl . -read /Users/${user} JPEGPhoto 2>/dev/null | tail -n +2 | xxd -r -p | cmp -s - ${avatar}; then
          dscl . -delete /Users/${user} JPEGPhoto 2>/dev/null || true
          dscl . -delete /Users/${user} Picture 2>/dev/null || true
          avatar=$(mktemp)
          printf '0x0A 0x5C 0x3A 0x2C dsRecTypeStandard:Users 2 dsAttrTypeStandard:RecordName externalbinary:dsAttrTypeStandard:JPEGPhoto\n%s:%s\n' \
            ${user} ${avatar} > "$avatar"
          dsimport "$avatar" /Local/Default M
          rm "$avatar"

          # Required: FileVault shows the user picture from the preboot volume before the data volume is unlocked.
          diskutil apfs updatePreboot / > /dev/null
        fi
      '';
    };
}
