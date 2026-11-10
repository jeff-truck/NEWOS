  CPU 1802

SET_RB MACRO reg, bank
        OUT 1
        DB  3Ch
        OUT 7
        DB  reg
        OUT 4
        DB  bank
        ENDM



        SET_RB  1, 2
       
        END