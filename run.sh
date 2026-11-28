#!/bin/bash
cd "$(dirname "$(readlink -f "$0")")"
####my cool and essential thingyssss
sudo pacman -S --disable-download-timeout git
sudo pacman -S --disable-download-timeoutalacritty
sudo pacman -S --disable-download-timeoutyay
sudo pacman -S --disable-download-timeoutnano
sudo pacman -S --disable-download-timeout hyprpaper
sudo pacman -S --disable-download-timeout xdg-user-dirs
sudo pacman -S --disable-download-timeout fastfetch
sudo pacman -S --disable-download-timeout yay

yay -S --disable-download-timeout sherlock-launcher-bin
sudo pacman -S --disable-download-timeout nwg-look papirus-icon-theme

####folders
xdg-user-dirs-update

####libraries

sudo pacman -S --disable-download-timeout flatpak
sudo pacman -S --disable-download-timeout waybar
sudo pacman -S --disable-download-timeout swaync
sudo pacman -S --disable-download-timeout hyprshot
sudi pacman -S --disable-download-timeout xdg-user-dirs
sudo pacman -S --disable-download-timeout hyprcursor
sudo pacman -S --disable-download-timeout xdg-desktop-portal-hyprland
sudo pacman -S --disable-download-timeout quickshell
sudo pacman -S --disable-download-timeout network-manager-applet
sudo pacman -S --disable-download-timeout upower
sudo pacman -S --disable-download-timeout btop network-manager-applet blueman pipeware playerctl pamixer

cd ~
sudo pacman -S --needed git base-devel
git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si
cd ~
####wallpaper

xdg-user-dirs
cp -r background ~/Pictures


rm -rf ~/.config/waybar
rm -rf ~/.config/quickshell
cp -r quickshell ~/.config/quickshell

#hypr
rm -rf ~/.config/hypr
cp -r hypr ~/.config/hypr

#gtk
rm -rf ~/.config/gtk-3.0
cp -r hypr ~/.config/gtk-3.0
####fonts

##nerd fonts
sudo pacman -S --disable-download-timeout nerd-fonts

####configssss

#terminal
cd ~
git clone https://github.com/AdityaMalik7/alacritty-config.git
cd alacritty-config

mkdir -p ~/.config/alacritty
cp alacritty.toml ~/.config/alacritty/

curl -sS https://starship.rs/install.sh | sh

echo 'eval "$(starship init bash)"' >> ~/.bashrc

starship preset nerd-font-symbols > ~/.config/starship.toml
sudo pacman -S --disable-download-timeout reflector
sudo reflector --country Mexico,United_States --protocol https --latest 20 --sort rate --save /etc/pacman.d/mirrorlist
####apps
sudo pacman -S --disable-download-timeout discord
sudo pacman -S --disable-download-timeout blender
sudo pacman -S --disable-download-timeout nemo
flatpak install flathub app.zen_browser.zen

####end

sudo pacman -Syu --disable-download-timeout 
yay -Syu
