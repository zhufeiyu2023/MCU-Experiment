STACK1   SEGMENT STACK
         DW      64 DUP(?) ;64字空间
STACK1   ENDS
CODE     SEGMENT
           ASSUME    CS:CODE
START:     MOV       AL,10010111B ;97(十进制)
           MOV       BL,AL
           ;MOV       CL,4;
           SHR       BL,4;BCD码高四位移动到低四位中
           
           ADD       BL,BL;BL*=2;
           MOV       CL,BL;*2;
           SHL       BL,2; *8;
           ADD       BL,CL;  将BCD码高四位乘以10，结果放于BL中
           
           MOV       CL,AL;
           AND       CL,0FH;掩码取BCD码低四位
           MOV       AH,CL;
           ADD       AH,BL;
           INT       21H;
           
CODE       ENDS
           END      START            
           
                        