; String helpers.
.286
DATA    SEGMENT WORD PUBLIC
        EXTRN OpCrArea9:BYTE
        EXTRN StriArea9:BYTE
        EXTRN StriArea10:BYTE
DATA    ENDS
CODE    SEGMENT BYTE PUBLIC
        ASSUME CS:CODE,DS:DATA
        PUBLIC StriHelpUpdateStriHelp3
        PUBLIC StriHelpUpdateStriHelp4
        PUBLIC StriHelpGetStriHelp10
        PUBLIC StriHelpGetStriHelp11
        PUBLIC StriHelpGetStriHelp12
        PUBLIC StriHelpUpdateStriHelp5

StriHelpUpdateStriHelp3 LABEL NEAR
        push bp
        mov bp,sp
        sub sp,22h
        mov ah,30h
        int 21h                         ; DOS services
        cmp al,2
        jbe Branch
        mov ax,3800h
        mov dx,sp
        push ds
        push ss
        pop ds
        int 21h                         ; DOS services
        pop ds
        jb Branch
        mov ax,word ptr [bp-0Eh]
        mov word ptr StriArea10,ax
        mov ax,word ptr [bp-10h]
        mov word ptr StriArea9,ax
Branch:
        mov sp,bp
        pop bp
        retn
StriHelpUpdateStriHelp4 LABEL FAR
        push bx
        cmp al,80h
        jb Branch2
        cmp al,0A5h
        ja Branch3
        sub al,80h
        mov bx,0DB8Ch
        push ds
        push ax
        mov ax,DATA
        mov ds,ax
        pop ax
        xlat
        pop ds
        jmp short Branch3
Branch2:
        cmp al,61h
        jb Branch3
        cmp al,7Ah
        ja Branch3
        sub al,20h
Branch3:
        pop bx
        retf
StriHelpGetStriHelp10 LABEL FAR
        mov bx,sp
        mov al,byte ptr ss:[bx+4]
        push cs
        call near ptr StriHelpUpdateStriHelp4
        retf 2
Branch4:
        push bx
        cmp al,80h
        jb Branch5
        cmp al,0A5h
        ja Branch6
        sub al,80h
        mov bx,2228h
        push ds
        push ax
        mov ax,DATA
        mov ds,ax
        pop ax
        xlat
        pop ds
        jmp short Branch6
Branch5:
        cmp al,41h
        jb Branch6
        cmp al,5Ah
        ja Branch6
        add al,20h
Branch6:
        pop bx
        retf
        mov bx,sp
        mov al,byte ptr ss:[bx+4]
        push cs
        call near ptr Branch4
        retf 2
StriHelpGetStriHelp11 LABEL FAR
        mov dx,695h
        jmp short Branch7
StriHelpGetStriHelp12 LABEL FAR
        mov dx,662h
Branch7:
        mov bx,sp
        push ds
        cld
        lds si,dword ptr ss:[bx+4]
        les di,dword ptr ss:[bx+8]
        lodsb
        stosb
        xor ch,ch
        mov cl,al
        jcxz Branch8
Branch9:
        lodsb
        push cs
        call dx
        stosb
        loop Branch9
Branch8:
        pop ds
        retf 4
StriHelpUpdateStriHelp5 LABEL FAR
        push bp
        mov bp,sp
        push ds
        mov al,byte ptr OpCrArea9
        lds si,dword ptr [bp+0Ch]
        les di,dword ptr [bp+8]
        mov cx,word ptr [bp+6]
        jcxz Branch10
        mov dx,ds
        mov bx,es
        cmp al,1
        jb Branch11
        cmp bx,dx
        je Branch12
        jmp short Branch13
Branch11:
        cmp bx,dx
        je Branch12
        push cx
        mov ax,si
        mov cl,4
        shr ax,cl
        add dx,ax
        and si,0Fh
        mov ax,di
        mov cl,4
        shr ax,cl
        add bx,ax
        and di,0Fh
        pop cx
        mov ds,dx
        mov es,bx
        cmp dx,bx
        ja Branch13
        jb Branch14
Branch12:
        cmp si,di
        ja Branch13
Branch14:
        std
        add si,cx
        add di,cx
        dec si
        dec di
        test di,1
        jne Branch15
        movsb
        dec cx
Branch15:
        dec si
        dec di
        shr cx,1
        rep movsw
        jae Branch10
        inc si
        inc di
        jmp short Branch16
Branch13:
        cld
        test di,1
        je Branch17
        movsb
        dec cx
Branch17:
        shr cx,1
        rep movsw
        jae Branch10
Branch16:
        movsb
Branch10:
        pop ds
        pop bp
        retf 10

CODE    ENDS
        END
