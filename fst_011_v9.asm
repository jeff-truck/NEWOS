  ; Copyright (c) 2026 Jeffrey M. Truck
  ; This work is licensed under the Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International License.
  ; To view a copy of this license, visit http://creativecommons.org.

; ###############################################
; # FAST PROC (FST_004)  (BEGIN)
; # 
; # USES:
; # CONSULT PROCEDURE HEADERS
; #
; # ASSUMPTIONS ON CALLING ROUTINES:
; # R_MAIN_STACK (R2) DEFINED AS THE MAIN STACK
; # R_APP_STACK (R7) DEFINED AS THE APP STACK
; # R_FST_004_PROC (RXX) DEFINED AS THE FAST PROC POINTER
; # R_DUMMY (RXX) DEFINED AS A VOLATILE DUMMY REGISTER
; #
; # ENTRY:
; #   LOAD R_FST_004_PROC, P_FST_004_XXX_ENTRY
; #   SEP R_FST_004_PROC
; #
; # INPUTS:
; # CONSULT PROCEDURE HEADERS
; # 
; # OUTPUTS:
; # CONSULT PROCEDURE HEADERS
; # 
; # DESTROYED:
; # D
; #
; ###############################################

; ###############################################
; # MODULE INDEX:
; # P_FST_004_011_CAPTURE_REGISTERS_ENTRY
; # P_FST_004_015_SAVE_R9_R14_ENTRY
; # P_FST_004_016_RESTORE_R9_R14_ENTRY
; #
; # (1) CAN BE FOUND IN SSS_001_XXX MODULES
; ###############################################

  
; ###############################################
; # FAST PROC: 011-CAPTURE REGISTERS
; ###############################################   

; P_FST_004_011_CAPTURE_REGISTERS_ENTRY:

  ; SEX R_APP_STACK

  ; STXD

  ; GLO R15
  ; STXD
  ; GHI R15
  ; STXD
  
  ; GLO R14
  ; STXD
  ; GHI R14
  ; STXD

  ; GLO R13
  ; STXD
  ; GHI R13
  ; STXD

  ; GLO R12
  ; STXD
  ; GHI R12
  ; STXD

  ; GLO R11
  ; STXD
  ; GHI R11
  ; STXD

  ; GLO R10
  ; STXD
  ; GHI R10
  ; STXD

  ; GLO R9
  ; STXD
  ; GHI R9
  ; STXD

  ; GLO R8
  ; STXD
  ; GHI R8
  ; STXD

  ; GLO R7
  ; STXD
  ; GHI R7
  ; STXD
  
  ; GLO R6
  ; STXD
  ; GHI R6
  ; STXD

  ; GLO R5
  ; STXD
  ; GHI R5
  ; STXD

  ; GLO R4
  ; STXD
  ; GHI R4
  ; STXD

  ; GLO R3
  ; STXD
  ; GHI R3
  ; STXD

  ; GLO R2
  ; STXD
  ; GHI R2
  ; STXD

  ; GLO R1
  ; STXD
  ; GHI R1
  ; STXD

  ; GLO R0
  ; STXD
  ; GHI R0
  ; STXD  
  
  ; SEX R_APP_STACK
  ; SEP R_MAIN_PC

