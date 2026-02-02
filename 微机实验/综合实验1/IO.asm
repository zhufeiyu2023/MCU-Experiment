DATA     SEGMENT
OUTPORT1      EQU    290H;0010_1001_0000B,A2低脉冲
OUTPORT2      EQU    2A0H;0010_1010_0000B,A4低脉冲
DATA     ENDS
CODE     SEGMENT
            ASSUME CS:CODE,DS:DATA
START:   MOV       AX,DATA
         MOV       DS,AX
CNG:     MOV       DX,OUTPORT1;将端口地址290H送入DX
         OUT       DX,AL;将AL寄存器的内容输出到DX指定的端口
         CALL      DELAY        ;调延时子程序
         MOV       DX,OUTPORT2
         OUT       DX,AL
         CALL      DELAY        ;调延时子程序
         MOV       AH,1
         INT       16H;字符输入检测，若有字符输入，ZF置为0
         JE        CNG;若有字符输入(ZF为0)则结束程序(无字符键入跳转到CNG)
         MOV       AH,4CH
         MOV       AL,0H 
         INT       21H;带返回码0结束(AH=4CH时，采用AL为自定义返回码)
DELAY    PROC      ;延时子程序，NEAR表示段内调用，FAR表示段间调用
         MOV       BX,200;设置外层循环计数器(200)
LLL:     MOV       CX,0;设置内层循环计数器(65536)
LL:      DEC       CX;CX=CX-1;(当CX==0时(CX-1)为65535(0FFFFH))
         JNZ       LL   ;上两行代码与LOOP LL等效
         DEC       BX   ;BX=BX-1;
         JNE       LLL   ;若BX!=0(ZF==1)则跳转到LLL段
         RET;return 
DELAY    ENDP;延时子程序结束
CODE     ENDS
         END       START