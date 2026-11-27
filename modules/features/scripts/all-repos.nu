def find-git-repos [dir: string]: nothing -> list<string> {
  if ($dir | path join ".git" | path type) == "dir" { return [$dir] }
  ls $dir | where type == "dir" | get name | each {|subdir| find-git-repos $subdir } | flatten
}

let links = ".all"

mkdir $links
ls --all $links | where type == "symlink" | each {|link| rm $link.name } | ignore
"*" | save --force ($links | path join ".fdignore")

for repo in (find-git-repos "." | where { str contains "/" }) {
  ^ln -sfn (".." | path join $repo) ($links | path join ($repo | path basename))
}
