; File and text file helpers.
.286
DATA    SEGMENT WORD PUBLIC
        EXTRN DosError:BYTE
        EXTRN FileArea109:BYTE
        EXTRN FileArea110:BYTE
        EXTRN FileArea111:BYTE
        EXTRN FileArea112:BYTE
        EXTRN FileArea113:BYTE
DATA    ENDS
CODE    SEGMENT BYTE PUBLIC
        ASSUME CS:CODE,DS:DATA
        PUBLIC FileTextGetFileText9
        PUBLIC FileTextUpdateFileText7

        mov ah,19h
        int 21h                         ; DOS services
        mov dl,al
        mov ah,0Eh
        int 21h                         ; DOS services
        xor ah,ah
        retf
        mov bx,sp
        mov dl,byte ptr ss:[bx+4]
        cmp dl,7Ah
        ja Branch
        cmp dl,61h
        jb Branch2
        sub dl,20h
Branch2:
        sub dl,41h
        mov bl,dl
        inc bl
        call near ptr FileTextUpdateFileText7
        jb Branch
        mov ah,0Eh
        int 21h                         ; DOS services
Branch:
        retf 2
        mov ah,19h
        int 21h                         ; DOS services
        add al,41h
        retf
Branch3:
        mov bx,sp
        push ds
        push bp
        mov dx,word ptr ss:[bx+0Eh]
        inc dl
        mov si,21FEh
        add si,di
        cmp dl,byte ptr [si]
        jne Branch4
        cmp byte ptr [si+2],0
        je Branch5
        jmp short Branch6
Branch4:
        mov byte ptr [si],dl
        push bx
        push di
        mov ah,36h
        int 21h                         ; DOS services
        pop di
        pop bx
        cmp ax,0FFFFh
        jne Branch7
        mov word ptr DosError,0Fh
        xor al,al
        pop bp
        pop ds
        retf 12
Branch7:
        mul dx
        or dl,dh
        mov byte ptr [si+2],dl
        je Branch5
Branch6:
        les ax,dword ptr ss:[bx+0Ah]
        mov word ptr FileArea109,ax
        mov word ptr FileArea110,es
        mov ax,word ptr ss:[bx+8]
        mov word ptr FileArea111,ax
        les ax,dword ptr ss:[bx+4]
        mov word ptr FileArea112,ax
        mov word ptr FileArea113,es
        mov cx,0FFFFh
        mov ax,word ptr ss:[bx+0Eh]
        mov bx,0DB82h
        jmp short Branch8
Branch5:
        mov ax,word ptr ss:[bx+0Eh]
        mov cx,word ptr ss:[bx+8]
        mov dx,word ptr ss:[bx+0Ah]
        lds bx,dword ptr ss:[bx+4]
Branch8:
        shr di,1
        jb Branch9
        int 25h
        jmp short Branch10
Branch9:
        int 26h
Branch10:
        mov bl,0
        jb Branch11
        xor ax,ax
        inc bl
Branch11:
        jmp short Branch12
Branch13:
        iret
Branch12:
        push cs
        call near ptr Branch13
        pop bp
        pop ds
        mov word ptr DosError,ax
        mov al,bl
        retf 12
        xor di,di
        jmp near ptr Branch3
        mov di,1
        jmp near ptr Branch3
        push bp
        mov bp,sp
        mov dl,byte ptr [bp+16h]
        or dl,dl
        je Branch14
        mov bl,dl
        call near ptr FileTextUpdateFileText7
        jb Branch15
Branch14:
        mov ah,36h
        int 21h                         ; DOS services
        cmp ax,0FFFFh
        je Branch15
        cld
        les di,dword ptr [bp+6]
        stosw
        les di,dword ptr [bp+0Ah]
        mov ax,cx
        stosw
        les di,dword ptr [bp+0Eh]
        mov ax,dx
        stosw
        les di,dword ptr [bp+12h]
        mov ax,bx
        stosw
        mov ax,1
Branch16:
        mov sp,bp
        pop bp
        retf 18
Branch15:
        xor ax,ax
        jmp short Branch16
FileTextGetFileText9 LABEL FAR
        mov bx,sp
        mov bl,byte ptr ss:[bx+4]
        cmp bl,7Ah
        ja Branch17
        cmp bl,61h
        jb Branch18
        sub bl,20h
Branch18:
        sub bl,41h
        inc bl
        xor ax,ax
        call near ptr FileTextUpdateFileText7
        jae Branch17
        mov al,1
Branch17:
        retf 2
FileTextUpdateFileText7 LABEL NEAR
        push ax
        push bx
        push cx
        push dx
        mov dl,bl
        mov ah,30h
        int 21h                         ; DOS services
        xchg ah,al
        cmp ax,302h
        jb Branch19
        mov bl,dl
        or bl,bl
        je Branch19
        cmp bl,2
        ja Branch20
        mov ax,440Eh
        int 21h                         ; DOS services
        jb Branch19
        or al,al
        je Branch19
        cmp al,bl
        je Branch19
        stc
        jmp short Branch20
Branch19:
        clc
Branch20:
        pop dx
        pop cx
        pop bx
        pop ax
        retn

CODE    ENDS
        END
