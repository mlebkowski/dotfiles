function git-branch-remove-interactive
  git branch --list | grep -v 'main$' | grep -v "wip/" | gum choose --no-limit | xargs git branch -D
end
