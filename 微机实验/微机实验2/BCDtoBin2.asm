STACK1 SEGMENT STACK
       DW    64 DUP(?)
STACK1 ENDS
CODE   SEGMENT
       ASSUME CS:CODE
START:MOV    AL,10010111B;97(十进制)
      MOV    BL,AL;
      SHR    BL,4;
      
      ;以下将AL的高位翻6位，再让AL减去此部分
      SHL    BL,1;2倍
      MOV    CL,BL;
      SHL    CL,1;4倍
      ADD    BL,CL;6倍
      
      MOV    AH,AL;
      SUB    AH,BL;
      INT 21H;
CODE  ENDS
      END START       
           