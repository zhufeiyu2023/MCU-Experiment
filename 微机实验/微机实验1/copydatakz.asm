DATA SEGMENT
INPUT DB 0AH,0DH,'If you want to exit please enter Q or q'
      DB 0AH,0DH,'Please enter other to copy string',0AH,0DH,'$'
INPUTMESS      DB 0AH,0AH,'Please enter source str:',0AH,0DH,'$' 
CHGLINEO       DB 0AH,0DH,'source:'
BUF            DB 100;缓冲区
               DB ?
               DB 100 DUP(0)
OUTPUTMESS     DB 0AH,0DH,'Already copy string from src to dst:'
               DB 0AH,0DH,'Src string:$'
BUF1           DB 100 DUP(0)
CHGLINE        DB 0AH,0DH,'Dest string:'
BUF2           DB 100 DUP(?)
DATA           ENDS

STACK1         SEGMENT STACK
               DB 20 DUP(?)
STACK1         ENDS

CODE        SEGMENT
              ASSUME DS:DATA,SS:STACK1,CS:CODE
START:      MOV      AX,DATA
            MOV      DS,AX
L0:     LEA      DX,INPUT           ;输入提示
        MOV      AH,9
        INT      21H
        MOV      AH,08H
        INT      21H  
            CMP      AL,'Q'
            JE       EXIT
            CMP      AL,'q'
            JE       EXIT
            LEA      DX,INPUTMESS
            MOV      AH,9
            INT      21H
            LEA      DX,BUF
            MOV      AH,10;读取字符串到buf缓冲区
            INT      21H
            LEA      DI,BUF+2
            LEA      SI,BUF1
            MOV      CX,0
NEXT:       MOV      DL,[DI]
            INC      DI
            CMP      DL,0DH;比较结果，影响标志位
            JNE      AA;非0转移到AA
            JMP      END0
AA:         MOV      [SI],DL
            INC      SI
            INC      CX
            JMP      NEXT
EXIT:       MOV      AX,4C00H
            INT      21H
END0:   MOV      BYTE PTR [SI],'$'
            INC      CX
            MOV      BP,CX    
            MOV      SI,OFFSET BUF1   ;建立源地址指针
            MOV      DI,OFFSET BUF2   ;建立目标地址指针
            MOV      CX,BP            ;字节数送入CX寄存器
L1:    MOV      AL,[SI]          ; 取源数据一个字节送入AL中
            MOV      [DI],AL          ;将源数据送入目标地址单元中
            INC      SI
            INC      DI
            DEC      CX
            JNZ      L1               ;判断是否传送完毕
            LEA      DX,OUTPUTMESS
            MOV      AH,9
            INT      21H
            LEA      DX,BUF1
            MOV      AH,9
            INT      21H
            LEA      DX,CHGLINE
            MOV      AH,9
            INT      21H
            JMP      L0
CODE        ENDS
            END      START
               
                
                                
 