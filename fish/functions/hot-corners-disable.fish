function hot-corners-disable
  defaults write com.apple.dock "wvous-bl-corner" -int 0
  defaults write com.apple.dock "wvous-bl-modifier" -int 0
  defaults write com.apple.dock "wvous-br-corner" -int 0
  defaults write com.apple.dock "wvous-br-modifier" -int 0
  defaults write com.apple.dock "wvous-tl-corner" -int 0
  defaults write com.apple.dock "wvous-tl-modifier" -int 0
  defaults write com.apple.dock "wvous-tr-corner" -int 0
  defaults write com.apple.dock "wvous-tr-modifier" -int 0
  killall Dock
end
