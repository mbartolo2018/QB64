'================
'PROGRAM: Textbased Adventure Game
'PURPOSE: Videogame
'AUTHOR: Mark Bartolomeo
'Date: 12-06-2026
'=================

SCREEN 9
COLOR 12, 1
DIM Player AS STRING
DIM PlayerHealth AS INTEGER
DIM Coin AS INTEGER
DIM Beer AS INTEGER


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
PRINT "Welcome... ", Player, "it is time for your adventure into the old Dungeons deep into.."
PRINT " the Misty Mountains..."
PRINT "As you apporach the enterance of the ancient dungeons... "
PRINT "You enter..."
PRINT
'initialize player HP
PlayerHealth = 100
Coin = 10
MonsterHealth = 50
Beer = 1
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
    PRINT "(3) Heal"
    PRINT "(4) Search area"
    PRINT "(5) Attack"
    ' PRINT "(5) attack "
    PRINT "(0) Quit"

    IF PlayerHealth > 100 THEN
        PlayerHealth = 100
    END IF

    INPUT "Select an option: ", Choice

    IF Choice = 1 THEN
        PlayerHealth = PlayerHealth - 5
        Encounter = INT(RND * 13) + 1

        SELECT CASE Encounter

            CASE 1
                MonsterHealth = 50

                PRINT "A goblin attacks!!!!!"
                PlayerHealth = PlayerHealth - 5

                DO WHILE PlayerHealth > 0 AND MonsterHealth > 0
                    INPUT "Do you wish to attack?", BattleChoice

                    IF BattleChoice = 1 THEN
                        EnemyDamage = INT(RND * 10) + 5
                        MonsterHealth = MonsterHealth - EnemyDamage
                        PRINT MonsterHealth; "MONSTERHEALTH"
                        PRINT Player; "dealt"; EnemyDamage
                    END IF
                LOOP
                Coin = Coin + 5
                PRINT "you found 5 gold coins..."


            CASE 2
                MonsterHealth = 50
                PRINT
                PRINT "A Skeleton attacks!"
                PRINT "You lose 5 health points!"
                PlayerHealth = PlayerHealth - 5
                DO WHILE PlayerHealth > 0 AND MonsterHealth > 0
                    INPUT "Do you wish to attack?", BattleChoice

                    IF BattleChoice = 1 THEN
                        EnemyDamage = INT(RND * 10) + 5
                        MonsterHealth = MonsterHealth - EnemyDamage
                        PRINT MonsterHealth; "MONSTERHEALTH"
                        PRINT Player; "dealt"; EnemyDamage
                    END IF
                LOOP
                Coin = Coin + 5
                PRINT "you have found a chest with 5 gold coins..."

            CASE 3
                PRINT
                PRINT Player, " walks down dark narrow hallway..."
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
                PRINT
                PRINT "found a trapped chest..."
                PlayerHealth = PlayerHealth - 5
            CASE 7
                PRINT
                PRINT "found a... Beer"
                Beer = Beer + 1

            CASE 8
                PRINT
                PRINT "found a... Beer"
                Beer = Beer + 1
            CASE 9
                PRINT
                PRINT "found a... apple"
                PlayerHealth = PlayerHealth + 10
            CASE 10
                PRINT
                PRINT "found a chest... its empty"
            CASE 11
                PRINT
                PRINT "zomboid attacks"
                PlayerHealth = PlayerHealth - 10
                PRINT "add more shit"
            CASE 12
                PRINT
                PRINT "add more shit 12"
            CASE 13
                PRINT
                PRINT "stumpled onto a Key"
                'Add items
                'inventory system up to 4 items
                'add iron sword
                'add bronze sword
                'add obsidian sword



        END SELECT

    ELSEIF Choice = 2 THEN
        CLS
        PRINT "==============="
        PRINT "STATUS"
        PRINT "Player name: "; Player
        PRINT "Health: "; PlayerHealth
        PRINT "Beers left: "; Beer
        PRINT "Gold Coins: "; Coin
        PRINT "==============="


    ELSEIF Choice = 3 THEN
        'DATE MODIFIED: 12-16-2026
        'Validate how many beers carried by player.
        'changed coins to beers as healing item makes more sense...
        '
        'DATE MODIFIED: 12-12-2026
        ' PlayerHealth = PlayerHealth + 10
        'PRINT "Healing spell + 10 HP..."
        'PRINT Health



        'will cost 1 beer to heal player
        'healing will be limited
        'check how many beers are in inventory
        IF Beer = 1 THEN
            Beer = Beer - 1
            PlayerHealth = PlayerHealth + 10
        ELSEIF Beer = 1 THEN
            ' PlayerHealth = PlayerHealth + 10
            PRINT "Healing "; Player

            'beer heals the player
            'beer is 10 health points
            Beer = Beer - 1
            '  IF Beer = 0 THEN
            '   PRINT "not enough beer to heal..."
            ' END IF
        ELSE
            Beer = 0
            PRINT "Not enough beer to heal..."
        END IF

    ELSEIF Choice = 4 THEN
        PRINT "searhing area..."
        RANDOMIZE TIMER
        Coin = INT(RND * 4) + 1
    ELSEIF Choice = 5 THEN
        PRINT "Goblin Attacks"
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









