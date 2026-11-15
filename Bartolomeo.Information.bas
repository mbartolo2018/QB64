CLS
'==================================================================
' PROGRAM: Personal Infromation Program:
' PURPOSE: Gather User Input and display user information
' AUTHOR: Mark Bartolomeo
' DATE: November 13, 2026
'==================================================================

DIM userFirstName AS STRING
DIM userLastName AS STRING
DIM userAge AS INTEGER
DIM favoriteGame AS STRING

PRINT "======================="
PRINT " USER INFOMATION"
PRINT "======================="

PRINT "What is your first name "
INPUT userFirstName
'PRINT userFirstName
IF userFirstName = "mark" THEN
    PRINT "hello "; userFirstName; " you must be cool"
ELSEIF userFirstName = "mikey" THEN
    PRINT "Hey there bibby"
ELSE
    'PRINT userFirstName
    PRINT "Hello "; userFirstName; " it is great to meet you"
END IF

PRINT "What is your last name..."
INPUT userLastName
'PRINT userLastName

PRINT "What is your age? "
INPUT userAge
'PRINT userAge
IF userAge = 26 THEN
    PRINT "your age is "; userAge; " and are the same age as the person who made this"
ELSEIF userAge <= 26 THEN
    PRINT " access granted you are"; userAge; " years old"
ELSEIF userAge >= 30 THEN
    PRINT "invalid age"
ELSE
    ' PRINT userAge
END IF
'PRINT userAge

PRINT "what is your favorite retro video game "
INPUT favoriteGame
IF favoriteGame = "doom" THEN
    PRINT "doom is the creators favorite game "
ELSEIF favoriteGame = "quake" THEN
    PRINT " quake is the creators favorite game "
END IF
'PRINT favoriteGame

PRINT "Your name is ", userFirstName, "and you are ", userAge; " and your favorite game is ", favoriteGame

END




