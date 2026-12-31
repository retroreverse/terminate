; Low-level services for BitCrc.
code    segment byte public
        assume  cs:code,ds:data
        public  BitCrcUpdateBitCrc2
        public  BitCrcUpdateBitCrc4
code    ends
data    segment word public
        extrn   BitCArea:word
        extrn   BitCArea2:word
        extrn   BitCArea3:word
        extrn   BitCArea4:word
        extrn   BitCArea5:word
        extrn   ErrTArea2:word
        extrn   ErrTArea3:word
        extrn   BitCArea6:word
        extrn   ExecArea23:word
        extrn   BitCArea9:dword
        extrn   BitCArea12:dword
        extrn   BitCArea16:byte
        extrn   BitCArea17:byte
        extrn   BitCArea18:word
data    ends
code    segment byte public
Branch    db 4 dup (0)
Branch2    db 4 dup (0)
Branch3:
        push ax
        push ds
        mov ax,seg data
        mov ds,ax
        mov byte ptr BitCArea17,1
        pop ds
        pop ax
        jmp dword ptr cs:Branch
Branch4:
        push ax
        push ds
        mov ax,seg data
        mov ds,ax
        mov byte ptr BitCArea17,1
        pop ds
        pop ax
        jmp dword ptr cs:Branch2
; Bit Crc Update Bit Crc.
BitCrcUpdateBitCrc2:
        mov ax,cs
        add ax,word ptr BitCArea18
        push ds
        mov ds,ax
        mov ah,35h
        mov al,2
        int 21h                         ; DOS services
        mov word ptr BitCArea,bx
        mov word ptr BitCArea2,es
        mov ah,35h
        mov al,75h
        int 21h                         ; DOS services
        mov word ptr BitCArea3,bx
        mov word ptr BitCArea4,es
        push cs
        pop ds
        mov dx,offset Branch3
        mov ax,2502h
        int 21h                         ; DOS services
        mov dx,offset Branch4
        mov ax,2575h
        int 21h                         ; DOS services
        pop ds
        retn
Branch5:
        sti
        mov ax,0C8h
        pop cx
        pop bx
        pop dx
; Bit Crc Update Bit Crc.
BitCrcUpdateBitCrc4:
        mov dx,seg data
        mov ds,dx
        mov dx,bx
        or dx,cx
        jne Branch6
        jmp near ptr Branch7
Branch6:
        cmp byte ptr BitCArea17,1
        je Branch8
        cmp ax,0C8h
        je Branch9
        cmp ax,0CAh
        je Branch8
        cmp ax,0CBh
        je Branch8
        cmp ax,0D7h
        je Branch10
        cmp ax,0D0h
        jae Branch8
        cmp ax,0CCh
        ja Branch9
        jmp short Branch10
Branch9:
        mov es,bx
        mov di,cx
        mov dx,word ptr es:[di]
        mov si,2
        cmp dl,0F7h
        je Branch11
        cmp dl,9Bh
        je Branch8
        cmp dl,0D8h
        jb Branch10
        cmp dl,0DFh
        ja Branch10
Branch8:
        jmp short Branch7
Branch11:
        mov dl,dh
        push cx
        mov cl,6
        shr dl,cl
        pop cx
        cmp dl,3
        je Branch12
        or dl,dl
        je Branch13
        xor dh,dh
        add si,dx
        jmp short Branch12
Branch13:
        and dh,7
        cmp dh,6
        jne Branch12
        add si,2
Branch12:
        add cx,si
Branch10:
        mov word ptr ErrTArea2,ax
        push bx
        push cx
        cmp byte ptr BitCArea16,0
        jne Branch14
        mov ax,word ptr BitCArea5
Branch15:
        or ax,ax
        je Branch16
        mov es,ax
        cmp bx,word ptr es:[10h]
        je Branch17
        mov ax,word ptr es:[14h]
        jmp short Branch15
Branch17:
        mov bx,es
Branch16:
        sub bx,word ptr ExecArea23
        sub bx,10h
        jmp short Branch18
Branch14:
        mov es,bx
        mov bx,word ptr es:[0]
Branch18:
        mov word ptr BitCArea6,bx
        mov word ptr ErrTArea3,cx
        les di,dword ptr BitCArea9
        mov ax,es
        or ax,di
        je Branch19
        call dword ptr BitCArea9
        or al,al
        jne Branch19
        pop cx
        pop bx
        mov ax,word ptr ErrTArea2
        jmp short Branch7
Branch19:
        retf
Branch7:
        jmp dword ptr BitCArea12
code    ends
        end
