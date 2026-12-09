#!/bin/sh
# Applies Rex GUI settings (appearance, tabs, sidebar). Quit Rex before running.
set -e
D=com.superlogical.rex

defaults write $D Workspace.appearance -string dark
defaults write $D Workspace.darkThemeID -string merino-dark
defaults write $D Workspace.lightThemeID -string merino-light
defaults write $D Workspace.interfaceStyle -string blendTheme
defaults write $D Workspace.appIcon -string default
defaults write $D Workspace.tabStyle -string vertical
defaults write $D Workspace.tabBarEdge -string top
defaults write $D Workspace.tabIconTintMode -string off
defaults write $D Workspace.sidebarPosition -string left
defaults write $D Workspace.sidebarCollapsed -bool false
defaults write $D Workspace.sidebarShowsActivity -bool false
defaults write $D Workspace.activityGrouping -string priority
defaults write $D rex.agents.names-sessions -bool false

mkdir -p "$HOME/.config/rex"
cp "$(dirname "$0")/init.lua" "$HOME/.config/rex/init.lua"
echo "Rex settings applied."
