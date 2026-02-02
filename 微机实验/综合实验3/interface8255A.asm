IO8255A EQU 288H;A口
IO8255C EQU 28AH;C口
IOCTRL EQU 28BH;控制寄存器
CODE SEGMENT
ASSUME CS:CODE
START: MOV DX,IOCTRL;
       MOV AL,10001011B;令AL第6,5位为00(A口方式0)；第4位为0(A口输出);第四位和第零位均为1(C口输入);
       OUT DX,AL;将AL内关于传送的指令送到DX所在地址对应的数;
       
INOUT: MOV DX,IO8255C;
       IN AL,DX;C口读入;
       MOV DX,IO8255A;
       OUT DX,AL;A口输出
       MOV DL,0FFH;判断按键键入
       MOV AH,06H;
       INT 21H;
       JZ INOUT; 若无按键键入(ZF=0)，继续循环
       MOV AH,4CH;
       INT 21H;若有按键键入，返回


CODE ENDS
END START
