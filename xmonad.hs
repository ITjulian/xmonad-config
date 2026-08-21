import XMonad
import XMonad.Util.EZConfig
import XMonad.Util.SpawnOnce
import XMonad.Layout.Spacing

myStartupHook :: X ()
myStartupHook = do
    spawnOnce "picom"
    spawnOnce "xmobar ~/.config/xmobar/xmobarrc"
    spawnOnce "feh --bg-fill ~/Pictures/wallpaper.jpg"

myLayout =
    spacingRaw True (Border 12 12 12 12) True (Border 12 12 12 12) True
    $ Tall 1 (3/100) (1/2)

main :: IO ()
main = xmonad $ def
    { modMask = mod4Mask
    , terminal = "xfce4-terminal"
    , startupHook = myStartupHook

    -- Fensterrahmen
    , focusedBorderColor = "#9b59b6"
    , normalBorderColor = "#222222"
    , borderWidth = 3

    -- Layout
    , layoutHook = myLayout
    }
    `additionalKeysP`
    [ ("M-<Return>", spawn "xfce4-terminal")
    , ("M-p", spawn "dmenu_run")
    , ("M-S-c", kill)
    ]
