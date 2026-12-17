.MODEL SMALL
.STACK 100H
.DATA
CRLF DB 13,10,"$"
GAME_TITLE DB 13,10,"==============================================",13,10,"       LITTLE CODERS ADVENTURE",13,10,"==============================================",13,10,"$"
MAINMENU DB 13,10,"1. START GAME",13,10,"2. PLAYER PROGRESS",13,10,"3. EXIT",13,10,"CHOOSE: $"
SETMENU DB 13,10,"========== CHOOSE YOUR SET ==========",13,10,"1. BEGINNER SET",13,10,"2. INTERMEDIATE SET",13,10,"3. ADVANCED SET",13,10,"4. BACK TO MAIN MENU",13,10,"CHOOSE: $"
LEVELMENU DB 13,10,"Choose a level:",13,10,"1. VARIABLES",13,10,"2. CONDITIONS",13,10,"3. LOOPS",13,10,"4. BACK TO SET MENU",13,10,"CHOOSE: $"
LOCKED2 DB 13,10,"LOCKED! Complete all 3 Beginner levels first.",13,10,"$"
LOCKED3 DB 13,10,"LOCKED! Complete all 3 Intermediate levels first.",13,10,"$"
INVALID DB 13,10,"Invalid choice. Try again.",13,10,"$"
BYE DB 13,10,"Thanks for playing! Goodbye!",13,10,"$"
PROGRESS DB 13,10,"========== PLAYER PROGRESS ==========",13,10,"Progress is saved during this session.",13,10,"$"
BEGINNERSTATUS DB 13,10,"BEGINNER SET: $"
INTERSTATUS DB 13,10,"INTERMEDIATE SET: $"
ADVSTATUS DB 13,10,"ADVANCED SET: $"
COMPLETE DB "COMPLETED$"
INCOMPLETE DB "NOT COMPLETED$"
SCOREMSG DB 13,10,"TOTAL SCORE: $"
LEVELSTART DB 13,10,"----------------------------------------------",13,10,"$"
LEARN DB 13,10,"LEARNING ZONE",13,10,"$"
CHALLENGE DB 13,10,"CHALLENGE ZONE - Answer A, B or C",13,10,"$"
ANSWER DB 13,10,"Your answer: $"
CORRECTMSG DB 13,10,"CORRECT! +10 POINTS",13,10,"$"
WRONGMSG DB 13,10,"NOT CORRECT. Read the lesson and try again next time.",13,10,"$"
LIVESMSG DB 13,10,"Lives left: $"
PASSMSG DB 13,10,"LEVEL COMPLETED! You earned a key!",13,10,"$"
FAILMSG DB 13,10,"GAME OVER, TRY AGAIN! You need at least 2 correct answers.",13,10,"$"

BRONZE1 DB 13,10,"          .-----------.",13,10,"$"
BRONZE2 DB "        .'  *  +  *    '.",13,10,"$"
BRONZE3 DB "       /_________________\",13,10,"$"
BRONZE4 DB "       |  o  *  o  *  o  |",13,10,"$"
BRONZE5 DB "       |-----------------|",13,10,"$"
BRONZE6 DB "       |       O         |",13,10,"$"
BRONZE7 DB "       |_________________|",13,10,"$"
SILVER1 DB 13,10,"             .-----------------.",13,10,"$"
SILVER2 DB "          .-'  *  +  *  +  *    '-.",13,10,"$"
SILVER3 DB "         /_________________________\",13,10,"$"
SILVER4 DB "         |  o  *  o  *  o  *  o  *  |",13,10,"$"
SILVER5 DB "         |-------------------------|",13,10,"$"
SILVER6 DB "         |            O            |",13,10,"$"
SILVER7 DB "         |_________________________|",13,10,"$"
SILVER8 DB "         |_________________________|",13,10,"$"
GOLD1 DB 13,10,"                .-----------------------.",13,10,"$"
GOLD2 DB "             .-'  *  +  *  +  *  +  *    '-.",13,10,"$"
GOLD3 DB "            /_______________________________\",13,10,"$"
GOLD4 DB "            |  o  *  o  *  o  *  o  *  o  *  |",13,10,"$"
GOLD5 DB "            |-------------------------------|",13,10,"$"
GOLD6 DB "            |               O               |",13,10,"$"
GOLD7 DB "            |_______________________________|",13,10,"$"
GOLD8 DB "            |_______________________________|",13,10,"$"
GOLD9 DB "            |_______________________________|",13,10,"$"
BRONZETREASURE DB 13,10,"*** BRONZE TREASURE UNLOCKED! ***",13,10,"YOU ARE A JUNIOR CODER!",13,10,"BEGINNER SET COMPLETED!",13,10,"$"
SILVERTREASURE DB 13,10,"*** SILVER TREASURE UNLOCKED! ***",13,10,"YOU ARE A SMART CODER!",13,10,"INTERMEDIATE SET COMPLETED!",13,10,"$"
GOLDTREASURE DB 13,10,"*** GOLDEN TREASURE UNLOCKED! ***",13,10,"CONGRATULATIONS, CODING MASTER!",13,10,"YOU ARE WINNING!",13,10,"$"
PRESS DB 13,10,"Press any key to continue...$"
KEYS DB 13,10,"Keys: Variables / Conditions / Loops",13,10,"$"

CHOICE DB ?
CURRENT_SET DB 1
CORRECT DB 0
LIVES DB 3
SCORE DW 0
EXPECTED DB ?
KEY11 DB 0
KEY12 DB 0
KEY13 DB 0
KEY21 DB 0
KEY22 DB 0
KEY23 DB 0
KEY31 DB 0
KEY32 DB 0
KEY33 DB 0
UNLOCK2 DB 0
UNLOCK3 DB 0
GOLD_SHOWN DB 0

EX11 DB 13,10,"VARIABLES - BEGINNER",13,10,"A variable is a named place to store data. Example: AGE = 8 means AGE stores the value 8.",13,10,"$"
Q111 DB 13,10,"Q1: What is a variable used for?  A) Store data  B) Play music  C) Draw pictures",13,10,"$"
Q112 DB 13,10,"Q2: In AGE = 8, what value is stored in AGE?  A) 3  B) 8  C) 10",13,10,"$"
Q113 DB 13,10,"Q3: Which is a suitable variable name?  A) AGE  B) 5AGE  C) 2X",13,10,"$"
EX12 DB 13,10,"CONDITIONS - BEGINNER",13,10,"A condition helps a program make a decision. IF checks a condition. Example: IF AGE > 7 means check whether AGE is greater than 7.",13,10,"$"
Q121 DB 13,10,"Q1: What does IF help a program do?  A) Make a decision  B) Store data  C) Repeat forever",13,10,"$"
Q122 DB 13,10,"Q2: IF SCORE > 5 checks whether SCORE is...  A) Less than 5  B) Greater than 5  C) Equal to 5",13,10,"$"
Q123 DB 13,10,"Q3: Which word is used when the IF condition is false?  A) LOOP  B) STORE  C) ELSE",13,10,"$"
EX13 DB 13,10,"LOOPS - BEGINNER",13,10,"A loop repeats instructions. Example: repeating a message 3 times means the same instruction runs three times.",13,10,"$"
Q131 DB 13,10,"Q1: What is a loop used for?  A) Repeat instructions  B) Store data  C) Make a decision",13,10,"$"
Q132 DB 13,10,"Q2: A loop repeats an action 4 times. How many times does it run?  A) 2  B) 4  C) 6",13,10,"$"
Q133 DB 13,10,"Q3: Which concept repeats instructions?  A) Variable  B) Condition  C) Loop",13,10,"$"
EX21 DB 13,10,"VARIABLES - INTERMEDIATE",13,10,"Variables store values that a program can use or change. Example: SCORE = 10, then SCORE = SCORE + 5 makes SCORE equal 15.",13,10,"$"
Q211 DB 13,10,"Q1: If SCORE = 12 and we add 3, what is SCORE?  A) 9  B) 15  C) 12",13,10,"$"
Q212 DB 13,10,"Q2: Which statement changes AGE to 9?  A) AGE = 9  B) IF AGE  C) LOOP AGE",13,10,"$"
Q213 DB 13,10,"Q3: If X = 4 and X = X + 2, what is X now?  A) 2  B) 4  C) 6",13,10,"$"
EX22 DB 13,10,"CONDITIONS - INTERMEDIATE",13,10,"A program can choose between actions using IF and ELSE. Example: IF MARK >= 50 then PASS, ELSE FAIL.",13,10,"$"
Q221 DB 13,10,"Q1: If MARK = 70, and IF MARK >= 50, what happens?  A) FAIL  B) PASS  C) REPEAT",13,10,"$"
Q222 DB 13,10,"Q2: IF AGE < 8 is true when AGE is...  A) 6  B) 8  C) 10",13,10,"$"
Q223 DB 13,10,"Q3: ELSE runs when the IF condition is...  A) True  B) Repeated  C) False",13,10,"$"
EX23 DB 13,10,"LOOPS - INTERMEDIATE",13,10,"A loop can repeat a group of instructions a chosen number of times. Example: repeat 5 times means run the instructions five times.",13,10,"$"
Q231 DB 13,10,"Q1: A loop runs 3 times and prints HI each time. How many HI messages?  A) 2  B) 3  C) 4",13,10,"$"
Q232 DB 13,10,"Q2: Which is the best reason to use a loop?  A) Repeat the same task  B) Rename a variable  C) Compare two values",13,10,"$"
Q233 DB 13,10,"Q3: A loop repeats 2 times. It runs...  A) 1 time  B) 3 times  C) 2 times",13,10,"$"
EX31 DB 13,10,"VARIABLES - ADVANCED",13,10,"A variable value can change while a program runs. Example: COUNT = 2, then COUNT = COUNT + 3, so COUNT becomes 5.",13,10,"$"
Q311 DB 13,10,"Q1: COUNT = 5. Then COUNT = COUNT + 4. New COUNT?  A) 1  B) 9  C) 5",13,10,"$"
Q312 DB 13,10,"Q2: X = 10, then X = X - 3. What is X?  A) 7  B) 13  C) 3",13,10,"$"
Q313 DB 13,10,"Q3: Which sequence leaves N equal to 8?  A) N=5 then N=N+3  B) N=8 then N=N-2  C) N=4 then N=N+2",13,10,"$"
EX32 DB 13,10,"CONDITIONS - ADVANCED",13,10,"Conditions can combine comparisons and choose different actions. Example: IF SCORE >= 80 then GREAT, ELSE TRY AGAIN.",13,10,"$"
Q321 DB 13,10,"Q1: SCORE = 85. IF SCORE >= 80, result is...  A) TRY AGAIN  B) GREAT  C) REPEAT",13,10,"$"
Q322 DB 13,10,"Q2: X = 4. Is X > 6 true?  A) No  B) Yes  C) Always",13,10,"$"
Q323 DB 13,10,"Q3: IF AGE == 10 checks whether AGE is...  A) Greater than 10  B) Less than 10  C) Equal to 10",13,10,"$"
EX33 DB 13,10,"LOOPS - ADVANCED",13,10,"Loops are useful when an instruction must run many times. Always think about how many repetitions are required.",13,10,"$"
Q331 DB 13,10,"Q1: A loop starts at 1 and adds 1 until 4. Values visited?  A) 1,2,3,4  B) 1,2  C) 4 only",13,10,"$"
Q332 DB 13,10,"Q2: A task repeats 5 times. How many executions?  A) 4  B) 5  C) 6",13,10,"$"
Q333 DB 13,10,"Q3: Why can a loop save effort?  A) It removes variables  B) It makes decisions  C) It avoids writing the same instruction many times",13,10,"$"

.CODE
MAIN PROC
    MOV AX,@DATA
    MOV DS,AX
MAIN_MENU:
    LEA DX,GAME_TITLE
    CALL PRINT
    LEA DX,MAINMENU
    CALL PRINT
    CALL READ_CHAR
    CMP AL,'1'
    JNE MAIN_NOT_1
    JMP SET_MENU
MAIN_NOT_1:
    CMP AL,'2'
    JNE MAIN_NOT_2
    JMP SHOW_PROGRESS
MAIN_NOT_2:
    CMP AL,'3'
    JNE MAIN_NOT_3
    JMP EXIT_GAME
MAIN_NOT_3:
    LEA DX,INVALID
    CALL PRINT
    JMP MAIN_MENU
SHOW_PROGRESS:
    LEA DX,PROGRESS
    CALL PRINT
    LEA DX,BEGINNERSTATUS
    CALL PRINT
    CMP KEY11,1
    JNE P1NO
    CMP KEY12,1
    JNE P1NO
    CMP KEY13,1
    JNE P1NO
    LEA DX,COMPLETE
    CALL PRINT
    JMP P1END
P1NO:
    LEA DX,INCOMPLETE
    CALL PRINT
P1END:
    LEA DX,INTERSTATUS
    CALL PRINT
    CMP KEY21,1
    JNE P2NO
    CMP KEY22,1
    JNE P2NO
    CMP KEY23,1
    JNE P2NO
    LEA DX,COMPLETE
    CALL PRINT
    JMP P2END
P2NO:
    LEA DX,INCOMPLETE
    CALL PRINT
P2END:
    LEA DX,ADVSTATUS
    CALL PRINT
    CMP KEY31,1
    JNE P3NO
    CMP KEY32,1
    JNE P3NO
    CMP KEY33,1
    JNE P3NO
    LEA DX,COMPLETE
    CALL PRINT
    JMP P3END
P3NO:
    LEA DX,INCOMPLETE
    CALL PRINT
P3END:
    LEA DX,SCOREMSG
    CALL PRINT
    MOV AX,SCORE
    CALL PRINT_NUMBER
    CALL WAIT_KEY
    JMP MAIN_MENU
SET_MENU:
    LEA DX,SETMENU
    CALL PRINT
    CALL READ_CHAR
    CMP AL,'1'
    JE CHOOSE_SET1
    CMP AL,'2'
    JE CHOOSE_SET2
    CMP AL,'3'
    JE CHOOSE_SET3
    CMP AL,'4'
    JNE SET_NOT_4
    JMP MAIN_MENU
SET_NOT_4:
    LEA DX,INVALID
    CALL PRINT
    JMP SET_MENU
CHOOSE_SET1:
    MOV CURRENT_SET,1
    JMP LEVEL_MENU
CHOOSE_SET2:
    CMP UNLOCK2,1
    JE CS2OK
    LEA DX,LOCKED2
    CALL PRINT
    JMP SET_MENU
CS2OK: MOV CURRENT_SET,2
    JMP LEVEL_MENU
CHOOSE_SET3:
    CMP UNLOCK3,1
    JE CS3OK
    LEA DX,LOCKED3
    CALL PRINT
    JMP SET_MENU
CS3OK: MOV CURRENT_SET,3
    JMP LEVEL_MENU
LEVEL_MENU:
    LEA DX,LEVELMENU
    CALL PRINT
    CALL READ_CHAR
    CMP AL,'4'
    JE SET_MENU
    CMP AL,'1'
    JE DISPATCH_L1
    CMP AL,'2'
    JE DISPATCH_L2
    CMP AL,'3'
    JE DISPATCH_L3
    LEA DX,INVALID
    CALL PRINT
    JMP LEVEL_MENU
DISPATCH_L1:
    CMP CURRENT_SET,1
    JNE L1_NOT_SET1
    JMP RUN_11
L1_NOT_SET1:
    CMP CURRENT_SET,2
    JNE L1_NOT_SET2
    JMP RUN_21
L1_NOT_SET2:
    JMP RUN_31
DISPATCH_L2:
    CMP CURRENT_SET,1
    JNE L2_NOT_SET1
    JMP RUN_12
L2_NOT_SET1:
    CMP CURRENT_SET,2
    JNE L2_NOT_SET2
    JMP RUN_22
L2_NOT_SET2:
    JMP RUN_32
DISPATCH_L3:
    CMP CURRENT_SET,1
    JNE L3_NOT_SET1
    JMP RUN_13
L3_NOT_SET1:
    CMP CURRENT_SET,2
    JNE L3_NOT_SET2
    JMP RUN_23
L3_NOT_SET2:
    JMP RUN_33
RUN_11:
    MOV CORRECT,0
    MOV LIVES,3
    
    LEA DX,LEARN
    CALL PRINT
    LEA DX,EX11
    CALL PRINT
    LEA DX,CHALLENGE
    CALL PRINT
    
    LEA DX,Q111
    MOV EXPECTED,'A'
    CALL ASK_QUESTION
    
    LEA DX,Q112
    MOV EXPECTED,'B'
    CALL ASK_QUESTION
    
    LEA DX,Q113
    MOV EXPECTED,'A'
    CALL ASK_QUESTION
    
    CMP CORRECT,2
    JAE PASS_11
    JMP FAIL_11
    
PASS_11:
    MOV KEY11,1
    LEA DX,PASSMSG
    CALL PRINT
    CALL UPDATE_SET1
    CALL WAIT_KEY
    JMP LEVEL_MENU
FAIL_11:
    LEA DX,FAILMSG
    CALL PRINT
    CALL WAIT_KEY
    JMP LEVEL_MENU
RUN_12:
    MOV CORRECT,0
    MOV LIVES,3
    LEA DX,LEARN
    CALL PRINT
    LEA DX,EX12
    CALL PRINT
    LEA DX,CHALLENGE
    CALL PRINT
    LEA DX,Q121
    MOV EXPECTED,'A'
    CALL ASK_QUESTION
    LEA DX,Q122
    MOV EXPECTED,'B'
    CALL ASK_QUESTION
    LEA DX,Q123
    MOV EXPECTED,'C'
    CALL ASK_QUESTION
    CMP CORRECT,2
    JAE PASS_12
    JMP FAIL_12
PASS_12:
    MOV KEY12,1
    LEA DX,PASSMSG
    CALL PRINT
    CALL UPDATE_SET1
    CALL WAIT_KEY
    JMP LEVEL_MENU
FAIL_12:
    LEA DX,FAILMSG
    CALL PRINT
    CALL WAIT_KEY
    JMP LEVEL_MENU
RUN_13:
    MOV CORRECT,0
    MOV LIVES,3
    LEA DX,LEARN
    CALL PRINT
    LEA DX,EX13
    CALL PRINT
    LEA DX,CHALLENGE
    CALL PRINT
    LEA DX,Q131
    MOV EXPECTED,'A'
    CALL ASK_QUESTION
    LEA DX,Q132
    MOV EXPECTED,'B'
    CALL ASK_QUESTION
    LEA DX,Q133
    MOV EXPECTED,'C'
    CALL ASK_QUESTION
    CMP CORRECT,2
    JAE PASS_13
    JMP FAIL_13
PASS_13:
    MOV KEY13,1
    LEA DX,PASSMSG
    CALL PRINT
    CALL UPDATE_SET1
    CALL WAIT_KEY
    JMP LEVEL_MENU
FAIL_13:
    LEA DX,FAILMSG
    CALL PRINT
    CALL WAIT_KEY
    JMP LEVEL_MENU
RUN_21:
    MOV CORRECT,0
    MOV LIVES,3
    LEA DX,LEARN
    CALL PRINT
    LEA DX,EX21
    CALL PRINT
    LEA DX,CHALLENGE
    CALL PRINT
    LEA DX,Q211
    MOV EXPECTED,'B'
    CALL ASK_QUESTION
    LEA DX,Q212
    MOV EXPECTED,'A'
    CALL ASK_QUESTION
    LEA DX,Q213
    MOV EXPECTED,'C'
    CALL ASK_QUESTION
    CMP CORRECT,2
    JAE PASS_21
    JMP FAIL_21
PASS_21:
    MOV KEY21,1
    LEA DX,PASSMSG
    CALL PRINT
    CALL UPDATE_SET2
    CALL WAIT_KEY
    JMP LEVEL_MENU
FAIL_21:
    LEA DX,FAILMSG
    CALL PRINT
    CALL WAIT_KEY
    JMP LEVEL_MENU
RUN_22:
    MOV CORRECT,0
    MOV LIVES,3
    LEA DX,LEARN
    CALL PRINT
    LEA DX,EX22
    CALL PRINT
    LEA DX,CHALLENGE
    CALL PRINT
    LEA DX,Q221
    MOV EXPECTED,'B'
    CALL ASK_QUESTION
    LEA DX,Q222
    MOV EXPECTED,'A'
    CALL ASK_QUESTION
    LEA DX,Q223
    MOV EXPECTED,'C'
    CALL ASK_QUESTION
    CMP CORRECT,2
    JAE PASS_22
    JMP FAIL_22
PASS_22:
    MOV KEY22,1
    LEA DX,PASSMSG
    CALL PRINT
    CALL UPDATE_SET2
    CALL WAIT_KEY
    JMP LEVEL_MENU
FAIL_22:
    LEA DX,FAILMSG
    CALL PRINT
    CALL WAIT_KEY
    JMP LEVEL_MENU
RUN_23:
    MOV CORRECT,0
    MOV LIVES,3
    LEA DX,LEARN
    CALL PRINT
    LEA DX,EX23
    CALL PRINT
    LEA DX,CHALLENGE
    CALL PRINT
    LEA DX,Q231
    MOV EXPECTED,'B'
    CALL ASK_QUESTION
    LEA DX,Q232
    MOV EXPECTED,'A'
    CALL ASK_QUESTION
    LEA DX,Q233
    MOV EXPECTED,'C'
    CALL ASK_QUESTION
    CMP CORRECT,2
    JAE PASS_23
    JMP FAIL_23
PASS_23:
    MOV KEY23,1
    LEA DX,PASSMSG
    CALL PRINT
    CALL UPDATE_SET2
    CALL WAIT_KEY
    JMP LEVEL_MENU
FAIL_23:
    LEA DX,FAILMSG
    CALL PRINT
    CALL WAIT_KEY
    JMP LEVEL_MENU
RUN_31:
    MOV CORRECT,0
    MOV LIVES,3
    LEA DX,LEARN
    CALL PRINT
    LEA DX,EX31
    CALL PRINT
    LEA DX,CHALLENGE
    CALL PRINT
    LEA DX,Q311
    MOV EXPECTED,'B'
    CALL ASK_QUESTION
    LEA DX,Q312
    MOV EXPECTED,'A'
    CALL ASK_QUESTION
    LEA DX,Q313
    MOV EXPECTED,'A'
    CALL ASK_QUESTION
    CMP CORRECT,2
    JAE PASS_31
    JMP FAIL_31
PASS_31:
    MOV KEY31,1
    LEA DX,PASSMSG
    CALL PRINT
    CALL UPDATE_SET3
    CALL WAIT_KEY
    JMP LEVEL_MENU
FAIL_31:
    LEA DX,FAILMSG
    CALL PRINT
    CALL WAIT_KEY
    JMP LEVEL_MENU
RUN_32:
    MOV CORRECT,0
    MOV LIVES,3
    LEA DX,LEARN
    CALL PRINT
    LEA DX,EX32
    CALL PRINT
    LEA DX,CHALLENGE
    CALL PRINT
    LEA DX,Q321
    MOV EXPECTED,'B'
    CALL ASK_QUESTION
    LEA DX,Q322
    MOV EXPECTED,'A'
    CALL ASK_QUESTION
    LEA DX,Q323
    MOV EXPECTED,'C'
    CALL ASK_QUESTION
    CMP CORRECT,2
    JAE PASS_32
    JMP FAIL_32
PASS_32:
    MOV KEY32,1
    LEA DX,PASSMSG
    CALL PRINT
    CALL UPDATE_SET3
    CALL WAIT_KEY
    JMP LEVEL_MENU
FAIL_32:
    LEA DX,FAILMSG
    CALL PRINT
    CALL WAIT_KEY
    JMP LEVEL_MENU
RUN_33:
    MOV CORRECT,0
    MOV LIVES,3
    LEA DX,LEARN
    CALL PRINT
    LEA DX,EX33
    CALL PRINT
    LEA DX,CHALLENGE
    CALL PRINT
    LEA DX,Q331
    MOV EXPECTED,'A'
    CALL ASK_QUESTION
    LEA DX,Q332
    MOV EXPECTED,'B'
    CALL ASK_QUESTION
    LEA DX,Q333
    MOV EXPECTED,'C'
    CALL ASK_QUESTION
    CMP CORRECT,2
    JAE PASS_33
    JMP FAIL_33
PASS_33:
    MOV KEY33,1
    LEA DX,PASSMSG
    CALL PRINT
    CALL UPDATE_SET3
    CALL WAIT_KEY
    JMP LEVEL_MENU
FAIL_33:
    LEA DX,FAILMSG
    CALL PRINT
    CALL WAIT_KEY
    JMP LEVEL_MENU
    ;
UPDATE_SET1:
    CMP KEY11,1
    JNE U1END
    CMP KEY12,1
    JNE U1END
    CMP KEY13,1
    JNE U1END
    CMP UNLOCK2,1
    JE U1END
    CALL CLEAR_SCREEN
    MOV BL,06H
    LEA DX,BRONZE1
    CALL PRINT_COLOR
    LEA DX,BRONZE2
    CALL PRINT_COLOR
    LEA DX,BRONZE3
    CALL PRINT_COLOR
    LEA DX,BRONZE4
    CALL PRINT_COLOR
    LEA DX,BRONZE5
    CALL PRINT_COLOR
    LEA DX,BRONZE6
    CALL PRINT_COLOR
    LEA DX,BRONZE7
    CALL PRINT_COLOR
    LEA DX,BRONZETREASURE
    CALL PRINT
    MOV UNLOCK2,1
U1END:
    RET
UPDATE_SET2:
    CMP KEY21,1
    JNE U2END
    CMP KEY22,1
    JNE U2END
    CMP KEY23,1
    JNE U2END
    CMP UNLOCK3,1
    JE U2END
    CALL CLEAR_SCREEN
    MOV BL,07H
    LEA DX,SILVER1
    CALL PRINT_COLOR
    LEA DX,SILVER2
    CALL PRINT_COLOR
    LEA DX,SILVER3
    CALL PRINT_COLOR
    LEA DX,SILVER4
    CALL PRINT_COLOR
    LEA DX,SILVER5
    CALL PRINT_COLOR
    LEA DX,SILVER6
    CALL PRINT_COLOR
    LEA DX,SILVER7
    CALL PRINT_COLOR
    LEA DX,SILVER8
    CALL PRINT_COLOR
    LEA DX,SILVERTREASURE
    CALL PRINT
    MOV UNLOCK3,1
U2END:
    RET
UPDATE_SET3:
    CMP KEY31,1
    JNE U3END
    CMP KEY32,1
    JNE U3END
    CMP KEY33,1
    JNE U3END
    CMP GOLD_SHOWN,1
    JE U3END
    CALL CLEAR_SCREEN
    MOV BL,0EH
    LEA DX,GOLD1
    CALL PRINT_COLOR
    LEA DX,GOLD2
    CALL PRINT_COLOR
    LEA DX,GOLD3
    CALL PRINT_COLOR
    LEA DX,GOLD4
    CALL PRINT_COLOR
    LEA DX,GOLD5
    CALL PRINT_COLOR
    LEA DX,GOLD6
    CALL PRINT_COLOR
    LEA DX,GOLD7
    CALL PRINT_COLOR
    LEA DX,GOLD8
    CALL PRINT_COLOR
    LEA DX,GOLD9
    CALL PRINT_COLOR
    LEA DX,GOLDTREASURE
    CALL PRINT
    MOV GOLD_SHOWN,1
U3END:
    RET
EXIT_GAME:
    LEA DX,BYE
    CALL PRINT
    MOV AH,4CH
    INT 21H
MAIN ENDP

CLEAR_SCREEN PROC
    MOV AX,0600H
    MOV BH,07H
    MOV CX,0000H
    MOV DX,184FH
    INT 10H
    MOV AH,02H
    MOV BH,00H
    MOV DX,0000H
    INT 10H
    RET
CLEAR_SCREEN ENDP

PRINT_COLOR PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    PUSH DI
    MOV SI,DX
PC_NEXT:
    LODSB
    CMP AL,'$'
    JE PC_DONE
    CMP AL,13
    JE PC_CARRIAGE
    CMP AL,10
    JE PC_LINEFEED
    
    MOV DI,AX
    MOV AH,03H
    MOV BH,00H
    INT 10H
    MOV AX,DI
    MOV AH,09H
    MOV BH,00H
    MOV CX,0001H
    INT 10H
    
    MOV AH,03H
    MOV BH,00H
    INT 10H
    INC DL
    CMP DL,80
    JB PC_SET_CURSOR
    MOV DL,00H
    INC DH
PC_SET_CURSOR:
    MOV AH,02H
    MOV BH,00H
    INT 10H
    JMP PC_NEXT
PC_CARRIAGE:
    MOV AH,03H
    MOV BH,00H
    INT 10H
    MOV DL,00H
    MOV AH,02H
    MOV BH,00H
    INT 10H
    JMP PC_NEXT
PC_LINEFEED:
    MOV AH,03H
    MOV BH,00H
    INT 10H
    INC DH
    MOV AH,02H
    MOV BH,00H
    INT 10H
    JMP PC_NEXT
PC_DONE:
    POP DI
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_COLOR ENDP
PRINT PROC
    MOV AH,09H
    INT 21H
    RET
PRINT ENDP
READ_CHAR PROC
    MOV AH,01H
    INT 21H
    RET
READ_CHAR ENDP
WAIT_KEY PROC
    LEA DX,PRESS
    CALL PRINT
    MOV AH,08H
    INT 21H
    RET
WAIT_KEY ENDP
ASK_QUESTION PROC
    CALL PRINT
    LEA DX,ANSWER
    CALL PRINT
    CALL READ_CHAR
    CMP AL,'a'
    JB CHECK_ANSWER
    CMP AL,'z'
    JA CHECK_ANSWER
    SUB AL,20H
CHECK_ANSWER:
    CMP AL,EXPECTED
    JE ANSWER_CORRECT
    DEC LIVES
    LEA DX,WRONGMSG
    CALL PRINT
    LEA DX,LIVESMSG
    CALL PRINT
    MOV AL,LIVES
    XOR AH,AH
    CALL PRINT_NUMBER
    RET
ANSWER_CORRECT:
    INC CORRECT
    ADD SCORE,10
    LEA DX,CORRECTMSG
    CALL PRINT
    RET
ASK_QUESTION ENDP
PRINT_NUMBER PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    XOR CX,CX
    MOV BX,10
    CMP AX,0
    JNE PN_DIVIDE
    MOV DL,'0'
    MOV AH,02H
    INT 21H
    JMP PN_DONE
PN_DIVIDE:
    XOR DX,DX
    DIV BX
    PUSH DX
    INC CX
    CMP AX,0
    JNE PN_DIVIDE
PN_OUTPUT:
    POP DX
    ADD DL,'0'
    MOV AH,02H
    INT 21H
    LOOP PN_OUTPUT
PN_DONE:
    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_NUMBER ENDP
END MAIN
