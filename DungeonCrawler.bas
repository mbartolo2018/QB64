'================
'PROGRAM: Textbased Adventure Game
'PURPOSE: Videogame
'AUTHOR: Mark Bartolomeo
'Date: 12-06-2026
'=================

SCREEN 12
COLOR 12, 5
DIM Player AS STRING
DIM Health AS INTEGER
DIM Score AS INTEGER
DIM Encounter AS INTEGER

PRINT "=================================================="
PRINT "WELCOME TO THE LAND OF MIDDLE EARTH"
PRINT "=================================================="
PRINT
INPUT "Enter player name alias ", Player
PRINT
PRINT "Welcome, ", Player, "it is time for your adventure into the old Dungeons deep in the Misty Mountains..."
PRINT "As you apporach the enterance of the ancient dungeons... "
PRINT "You enter..."
PRINT

Health = 100
Coin = 10

DO

    PRINT "+----+----+----+----+"
    PRINT "|####|####|####|####|"
    PRINT "+--+----+----+----+--+"
    PRINT "|##|####|####|####|##|"
    PRINT "+--+----+----+----+--+"
    PRINT "|####|####|####|####|"
    PRINT "+----+----+----+----+"
    PRINT "+----+----+----+----+"
    PRINT "|####|####|####|####|"
    PRINT "+--+----+----+----+--+"
    PRINT "|##|####|####|####|##|"
    PRINT "+--+----+----+----+--+"
    PRINT "|####|####|####|####|"
    PRINT "+----+----+----+----+"

    PRINT "Select your options: ", Player
    PRINT
    PRINT "(1) Explore"
    PRINT "(2) Check Stats"
    PRINT "(3) Rest"
    PRINT "(0) Quit"
    PRINT
    INPUT "Select an option: ", Choice
    IF Choice = 1 THEN
        Encounter = INT(RND * 6) + 1
        SELECT CASE Encounter

            CASE 1
                PRINT
                PRINT "A goblin attacks!"
                PRINT "You lose 10 health!"
                Health = Health - 10

            CASE 2
                PRINT
                PRINT Player, " walks down dark narrow hallway..."
                PRINT "you have found a chest with 5 gold coins"
                Coin = Coin + 5
                PRINT
                PRINT "A Skeleton attacks!"
                PRINT "You lose 5 health points!"
                Health = Health - 5

            CASE 3
                PRINT
                PRINT "The dungeon is quiet..."
                PRINT "Nothing happens."
            CASE 4
                PRINT
                PRINT "you keep walking..."
                PRINT "*spooky cave noises*"
            CASE 5
                PRINT
                PRINT "you found a chest with 10 gold coins"
                Coin = Coin + 10

            CASE 6
                PRINT "you found an trapped chest..."
                Health = Health - 5

        END SELECT

    ELSEIF Choice = 2 THEN
        PRINT
        PRINT "STATUS"
        PRINT "Player name "; Player
        PRINT "Health: "; Health
        PRINT "Gold Coins: "; Coin

    ELSEIF Choice = 3 THEN
        Health = Heatlth + 10
        PRINT "You are resting up..."
        '  PRINT Health

    ELSEIF Choice = 0 THEN
        PRINT
        PRINT "Leaving cave..."
    ELSE
        PRINT
        PRINT "Invalid option! Select again..."
        PRINT

        IF Choice <> 0 AND Health > 0 THEN
            PRINT
            PRINT "Press Enter to continue."
            INPUT "Select Enter", Pause$
        END IF



    END IF

    'this will be two conitions to end the game loop
LOOP UNTIL Choice = 0 OR Health <= 0
PRINT
PRINT
PRINT "GAME OVER"
PRINT
PRINT

END









