STACK1  SEGMENT STACK
        DW 64 DUP(?)
STACK1  ENDS
DATA    SEGMENT
INPUT   DB 0AH,0DH,'CHANGE THE PACKED BCD CODE TO THE DECIMAL NUMBERS',0AH,0DH               
        DB 'IF YOU WANT TO QUIT PLEASE PRESS Q OR q ......'
        DB 'PRESS OTHER KEY TO INPUT NUMBERS$'
INPUT1  DB 0AH,0DH,'INPUT a BCD CODE LIKE "10010111B":',0AH,0DH,'$'
BUF1    DB 10 DUP(0)
BUF     DB ?                   ;存放输入的数据
BUF2    DB 20                  ;字符缓冲区
        DB ?
        DB 20 DUP(0)
BUF0    DB 10 DUP(0)           ;输入的有效字符串  
DAT     DB 2                  
OUTPUT  DB 0AH,0DH,'THE  NUMBER CHANGED INTO IS(D) :',0AH,0DH,'$';用十进制表达产生的16进制数字，便于展示
ERROR_MESS DB 'INPUT ERROR!',0AH,0DH,'$'
SIGN    DB ?                   ;是否借书输入数据处理标记
SIGN0   DB ?                   ;是否出错
DATA    ENDS
CODE    SEGMENT
           ASSUME CS:CODE,DS:DATA,SS:STACK1
START:   MOV       AX,DATA
         MOV       DS,AX
L0:      LEA       DX,INPUT    ;输入提示
         MOV       AH,9;输出DX对应地址的内容
         INT       21H
         MOV       AH,08H;单字符输入功能，送入AL；
         INT       21H
         CMP       AL,'Q'
         JE        EXIT
         CMP       AL,'q'
         JE        EXIT
reinput: LEA       BX, buf
         MOV       SIGN,0
         MOV       SIGN0,0                                   
         LEA       DX,INPUT1    ;输入提示
         MOV       AH,9
         INT       21H
         LEA       DX,BUF2
         MOV       AH,10
         INT       21H
         LEA       DI,BUF2+2
A:       LEA       SI,BUF0     ;开始处理输入数据
         MOV       CX,0
NEXT:    MOV       DL,[DI]
         INC       DI
         CMP       DL,'b'
         JNE       AA
B1:      INC       SIGN
         JMP       A0
AA:      CMP       DL,'B'
         JE        B1
         MOV       [SI],DL
         INC       SI
         INC       CX
         JMP       NEXT
A0:      LEA       SI,BUF0
         MOV       BP,CX
         CALL      F2T2
         CMP       SIGN0,-1
         JE        ET
         MOV       [BX],AL
         ADD       BX,1 
A1:      CMP       SIGN,1
         JE        END0
         JMP       A
EXIT:    MOV       AX,4C00H
         INT       21H
ET:     LEA       DX,ERROR_MESS ;出错提示
          MOV       AH,9
         INT       21H
         JMP       REINPUT
END0:    MOV       BL,AL ;
        SHR       BL,4 ;    获得AL后四位     
        SHL    BL,1; AL后4位2倍
        MOV    CL,BL;
        SHL    CL,1;4倍
        ADD    BL,CL;6倍
      
        MOV    AH,AL;
        SUB    AH,BL;将原2位BCD码理解为8位二进制数，减去其高四位的6倍
        LEA       DX,OUTPUT;送入首地址
        MOV       CL,AH
        MOV       AH,9;输出指令
        INT       21H

        CALL      F2T10
        JMP       L0
;******************************************
;         转化为2进制子程序                            *
;    入口：SI-要转化的字符串首地址               * 
;          CX-十进制位数                                     *
;    出口：AL-转化为的二进制数                 * 
;*****************************************      
F2T2     PROC                            
         PUSH      DX
         PUSH      BX
         MOV       AX,0
         MOV       BL,[SI]
         CMP       BL,'+'
         JNZ       R1
         DEC       CX
NEXT1:   INC       SI
         MOV       BL,[SI]
R1:      CMP       BL,30H
         JB        D1
         CMP       BL,39H
         JA        D1
         SUB       BL,30H
         MUL       DAT
         JO        D1 
         ADD       AL,BL
         JC        D1
         DEC       CX
         JNE       NEXT1
QQ:      POP       BX
         POP       DX
         RET
D1:      MOV       SIGN0,-1
         JMP       QQ
F2T2     ENDP
;*************************************
; 二进制转化为十进制子程序           *
;入口 CL：要转化的二进制数据   * 
;                                    *
;出口：BUF1：存放转化为的十进制字符串        * 
;                      * 
;*************************************
F2T10    PROC
         PUSH      BX
         PUSH      DX
         PUSH      SI
         PUSH      AX
         LEA       SI,BUF1
         MOV       BX,10
         MOV       CH,0
         MOV       AX,CX
         CALL      RADIX1
         MOV       [SI],BYTE PTR '$'
         MOV       DX,OFFSET BUF1
         MOV       AH,9
         INT       21H
         POP       AX
         POP       SI
         POP       DX
         POP       BX
         RET
F2T10    ENDP
;*************************************
; 进制转换处理程序                 *
;入口：AX：要转化的二进制程序  * 
;      BX：要转化成BX进制的数据 *
;                        * 
;                                      * 
;*************************************              
RADIX1   PROC
         PUSH      CX
         PUSH      DX
         MOV       CX,0
LOP1:    MOV       DX,0
         DIV       BX
         PUSH      DX
         INC       CX
         OR        AX,AX
         JNE       LOP1
LOP2:    POP       AX
         CMP       AL,10
         JB        L1
         ADD       AL,7
L1:      ADD       AL,30H
         MOV       [SI],AL
         INC       SI
         DEC       CX
         JNE       LOP2
         POP       DX
         POP       CX
         RET
RADIX1   ENDP
CODE     ENDS
         END       START