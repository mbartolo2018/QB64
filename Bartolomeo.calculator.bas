'==============================================================================
'PROGRAM: Bartolomeo.calculator
'PURPOSE: add, subtract, divide, multiply and display all results to user
'AUTHOR: Mark Bartolomeo
'DATE: 11-14-2026
'==============================================================================
CLS
'declare veriables and properties of variables
DIM num1 AS INTEGER
DIM num2 AS INTEGER

DIM add AS SINGLE
DIM subtract AS SINGLE
DIM multi AS SINGLE
DIM division AS SINGLE

'user input
INPUT "enter number"; num1
INPUT " enter number"; num2

add = num1 + num2
' PRINT add

subtract = num1 - num2
'PRINT subtract

IF 0 <> num2 THEN
    division = num1 / num2
    PRINT division
ELSE
    PRINT "invalid input"
END IF

'display results
multi = num1 * num2
'  PRINT multi
PRINT "Your four results are"
PRINT "addition", add
PRINT "subtraction", subtract
PRINT "division", division
PRINT "multiplication", multi


END

