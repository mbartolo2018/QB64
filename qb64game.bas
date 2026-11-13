CLS
SCREEN _NEWIMAGE(800, 600, 32)
_TITLE "My game by: Mark Bartolomeo"

' colors
DIM sky AS LONG
DIM grass AS LONG

sky = _RGB(100, 180, 255)
grass = _RGB(50, 180, 60)

' Draw background
CLS

LINE (0, 0)-(800, 600), sky, BF

' Draw ground
LINE (0, 500)-(800, 600), grass, BF

' Game loop
DO
    _LIMIT 60
    _DISPLAY
LOOP UNTIL _KEYDOWN(27)

SYSTEM
END

