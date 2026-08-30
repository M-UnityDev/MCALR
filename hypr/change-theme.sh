#!/usr/bin/env bash
POSITIONAL_ARGS=()
	case $1 in
		-c)
			case $2 in
				r)
					RGBColor="FF0000"
					ColorName="Red"
					;;
                g)
					RGBColor="00FF00"
					ColorName="Green"
                    ;;
                b)
					RGBColor="0000FF"
					ColorName="Blue"
                    ;;
                w)
					RGBColor="FFFFFF"
					ColorName="White"
                    ;;
				esac
				;;
		-*|--*)
			echo "Unknown option $1"
			exit 1
			;;
	esac
set -- "${POSITIONAL_ARGS[@]}"

KittyConfig="$XDG_DATA_HOME/MCALR/thm/Kitty$ColorName.conf"
ColorConfig="$XDG_DATA_HOME/MCALR/thm/Color$ColorName.css"
RofiConfig="$XDG_DATA_HOME/MCALR/thm/Rofi$ColorName.rasi"
MakoConfig="$XDG_DATA_HOME/MCALR/thm/Mako$ColorName"
HyprPaperConfig="$XDG_DATA_HOME/MCALR/thm/HyprPaper$ColorName.conf"
HyprConfig="$XDG_DATA_HOME/MCALR/thm/Hypr$ColorName.lua"
HyprLockConfig="$XDG_DATA_HOME/MCALR/thm/HyprLock$ColorName.conf"
HyprCursorConfig="$XDG_DATA_HOME/MCALR/thm/HyprCursor$ColorName.lua"
CursorTheme="Bibata-Original-$ColorName"
Wall="$XDG_DATA_HOME/MCALR/spr/Wall$ColorName.png"
Logo="$XDG_DATA_HOME/MCALR/spr/Logo$ColorName.png"

ln -sf $HyprPaperConfig $XDG_CONFIG_HOME/.config/hypr/hyprpaper.conf
ln -sf $HyprConfig $XDG_DATA_HOME/MCALR/thm/cur/HyprCurrent.lua
ln -sf $HyprLockConfig $XDG_DATA_HOME/MCALR/thm/cur/HyprLockCurrent.conf
ln -sf $HyprCursorConfig $XDG_DATA_HOME/MCALR/thm/cur/HyprCursorCurrent.lua
hyprctl setcursor $CursorTheme 24 > /dev/null
hyprctl hyprpaper wallpaper ,$Wall > /dev/null
killall openrgb
openrgb --noautoconnect --color $RGBColor &
ln -sf $Logo $XDG_DATA_HOME/MCALR/spr/cur/LogoCurrent.png
ln -sf $KittyConfig $XDG_DATA_HOME/MCALR/thm/cur/KittyCurrent.conf
ln -sf $ColorConfig $XDG_DATA_HOME/MCALR/thm/cur/ColorCurrent.css
ln -f $RofiConfig $XDG_DATA_HOME/MCALR/thm/cur/RofiCurrent.rasinc
ln -f $MakoConfig $XDG_DATA_HOME/MCALR/thm/cur/MakoCurrent
killall waybar
killall mako
notify-send $ColorName
exec waybar &
