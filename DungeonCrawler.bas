'================
'PROGRAM: Textbased Adventure Game
'PURPOSE: Videogame
'AUTHOR: Mark Bartolomeo
'Date: 12-06-2026
'=================

SCREEN 1
COLOR 2, 0
DIM Player AS STRING
DIM PlayerHealth AS INTEGER
DIM Score AS INTEGER
DIM Encounter AS INTEGER
DIM Pause AS STRING
DIM PlayerDamage AS INTEGER
DIM EnemyDamage AS INTEGER
DIM battleChoice AS INTEGER
DIM Choice AS INTEGER


'locates position on screen
'LOCATE 3, 25
PRINT "================================================"
PRINT "WELCOME TO THE LAND OF MIDDLE EARTH"
PRINT "================================================"
'LINE (100, 100)-(300, 200), 12, BF
'adding color to my game
'LINE (100, 100)-(600, 440), 12, B
PRINT
INPUT "Enter hero alias ", Player
PRINT
PRINT "Welcome, ", Player, "it is time for your adventure into the old Dungeons deep into the Misty Mountains..."
PRINT "As you apporach the enterance of the ancient dungeons... "
PRINT "You enter..."
PRINT

Health = 100
Coin = 10


DO

    PRINT "============"
    PRINT "(1) Explore"
    PRINT "(2) Check Stats"
    PRINT "(3) Rest"
    PRINT "(0) Quit"
    PRINT
    INPUT "Select an option: ", Choice
    IF Choice = 1 THEN
        Encounter = INT(RND * 9) + 1
        SELECT CASE Encounter

            CASE 1

                ' PRINT "A goblin attacks!"
                ' PRINT "You lose 10 health!"
                ' Health = Health - 10

            CASE 2
                PRINT
                PRINT Player, " walks down dark narrow hallway..."
                PRINT "you have found a chest with 5 gold coins"
                Coin = Coin + 5
                PRINT "A Skeleton attacks!"
                PRINT "You lose 5 health points!"
                PlayerHealth = PlayerHealth - 5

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
                PRINT "found a chest with 10 gold coins"
                Coin = Coin + 10

            CASE 6
                PRINT "found a trapped chest..."
                PlayerHealth = PlayerHealth - 5
            CASE 7
                PRINT "found a... purple potion"
                PlayerHealth = PlayerHealth + 5
            CASE 8
                PRINT "found a... blue potion"
                PlayerHealth = PlayerHealth + 10
            CASE 9
                PRINT "found a... apple"
                PlayerHealth = PlayerHealth + 2
            CASE 10
                PRINT "found a chest... its empty"
                Coin = Coin + 0


        END SELECT

    ELSEIF Choice = 2 THEN
        CLS
        PRINT "==============="
        PRINT "STATUS"
        PRINT "Player name: "; Player
        PRINT "Health: "; PlayerHealth
        PRINT "Gold Coins: "; Coin
        PRINT "==============="


    ELSEIF Choice = 3 THEN
        PlayerHealth = PlayerHealth + 10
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
            PRINT "Press Enter to continue..."
            INPUT " ", Pause$
        END IF
        IF Health <= 0 THEN
            PRINT Player; " has fallen"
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









