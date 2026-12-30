; Async Professional UART layer.
.286
DATA    SEGMENT WORD PUBLIC
        EXTRN AsynArea78:BYTE
        EXTRN AsynArea79:BYTE
        EXTRN AsynArea80:BYTE
        EXTRN AsynArea81:BYTE
        EXTRN AsynArea82:BYTE
        EXTRN AsynArea83:BYTE
        EXTRN AsynArea84:BYTE
        EXTRN AsynArea85:BYTE
DATA    ENDS
CODE    SEGMENT BYTE PUBLIC
        ASSUME CS:CODE,DS:DATA
        PUBLIC AsynProfUpdateAsynProf29
        PUBLIC AsynProfUpdateAsynProf30
        PUBLIC AsynProfUpdateAsynProf31
        PUBLIC AsynProfUpdateAsynProf32
        PUBLIC AsynProfUpdateAsynProf33
        PUBLIC AsynProfUpdateAsynProf34
        PUBLIC AsynProfUpdateAsynProf35
        PUBLIC AsynProfUpdateAsynProf36
        PUBLIC AsynProfUpdateAsynProf37
        PUBLIC AsynProfUpdateAsynProf38
        PUBLIC AsynProfUpdateAsynProf39

AsynProfUpdateAsynProf29 LABEL FAR
        push ax
        push bx
        push cx
        push dx
        push ds
        push es
        push di
        mov ax,DATA
        mov ds,ax
        lds bx,dword ptr AsynArea78
        jmp short Branch
        nop
AsynProfUpdateAsynProf30 LABEL FAR
        push ax
        push bx
        push cx
        push dx
        push ds
        push es
        push di
        mov ax,DATA
        mov ds,ax
        lds bx,dword ptr AsynArea79
        jmp short Branch
AsynProfUpdateAsynProf31 LABEL FAR
        push ax
        push bx
        push cx
        push dx
        push ds
        push es
        push di
        mov ax,DATA
        mov ds,ax
        lds bx,dword ptr AsynArea80
        jmp short Branch
AsynProfUpdateAsynProf32 LABEL FAR
        push ax
        push bx
        push cx
        push dx
        push ds
        push es
        push di
        mov ax,DATA
        mov ds,ax
        lds bx,dword ptr AsynArea81
        jmp short Branch
AsynProfUpdateAsynProf33 LABEL FAR
        push ax
        push bx
        push cx
        push dx
        push ds
        push es
        push di
        mov ax,DATA
        mov ds,ax
        lds bx,dword ptr AsynArea82
        jmp short Branch
AsynProfUpdateAsynProf34 LABEL FAR
        push ax
        push bx
        push cx
        push dx
        push ds
        push es
        push di
        mov ax,DATA
        mov ds,ax
        lds bx,dword ptr AsynArea83
        jmp short Branch
AsynProfUpdateAsynProf35 LABEL FAR
        push ax
        push bx
        push cx
        push dx
        push ds
        push es
        push di
        mov ax,DATA
        mov ds,ax
        lds bx,dword ptr AsynArea84
        jmp short Branch
AsynProfUpdateAsynProf36 LABEL FAR
        push ax
        push bx
        push cx
        push dx
        push ds
        push es
        push di
        mov ax,DATA
        mov ds,ax
        lds bx,dword ptr AsynArea85
        jmp short Branch
Branch:
        mov dx,word ptr [bx]
        mov cx,dx
        cld
        add dx,2
        in al,dx
        shr ax,1
        jb Branch2
Branch3:
        rcl ax,1
        push ax
        and ax,6
        mov di,ax
        jmp word ptr cs:[Branch4+di]
Branch4   dw Branch5,Branch6,Branch7,Branch8
Branch2:
        jmp near ptr Branch9
Branch8:
        mov dx,cx
        add dx,5
        in al,dx
        or byte ptr [bx+52h],al
        test al,10h
        je Branch10
        mov byte ptr [bx+59h],1
Branch10:
        jmp near ptr Branch11
Branch7:
        mov dx,cx
        in al,dx
        mov byte ptr [bx+63h],al
        test byte ptr [bx+54h],2
        je Branch12
        cmp al,byte ptr [bx+58h]
        jne Branch13
        mov byte ptr [bx+55h],1
        jmp near ptr Branch14
Branch13:
        cmp al,byte ptr [bx+57h]
        jne Branch12
        mov byte ptr [bx+55h],0
        cmp word ptr [bx+0Ah],0
        je Branch14
        push ds
        push bx
        call near ptr AsynProfUpdateAsynProf37
        jmp short Branch14
Branch12:
        test byte ptr [bx+54h],1
        je Branch15
        mov ax,word ptr [bx+6]
        cmp ax,word ptr [bx+0Eh]
        jl Branch15
        cmp byte ptr [bx+56h],0
        jne Branch15
        mov byte ptr [bx+56h],1
        mov ah,byte ptr [bx+58h]
        mov di,ds
        mov es,di
        call near ptr AsynProfUpdateAsynProf38
Branch15:
        test byte ptr [bx+68h],3
        je Branch16
        mov ax,word ptr [bx+6]
        cmp ax,word ptr [bx+12h]
        jb Branch16
        test byte ptr [bx+69h],1
        jne Branch16
        mov al,byte ptr [bx+68h]
        xor byte ptr [bx+51h],al
        mov byte ptr [bx+69h],1
        mov al,byte ptr [bx+51h]
        mov dx,cx
        add dx,4
        out dx,al
Branch16:
        mov ax,word ptr [bx+4]
        cmp ax,word ptr [bx+6]
        jbe Branch17
        mov al,byte ptr [bx+63h]
        les di,dword ptr [bx+1Eh]
        stosb
        inc word ptr [bx+6]
        mov word ptr [bx+1Eh],di
        cmp di,word ptr [bx+26h]
        jb Branch14
        mov ax,word ptr [bx+1Ah]
        mov word ptr [bx+1Eh],ax
Branch14:
        pop ax
        test ax,0C0h
        je Branch18
        push ax
        mov dx,cx
        add dx,5
        in al,dx
        or byte ptr [bx+52h],al
        test ax,1
        je Branch19
        jmp near ptr Branch7
Branch19:
        jmp short Branch11
Branch17:
        inc word ptr [bx+0Ch]
        jmp short Branch11
Branch6:
        mov byte ptr [bx+5Ah],1
        mov dx,cx
        add dx,5
        in al,dx
        or byte ptr [bx+52h],al
        cmp word ptr [bx+0Ah],0
        je Branch20
        test byte ptr [bx+64h],3
        jne Branch20
        push ds
        push bx
        call near ptr AsynProfUpdateAsynProf37
        jmp short Branch11
Branch20:
        sub dx,4
        mov al,0Dh
        out dx,al
        mov byte ptr [bx+5Ch],0
        jmp short Branch11
Branch5:
        mov dx,cx
        add dx,6
        in al,dx
        mov ah,byte ptr [bx+50h]
        and ah,0Bh
        or al,ah
        mov byte ptr [bx+50h],al
        cmp word ptr [bx+0Ah],0
        je Branch11
        push ds
        push bx
        call near ptr AsynProfUpdateAsynProf37
Branch11:
        pop ax
Branch18:
        mov dx,cx
        add dx,2
        in al,dx
        shr ax,1
        jb Branch9
        jmp near ptr Branch3
Branch9:
        mov al,20h
        test word ptr [bx+2],1000h
        je Branch21
        out 0A0h,al
Branch21:
        out 20h,al
        cmp byte ptr [bx+5Fh],1
        je Branch22
        mov dx,cx
        inc dx
        in al,dx
        mov ah,al
        xor al,al
        out dx,al
        mov al,ah
        out dx,al
Branch22:
        pop di
        pop es
        pop ds
        pop dx
        pop cx
        pop bx
        pop ax
        iret
AsynProfUpdateAsynProf37 LABEL NEAR
        push bp
        mov bp,sp
        push ds
        mov ds,word ptr [bp+6]
        mov bx,word ptr [bp+4]
        mov ah,byte ptr [bx+50h]
        xor ah,byte ptr [bx+65h]
        mov al,byte ptr [bx+66h]
        and al,ah
        je Branch23
        mov byte ptr [bx+64h],1
        jmp short Branch24
Branch23:
        test byte ptr [bx+54h],2
        je Branch25
        cmp byte ptr [bx+55h],1
        mov byte ptr [bx+64h],2
        je Branch24
Branch25:
        mov dx,word ptr [bx]
        inc dx
        mov al,0Fh
        out dx,al
        mov byte ptr [bx+5Ch],1
        les di,dword ptr [bx+32h]
        mov ah,byte ptr es:[di]
        call near ptr AsynProfUpdateAsynProf38
        mov byte ptr [bx+64h],0
        dec word ptr [bx+0Ah]
        inc word ptr [bx+32h]
        mov ax,word ptr [bx+32h]
        cmp ax,word ptr [bx+36h]
        jne Branch24
        mov ax,word ptr [bx+2Ah]
        mov word ptr [bx+32h],ax
Branch24:
        pop ds
        pop bp
        retn 4
AsynProfUpdateAsynProf38 LABEL NEAR
        cmp byte ptr [bx+5Ch],1
        jne Branch26
        mov byte ptr [bx+5Ah],0
Branch26:
        mov dx,word ptr [bx]
        add dx,5
Branch27:
        in al,dx
        test al,20h
        je Branch27
        mov al,ah
        mov dx,word ptr [bx]
        out dx,al
        retn
AsynProfUpdateAsynProf39 LABEL NEAR
        push bp
        mov bp,sp
        push ds
        mov ds,word ptr [bp+8]
        mov bx,word ptr [bp+6]
        mov ah,byte ptr [bp+4]
        call near ptr AsynProfUpdateAsynProf38
        pop ds
        pop bp
        retn 6

CODE    ENDS
        END
