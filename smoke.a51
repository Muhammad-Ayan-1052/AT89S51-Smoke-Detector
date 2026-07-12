;=========================================================
; SMART SMOKE DETECTOR USING AT89C51 + 16x2 LCD
;=========================================================

ORG 0000H
LJMP MAIN

;=========================================================
; LCD COMMAND
;=========================================================
LCD_CMD:
    MOV P1,A
    CLR P3.4
    SETB P3.5
    ACALL LCD_DELAY
    CLR P3.5
    RET

;=========================================================
; LCD DATA
;=========================================================
LCD_DATA:
    MOV P1,A
    SETB P3.4
    SETB P3.5
    ACALL LCD_DELAY
    CLR P3.5
    RET

;=========================================================
; LCD STRING
;=========================================================
LCD_STR:
NEXT_CHAR:
    CLR A
    MOVC A,@A+DPTR
    JZ EXIT_STR
    ACALL LCD_DATA
    INC DPTR
    SJMP NEXT_CHAR

EXIT_STR:
    RET

;=========================================================
; LCD INITIALIZATION
;=========================================================
LCD_INIT:
    MOV A,#38H
    ACALL LCD_CMD

    MOV A,#0CH
    ACALL LCD_CMD

    MOV A,#01H
    ACALL LCD_CMD

    RET

;=========================================================
; LCD DELAY
;=========================================================
LCD_DELAY:
    MOV R7,#100
L1:
    DJNZ R7,L1
    RET

;=========================================================
; GENERAL DELAY
;=========================================================
DELAY:
    MOV R4,#5

D11:
    MOV R5,#255

D22:
    MOV R6,#255

D33:
    DJNZ R6,D33
    DJNZ R5,D22
    DJNZ R4,D11
    RET

;=========================================================
; MAIN
;=========================================================
MAIN:

    SETB P3.2

    CLR P2.3
    CLR P3.7

    ACALL LCD_INIT

LOOP:

    JNB P3.2,ALARM

;================ SAFE ===================

    SETB P2.3
    SETB P3.7

    MOV A,#80H
    ACALL LCD_CMD

    MOV DPTR,#SAFE1
    ACALL LCD_STR

    MOV A,#0C0H
    ACALL LCD_CMD

    MOV DPTR,#SAFE2
    ACALL LCD_STR

    SJMP LOOP

;================ ALARM ==================

ALARM:

    SETB P2.3
    SETB P3.7

    MOV A,#80H
    ACALL LCD_CMD

    MOV DPTR,#ALARM1
    ACALL LCD_STR

    MOV A,#0C0H
    ACALL LCD_CMD

    MOV DPTR,#ALARM2
    ACALL LCD_STR

    ACALL DELAY

    CLR P2.3
    CLR P3.7

    ACALL DELAY

    SJMP LOOP

;=========================================================
; STRINGS
;=========================================================

SAFE1:
DB 'SYSTEM READY    ',00H

SAFE2:
DB 'STATUS: SAFE    ',00H

ALARM1:
DB '!!! WARNING !!! ',00H

ALARM2:
DB 'SMOKE DETECTED  ',00H

END