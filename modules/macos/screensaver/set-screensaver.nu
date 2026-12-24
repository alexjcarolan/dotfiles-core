def set-idle [url: string, content: record]: record -> record {
  let scope = $in
  let current = try { $scope.Idle.Content.Choices.0.Configuration | from plist | get module.relative }
  if $current == $url { return $scope }
  $scope | update Idle.Content $content | update Idle.LastSet (date now)
}

def update-scopes [transform: closure]: any -> any {
  let value = $in
  if ($value | describe --detailed).type != "record" { return $value }
  if "Idle" in $value { return ($value | do $transform) }
  $value | items {|key, child| {($key): ($child | update-scopes $transform)} } | into record
}

def main [module: path] {
  let store = $env.HOME | path join "Library/Application Support/com.apple.wallpaper/Store/Index.plist"
  let url = $"file://($module | url encode)"
  let content = {
    Choices: [{
      Provider: "com.apple.wallpaper.choice.screen-saver"
      Configuration: ({module: {relative: $url}} | to plist --binary)
      Files: []
    }]
    EncodedOptionValues: "$null"
    Shuffle: "$null"
  }

  let current = open $store
  let updated = $current | update-scopes { set-idle $url $content }
  if $updated == $current { return }

  cp $store $"($store).bak"
  $updated | to plist --binary | save --raw --force $"($store).tmp"
  mv --force $"($store).tmp" $store

  # Required: WallpaperAgent keeps the store in memory so restart it to reload.
  ^/usr/bin/killall WallpaperAgent | complete | ignore
  print $"screen saver set to ($module)"
}
