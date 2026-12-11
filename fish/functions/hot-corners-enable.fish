function hot-corners-enable
  defaults write com.apple.dock "wvous-bl-corner" -int 3
  defaults write com.apple.dock "wvous-bl-modifier" -int 0
  defaults write com.apple.dock "wvous-br-corner" -int 0
  defaults write com.apple.dock "wvous-br-modifier" -int 1048576
  defaults write com.apple.dock "wvous-tl-corner" -int 2
  defaults write com.apple.dock "wvous-tl-modifier" -int 0
  defaults write com.apple.dock "wvous-tr-corner" -int 4
  defaults write com.apple.dock "wvous-tr-modifier" -int 0
  killall Dock
end
