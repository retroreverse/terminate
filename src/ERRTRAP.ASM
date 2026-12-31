; Report DOS and run-time errors.
code    segment byte public
        assume  cs:code,ds:data
        public  RunErrTrap2
        public  RunErrTrap3
        public  SetErrTrap
code    ends
data    segment word public
        extrn   FaxDBuf:word
        extrn   DefNum:word
        extrn   FaxDBuf2:word
        extrn   DefNum2:word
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
Branch:
        add byte ptr [bx][si],al
        add byte ptr [bx][si],al
Branch2:
        add byte ptr [bx][si],al
        add byte ptr [bx][si],al
        push ax
        push ds
        mov ax,seg DATA
        mov ds,ax
        mov byte ptr ErrTFlag6,1
        pop ds
        pop ax
        jmp dword ptr cs:Branch
Branch3:
        push ax
        push ds
        mov ax,seg DATA
        mov ds,ax
        mov byte ptr ErrTFlag6,1
        pop ds
        pop ax
        jmp dword ptr cs:Branch2

; Run Err Trap.
RunErrTrap2:
        mov ax,cs
        add ax,word ptr ErrTNum2
        push ds
        mov ds,ax
        mov ah,35h
        mov al,2
        int 21h                         ; DOS services
        mov word ptr FaxDBuf,bx
        mov word ptr DefNum,es
        mov ah,35h
        mov al,75h
        int 21h                         ; DOS services
        mov word ptr FaxDBuf2,bx
        mov word ptr DefNum2,es
        push cs
        pop ds
        mov dx,168h
        mov ax,2502h
        int 21h                         ; DOS services
        mov dx,17Bh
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
        jne Branch4
        jmp near ptr Branch5
Branch4:
        cmp byte ptr ErrTFlag6,1
        je Branch6
        cmp ax,0C8h
        je Branch7
        cmp ax,0CAh
        je Branch6
        cmp ax,0CBh
        je Branch6
        cmp ax,0D0h
        jae Branch6
        cmp ax,0CCh
        ja Branch7
        jmp short Branch8
Branch7:
        mov es,bx
        mov di,cx
        mov dx,word ptr es:[di]
        mov si,2
        cmp dl,0F7h
        je Branch9
        cmp dl,09Bh
        je Branch6
        cmp dl,0D8h
        jb Branch8
        cmp dl,0DFh
        ja Branch8
Branch6:
        jmp short Branch5
Branch9:
        mov dl,dh
        push cx
        mov cl,6
        shr dl,cl
        pop cx
        cmp dl,3
        je Branch10
        or dl,dl
        je Branch11
        xor dh,dh
        add si,dx
        jmp short Branch10
Branch11:
        and dh,7
        cmp dh,6
        jne Branch10
        add si,2
Branch10:
        add cx,si
Branch8:
        mov word ptr ExitCode,ax
        push bx
        push cx
        cmp byte ptr ErrTFlag5,0
        jne Branch12
        mov ax,word ptr OvrLoadList
Branch13:
        or ax,ax
        je Branch14
        mov es,ax
        cmp bx,word ptr es:[10h]
        je Branch15
        mov ax,word ptr es:[14h]
        jmp short Branch13
Branch15:
        mov bx,es
Branch14:
        sub bx,word ptr PrefixSeg
        sub bx,10h
        jmp short Branch16
        nop
Branch12:
        mov es,bx
        mov bx,word ptr es:[0]
Branch16:
        mov word ptr ErrorAddr+2,bx
        mov word ptr ErrorAddr,cx
        les di,dword ptr ErrTTotal
        mov ax,es
        or ax,di
        je Branch17
        call dword ptr ErrTTotal
        or al,al
        jne Branch17
        pop cx
        pop bx
        mov ax,word ptr ExitCode
        jmp short Branch5
Branch17:
        retf
Branch5:
        jmp dword ptr ErrTTotal2
code    ends
        end
