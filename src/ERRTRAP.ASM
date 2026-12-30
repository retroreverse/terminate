; Report DOS and run-time errors.
code    segment byte public
        assume  cs:code,ds:data
        public  RunErrTrap2
        public  RunErrTrap3
        public  SetErrTrap
code    ends
data    segment word public
        extrn   ErrTTotal:dword
        extrn   ErrTTotal2:dword
        extrn   ErrTFlag5:byte
        extrn   ErrTFlag6:byte
        extrn   ErrTNum2:word
        extrn   ErrorAddr:word
        extrn   ExitCode:word
        extrn   OvrLoadList:word
        extrn   PrefixSeg:word
data    ends
code    segment byte public
Saved   dd 0
Saved2   dd 0
Branch:
        push ax
        push ds
        mov ax,seg DATA
        mov ds,ax
        mov byte ptr ErrTFlag6,1
        pop ds
        pop ax
        jmp dword ptr cs:Saved
Branch2:
        push ax
        push ds
        mov ax,seg DATA
        mov ds,ax
        mov byte ptr ErrTFlag6,1
        pop ds
        pop ax
        jmp dword ptr cs:Saved2

; Run Err Trap.
RunErrTrap2:
        mov ax,cs
        add ax,word ptr ErrTNum2
        push ds
        mov ds,ax
        mov ah,35h
        mov al,2
        int 21h                         ; DOS services
        mov word ptr ds:Saved,bx
        mov word ptr ds:Saved+2,es
        mov ah,35h
        mov al,75h
        int 21h                         ; DOS services
        mov word ptr ds:Saved2,bx
        mov word ptr ds:Saved2+2,es
        push cs
        pop ds
        mov dx,offset Branch
        mov ax,2502h
        int 21h                         ; DOS services
        mov dx,offset Branch2
        mov ax,2575h
        int 21h                         ; DOS services
        pop ds
        retn

; Run Err Trap.
RunErrTrap3:
        sti
        mov ax,0C8h
        pop cx
        pop bx
        pop dx
; Set Err Trap.
SetErrTrap:
        mov dx,seg DATA
        mov ds,dx
        mov dx,bx
        or dx,cx
        jne Branch3
        jmp near ptr Branch4
Branch3:
        cmp byte ptr ErrTFlag6,1
        je Branch5
        cmp ax,0C8h
        je Branch6
        cmp ax,0CAh
        je Branch5
        cmp ax,0CBh
        je Branch5
        cmp ax,0D0h
        jae Branch5
        cmp ax,0CCh
        ja Branch6
        jmp short Branch7
Branch6:
        mov es,bx
        mov di,cx
        mov dx,word ptr es:[di]
        mov si,2
        cmp dl,0F7h
        je Branch8
        cmp dl,09Bh
        je Branch5
        cmp dl,0D8h
        jb Branch7
        cmp dl,0DFh
        ja Branch7
Branch5:
        jmp short Branch4
Branch8:
        mov dl,dh
        push cx
        mov cl,6
        shr dl,cl
        pop cx
        cmp dl,3
        je Branch9
        or dl,dl
        je Branch10
        xor dh,dh
        add si,dx
        jmp short Branch9
Branch10:
        and dh,7
        cmp dh,6
        jne Branch9
        add si,2
Branch9:
        add cx,si
Branch7:
        mov word ptr ExitCode,ax
        push bx
        push cx
        cmp byte ptr ErrTFlag5,0
        jne Branch11
        mov ax,word ptr OvrLoadList
Branch12:
        or ax,ax
        je Branch13
        mov es,ax
        cmp bx,word ptr es:[10h]
        je Branch14
        mov ax,word ptr es:[14h]
        jmp short Branch12
Branch14:
        mov bx,es
Branch13:
        sub bx,word ptr PrefixSeg
        sub bx,10h
        jmp short Branch15
        nop
Branch11:
        mov es,bx
        mov bx,word ptr es:[0]
Branch15:
        mov word ptr ErrorAddr+2,bx
        mov word ptr ErrorAddr,cx
        les di,dword ptr ErrTTotal
        mov ax,es
        or ax,di
        je Branch16
        call dword ptr ErrTTotal
        or al,al
        jne Branch16
        pop cx
        pop bx
        mov ax,word ptr ExitCode
        jmp short Branch4
Branch16:
        retf
Branch4:
        jmp dword ptr ErrTTotal2
code    ends
        end
