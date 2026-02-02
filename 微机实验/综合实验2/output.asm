;输出
ls273        equ 2a8h
code segment
  assume CS:code
start:
    MOV AH,2      ;回车符
    MOV DL,0dh
    INT 21h       ;显示字符DL;
    MOV AH,1      ;等待键盘输入,令AL为输入的ASCII码
    INT 21h
    CMP AL,27     ;判断是否为ESC键
    JZ exit       ;若是(AL==27，ZF==1)则退出
    MOV DX,ls273   ;若不是,从2A8H输出其ASCII码
    OUT DX,AL    ;DX->AL
    jmp start     ;转start
exit: MOV AH,4ch    ;以AL为返回码返回
    INT 21h
code ends
end start