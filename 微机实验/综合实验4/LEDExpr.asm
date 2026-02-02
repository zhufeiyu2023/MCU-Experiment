DATA SEGMENT
IO8255A EQU 28AH
IO8255B EQU 28BH
IO8255C EQU 288H
LED DB 3FH,06H,5BH,4FH,66H,6DH,7DH,07H,7FH,6FH;
BUFFER1 DB 0,0
BZ DW ?
DATA ENDS

CODE SEGMENT
ASSUME CS:CODE,DS:DATA
START:MOV AX,DATA
      MOV DS,AX
      MOV DX,IO8255B
      MOV AL,10000000B;
      OUT DX,AL;写入控制字
      LEA DI,BUFFER1;送入BUFFER1首地址
      
LOOP1:MOV CX,030H
LOOP2:MOV BH,02

III:  MOV BYTE PTR BZ,BH;令(BZ)=2;

      PUSH DI
      DEC DI
      ADD DI,BZ;
      MOV BL,[DI];按照BZ的偏移量设置BL
      POP DI;
      ;BL=（BUFFER1首地址-1+BZ)
      MOV BH,0;
      LEA SI,LED
      ADD SI,BX;
      MOV AL,BYTE PTR[SI];按照BX的偏移量设置AL
      ;AL=(LED首地址+BX)

      
      MOV DX,IO8255C
      OUT DX,AL;8255C显示LED
      
      MOV AL,BYTE PTR BZ
      MOV DX,IO8255A
      OUT DX,AL;8255A显示BZ;
      
      PUSH CX;保存CX值
      MOV CX,100;
DELAY:LOOP DELAY;延时100次
      POP CX;弹出CX值
      
      MOV AL,00H;
      OUT DX,AL;8255C显示为0
      
      MOV BH,BYTE PTR BZ;令(BH)=(BZ);
      SHR BH,1;(BH)=(BH)>>1;
      
      JNZ III;若BH!=0,继续循环
      
      LOOP LOOP2;延时30次
      
      MOV AX,WORD PTR[DI];BUFFER首地址解引用的值
      
      CMP AH,09;若BUFFER高位不等于9或BUFFER低位不等于9，跳转到SET
      JNZ SET       
      CMP AL,09;
      JNZ SET
      
      MOV AX,0
      MOV [DI],AL
      MOV [DI+1],AH;将BUFFER全部置为0
      JMP LOOP1;否则跳转到LOOP1
      

SET:  MOV AH,01
      INT 16H
      JNE EXIT;若有输入则退出
      MOV AX,WORD PTR [DI]  ;按照BX的偏移量设置AL
    
      INC AL
      AAA;非压缩二进制转BCD;
      MOV [DI],AL
      MOV [DI+1],AH;将BUFFER置位
      JMP LOOP1;
      
EXIT: MOV DX,IO8255A;退出
      MOV AL,0
      OUT DX,AL;
      MOV AH,4CH
      INT 21H      


CODE ENDS
END START
