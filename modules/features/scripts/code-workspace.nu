let file = $".(pwd | path basename).code-workspace"

if ($file | path exists) {
  print $"($file) already exists."
} else {
  { folders: [] } | to json --indent 4 | save $file
}
