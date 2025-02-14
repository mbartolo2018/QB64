start0:
INPUT "enter a number", num1
IF num1 < 2 THEN
    PRINT "number is less than 2"
ELSE
    PRINT "number is greater than or equal to 2"
END IF
PRINT
PRINT


DO
    INPUT "Enter the first number: ", A
    INPUT "Enter the second number: ", B
    INPUT "Enter another number:", C


    PRINT "The answer is: "; A * B + C

    INPUT "Would you like to do it again (y/n)? ", Answer$
LOOP WHILE Answer$ = "y"
IF Answer$ = "n" THEN
    GOTO a
END IF

a:
count = count + 10000
INPUT "C:\", c$
CLS
INPUT "Enter 4 Digit Pin...", pin4
SELECT CASE pin4
    CASE pin4
END SELECT
IF 1001 = pin4 THEN
    GOTO start1
END IF
IF pin4 = RND THEN
    GOTO start0
ELSE
    GOTO start1
END IF
start1:
PRINT "hello mark"
