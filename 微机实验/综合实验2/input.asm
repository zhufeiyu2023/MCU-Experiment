;输入
ls244        equ 2a0h
code segment
    assume cs:code
start:mov dx,ls244        ;从2A0输入一数据
    in al,dx;dx->al
    mov dl,al          ;将所读数据保存在DL中
    mov ah,02;
    int 21h            ;显示字符DL（ah==02和int 21H显示DL);
    mov dl,0dh         ;显示回车符
    int 21h
    mov dl,0ah         ;显示换行符
    int 21h
    mov ah,06          ;是否有键按下，若有键按下，ZF=0且AL=按键的ASCII码
    mov dl,0ffh        ;直接控制台输入
    int 21h
    jnz exit           ;ZF=0(有键按下)则返回
    jz start           ;若无(ZF!=0),则转start
exit: mov ah,4ch         ;以AL为返回码返回
    int 21h
code  ends
end start