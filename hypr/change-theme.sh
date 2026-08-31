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

killall openrgb
openrgb --noautoconnect --color $RGBColor &

KittyConfig="/thm/Kitty$ColorName.conf"
ColorConfig="/thm/Color$ColorName.css"
RofiConfig="/thm/Rofi$ColorName.rasi"
MakoConfig="/thm/Mako$ColorName"
HyprPaperConfig="/thm/HyprPaper$ColorName.conf"
HyprConfig="/thm/Hypr$ColorName.lua"
HyprLockConfig="/thm/HyprLock$ColorName.conf"
HyprCursorConfig="/thm/HyprCursor$ColorName.lua"
CursorTheme="Bibata-Original-$ColorName"
Wall="/spr/Wall$ColorName.png"
Logo="/spr/Logo$ColorName.png"

MCALRDirectory=$XDG_DATA_HOME/MCALR
ln -sf $MCALRDirectory/$HyprPaperConfig $XDG_CONFIG_HOME/hypr/hyprpaper.conf
ln -sf $MCALRDirectory/$HyprConfig $MCALRDirectory/thm/cur/HyprCurrent.lua
ln -sf $MCALRDirectory/$HyprLockConfig $MCALRDirectory/thm/cur/HyprLockCurrent.conf
ln -sf $MCALRDirectory/$HyprCursorConfig $MCALRDirectory/thm/cur/HyprCursorCurrent.lua
hyprctl setcursor $CursorTheme 24 > /dev/null
hyprctl hyprpaper wallpaper ,$MCALRDirectory/$Wall > /dev/null
ln -sf $MCALRDirectory/$Logo $MCALRDirectory/spr/cur/LogoCurrent.png
ln -sf $MCALRDirectory/$KittyConfig $MCALRDirectory/thm/cur/KittyCurrent.conf
ln -sf $MCALRDirectory/$ColorConfig $MCALRDirectory/thm/cur/ColorCurrent.css
ln -sf $MCALRDirectory/$RofiConfig $MCALRDirectory/thm/cur/RofiCurrent.rasinc
ln -sf $MCALRDirectory/$MakoConfig $MCALRDirectory/thm/cur/MakoCurrent
killall waybar
killall mako
notify-send $ColorName
exec waybar &
