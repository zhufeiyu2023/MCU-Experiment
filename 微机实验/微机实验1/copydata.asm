DATA SEGMENT
BUF1  DB 'Hello Are You $'
COUNT EQU $-BUF1
BUF2 DB 20 DUP(?)
DATA ENDS

STACK1 SEGMENT STACK
       DB            20 DUP(?)
STACK1 ENDS


CODE SEGMENT 
           ASSUME DS:DATA,SS:STACK1,CS:CODE;段寄存器与段对应关系
START: MOV AX,DATA
       MOV DS,AX
       MOV SI,OFFSET BUF1;将源地址送到SI寄存器
       MOV DI,OFFSET BUF2;将目标地址送到DI寄存器
       MOV CX,COUNT;将源数据串长度送到CX寄存器
L1:    MOV AL,[SI];将源地址解引用后的数据送到AL寄存器
       MOV [DI],AL;将AL寄存器内的数据写入DI寄存器存储的地址
       INC SI;源地址加1
       INC DI;目标地址加1
       DEC CX;计数器减少1
       JNZ L1;若CX>0则继续循环
EXIT:  MOV AX,4C00H
       INT 21H;DOS软中断，系统调用

CODE   ENDS
       END START          
  