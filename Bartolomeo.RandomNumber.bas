'=================================================
'PROGRAM: Random Number Guessing Program
'PURPOSE: guess random number
'AUTHOR: Mark Bartolomeo
'DATE: 11-14-2026
'=================================================

CLS

DIM attempts AS INTEGER
DIM playerGuess AS INTEGER
DIM hiddenNum AS INTEGER
attempts = 0

RANDOMIZE TIMER
hiddenNum = INT(RND * 10) + 1 'random number between 1-10

DO
    attempts = attempts + 1
    PRINT hiddenNum;
    PRINT attempts;
    INPUT "what number am I thinking", playerGuess 'user will attempt to guess correct

    IF playerGuess = hiddenNum THEN
        PRINT "correct"; hiddenNum
    ELSE
        PRINT "incorrect"

    END IF
LOOP UNTIL playerGuess = hiddenNum
END

