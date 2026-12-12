'================
'PROGRAM: Textbased Adventure Game
'PURPOSE: Videogame
'AUTHOR: Mark Bartolomeo
'Date: 12-06-2026
'=================

SCREEN 13
COLOR 12, 1
DIM Player AS STRING
DIM PlayerHealth AS INTEGER
DIM Coin AS INTEGER


DIM Encounter AS INTEGER
DIM Pause AS STRING
DIM PlayerDamage AS INTEGER
DIM EnemyDamage AS INTEGER
DIM BattleChoice AS INTEGER
DIM Choice AS INTEGER

DIM MonsterHealth AS INTEGER


'locates position on screen rows and columns of brick pattern for title screen

PRINT "================================================"
PRINT "WELCOME TO THE LAND OF MIDDLE EARTH"
PRINT "================================================"
'LINE (20, 100)-(300, 200), 12, BF
'add color
'LINE (100, 100)-(600, 440), 12, B
PRINT
INPUT "Enter hero alias ", Player
PRINT
CLS
PRINT "Welcome... ", Player, "it is time for your adventure into the old Dungeons deep into the Misty Mountains..."
PRINT "As you apporach the enterance of the ancient dungeons... "
PRINT "You enter..."
PRINT
'initialize player HP
PlayerHealth = 100
Coin = 10
MonsterHealth = 50

'DO WHILE PlayerHealth > 0 AND MonsterHealth > 0
'INPUT "Do you wish to attack?", BattleChoice

'IF BattleChoice = 1 THEN
'EnemyDamage = INT(RND * 10) + 5
'MonsterHealth = MonsterHealth - EnemyDamage
'PRINT MonsterHealth; "MONSTERHEALTH"
'PRINT Player; "dealt"; EnemyDamage
'END IF
'LOOP


DO

    PRINT "============"
    PRINT "(1) Explore"
    PRINT "(2) Check Stats"
    PRINT "(3) Rest"
    PRINT "(4) search area"
    PRINT "(5) attack "
    PRINT "(0) Quit"
    IF PlayerHealth > 100 THEN
        PlayerHealth = 100
    END IF

    INPUT "Select an option: ", Choice

    IF Choice = 1 THEN
        PlayerHealth = PlayerHealth - 5
        Encounter = INT(RND * 9) + 1

        SELECT CASE Encounter

            CASE 1
                PRINT "A goblin attacks!"
                DO WHILE PlayerHealth > 0 AND MonsterHealth > 0
                    INPUT "Do you wish to attack?", BattleChoice

                    IF BattleChoice = 1 THEN
                        EnemyDamage = INT(RND * 10) + 5
                        MonsterHealth = MonsterHealth - EnemyDamage
                        PRINT MonsterHealth; "MONSTERHEALTH"
                        PRINT Player; "dealt"; EnemyDamage
                    END IF
                LOOP

            CASE 2
                PRINT
                PRINT "A Skeleton attacks!"
                PRINT "You lose 5 health points!"
                PlayerHealth = PlayerHealth - 5
                PRINT Player, " walks down dark narrow hallway..."
                DO WHILE PlayerHealth > 0 AND MonsterHealth > 0
                    INPUT "Do you wish to attack?", BattleChoice

                    IF BattleChoice = 1 THEN
                        EnemyDamage = INT(RND * 10) + 5
                        MonsterHealth = MonsterHealth - EnemyDamage
                        PRINT MonsterHealth; "MONSTERHEALTH"
                        PRINT Player; "dealt"; EnemyDamage
                        Coin = Coin + 5
                        PRINT "you have found a chest with 5 gold coins"
                    END IF
                LOOP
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
                PlayerHealth = PlayerHealth + 10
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
    ELSEIF Choice = 4 THEN
        PRINT "searhing area..."
        RANDOMIZE TIMER
        Coin = INT(RND * 5) + 1
    ELSEIF Choice = 5 THEN
        DO WHILE PlayerHealth > 0 AND MonsterHealth > 0
            INPUT "Do you wish to attack?", BattleChoice

            IF BattleChoice = 1 THEN
                EnemyDamage = INT(RND * 10) + 5
                MonsterHealth = MonsterHealth - EnemyDamage
                PRINT MonsterHealth; "MONSTERHEALTH"
                PRINT Player; "dealt"; EnemyDamage
            END IF
        LOOP


    ELSEIF Choice = 0 THEN
        PRINT
        PRINT "Leaving cave..."
    ELSE
        PRINT
        PRINT "Invalid option! Select again..."
        PRINT

        IF Choice <> 0 AND PlayerHealth > 0 THEN
            PRINT
            PRINT "Press Enter to continue..."
            INPUT " ", Pause$
        END IF
        IF PlayerHealth <= 0 THEN
            PRINT Player; " has fallen..."
        END IF



    END IF

    'this will be two conitions to end the game loop
LOOP UNTIL Choice = 0 OR PlayerHealth <= 0
PRINT
PRINT
PRINT "GAME OVER"
PRINT
PRINT

END









