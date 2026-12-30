; Report DOS and run-time errors.
.286
DATA    SEGMENT WORD PUBLIC
        EXTRN ErrorAddr:BYTE
        EXTRN ExitCode:BYTE
        EXTRN ErrTArea3:BYTE
        EXTRN ErrTArea6:BYTE
        EXTRN ErrTArea10:BYTE
        EXTRN ErrTArea11:BYTE
        EXTRN ErrTArea12:BYTE
        EXTRN OvrLoadList:BYTE
        EXTRN PrefixSeg:BYTE
DATA    ENDS
CODE    SEGMENT BYTE PUBLIC
        ASSUME CS:CODE,DS:DATA
        PUBLIC RunErrTrap2
        PUBLIC RunErrorUpdateRunError6
        PUBLIC SetErrTrap

Branch LABEL BYTE
        DB 0
        DB 0
Branch2 LABEL BYTE
        DB 0
        DB 0
Branch3 LABEL BYTE
        DB 0
        DB 0
Branch4 LABEL BYTE
        DB 0
        DB 0
Branch5:
        push ax
        push ds
        mov ax,DATA
        mov ds,ax
        mov byte ptr ErrTArea11,1
        pop ds
        pop ax
        jmp dword ptr cs:[Branch]
Branch6:
        push ax
        push ds
        mov ax,DATA
        mov ds,ax
        mov byte ptr ErrTArea11,1
        pop ds
        pop ax
        jmp dword ptr cs:[Branch3]
RunErrTrap2 LABEL NEAR
        mov ax,cs
        add ax,word ptr ErrTArea12
        push ds
        mov ds,ax
        mov ah,35h
        mov al,2
        int 21h                         ; DOS services
        mov word ptr ds:[Branch],bx
        mov word ptr ds:[Branch2],es
        mov ah,35h
        mov al,75h
        int 21h                         ; DOS services
        mov word ptr ds:[Branch3],bx
        mov word ptr ds:[Branch4],es
        push cs
        pop ds
        mov dx,OFFSET Branch5
        mov ax,2502h
        int 21h                         ; DOS services
        mov dx,OFFSET Branch6
        mov ax,2575h
        int 21h                         ; DOS services
        pop ds
        retn
RunErrorUpdateRunError6 LABEL FAR
        sti
        mov ax,0C8h
        pop cx
        pop bx
        pop dx
SetErrTrap LABEL FAR
        mov dx,DATA
        mov ds,dx
        mov dx,bx
        or dx,cx
        jne Branch7
        jmp near ptr Branch8
Branch7:
        cmp byte ptr ErrTArea11,1
        je Branch9
        cmp ax,0C8h
        je Branch10
        cmp ax,0CAh
        je Branch9
        cmp ax,0CBh
        je Branch9
        cmp ax,0D7h
        je Branch11
        cmp ax,0D0h
        jae Branch9
        cmp ax,0CCh
        ja Branch10
        jmp short Branch11
Branch10:
        mov es,bx
        mov di,cx
        mov dx,word ptr es:[di]
        mov si,2
        cmp dl,0F7h
        je Branch12
        cmp dl,9Bh
        je Branch9
        cmp dl,0D8h
        jb Branch11
        cmp dl,0DFh
        ja Branch11
Branch9:
        jmp short Branch8
Branch12:
        mov dl,dh
        push cx
        mov cl,6
        shr dl,cl
        pop cx
        cmp dl,3
        je Branch13
        or dl,dl
        je Branch14
        xor dh,dh
        add si,dx
        jmp short Branch13
Branch14:
        and dh,7
        cmp dh,6
        jne Branch13
        add si,2
Branch13:
        add cx,si
Branch11:
        mov word ptr ExitCode,ax
        push bx
        push cx
        cmp byte ptr ErrTArea10,0
        jne Branch15
        mov ax,word ptr OvrLoadList
Branch16:
        or ax,ax
        je Branch17
        mov es,ax
        cmp bx,word ptr es:[10h]
        je Branch18
        mov ax,word ptr es:[14h]
        jmp short Branch16
Branch18:
        mov bx,es
Branch17:
        sub bx,word ptr PrefixSeg
        sub bx,10h
        jmp short Branch19
Branch15:
        mov es,bx
        mov bx,word ptr es:[0]
Branch19:
        mov word ptr ds:[22C6h],bx
        mov word ptr ErrorAddr,cx
        les di,dword ptr ErrTArea3
        mov ax,es
        or ax,di
        je Branch20
        call dword ptr ErrTArea3
        or al,al
        jne Branch20
        pop cx
        pop bx
        mov ax,word ptr ExitCode
        jmp short Branch8
Branch20:
        retf
Branch8:
        jmp dword ptr ErrTArea6

CODE    ENDS
        END
