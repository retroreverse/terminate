; Low-level services for CostComp.
code    segment byte public
        assume  cs:code,ds:data
        public  CostCompGetCostComp9
code    ends
data    segment word public
        extrn   CostLimit:byte
        extrn   CostArea8:word
        extrn   CostArea9:word
        extrn   CostArea10:word
        extrn   CostArea11:word
        extrn   CostArea12:word
        extrn   DosStatus:word
data    ends
code    segment byte public
Branch:
        mov ah,19h
        int 21h                         ; DOS services
        mov dl,al
        mov ah,0Eh
        int 21h                         ; DOS services
        xor ah,ah
        retf
Branch2:
        mov bx,sp
        mov dl,byte ptr ss:[bx+4]
        cmp dl,7Ah
        ja Branch3
        cmp dl,61h
        jb Branch4
        sub dl,20h
Branch4:
        sub dl,41h
        mov bl,dl
        inc bl
        call Branch5
        jb Branch3
        mov ah,0Eh
        int 21h                         ; DOS services
Branch3:
        retf 2
Branch6:
        mov ah,19h
        int 21h                         ; DOS services
        add al,41h
        retf
Branch7:
        mov bx,sp
        push ds
        push bp
        mov dx,word ptr ss:[bx+0Eh]
        inc dl
        mov si,offset CostLimit
        add si,di
        cmp dl,byte ptr [si]
        jne Branch8
        cmp byte ptr [si+2],0
        je Branch9
        jmp short Branch10
Branch8:
        mov byte ptr [si],dl
        push bx
        push di
        mov ah,36h
        int 21h                         ; DOS services
        pop di
        pop bx
        cmp ax,0FFFFh
        jne Branch11
        mov word ptr DosStatus,0Fh
        xor al,al
        pop bp
        pop ds
        retf 0Ch
Branch11:
        mul dx
        or dl,dh
        mov byte ptr [si+2],dl
        je Branch9
Branch10:
        les ax,dword ptr ss:[bx+0Ah]
        mov word ptr CostArea8,ax
        mov word ptr CostArea9,es
        mov ax,word ptr ss:[bx+8]
        mov word ptr CostArea10,ax
        les ax,dword ptr ss:[bx+4]
        mov word ptr CostArea11,ax
        mov word ptr CostArea12,es
        mov cx,0FFFFh
        mov ax,word ptr ss:[bx+0Eh]
        mov bx,offset CostArea8
        jmp short Branch12
Branch9:
        mov ax,word ptr ss:[bx+0Eh]
        mov cx,word ptr ss:[bx+8]
        mov dx,word ptr ss:[bx+0Ah]
        lds bx,dword ptr ss:[bx+4]
Branch12:
        shr di,1
        jb Branch13
        int 25h
        jmp short Branch14
Branch13:
        int 26h
Branch14:
        mov bl,0
        jb Branch15
        xor ax,ax
        inc bl
Branch15:
        jmp short Branch16
Branch17:
        iret
Branch16:
        push cs
        call Branch17
        pop bp
        pop ds
        mov word ptr DosStatus,ax
        mov al,bl
        retf 0Ch
Branch18:
        xor di,di
        jmp near ptr Branch7
Branch19:
        mov di,1
        jmp near ptr Branch7
Branch20:
        push bp
        mov bp,sp
        mov dl,byte ptr [bp+16h]
        or dl,dl
        je Branch21
        mov bl,dl
        call Branch5
        jb Branch22
Branch21:
        mov ah,36h
        int 21h                         ; DOS services
        cmp ax,0FFFFh
        je Branch22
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
Branch23:
        mov sp,bp
        pop bp
        retf 12h
Branch22:
        xor ax,ax
        jmp short Branch23
; Cost Comp Get Cost Comp.
CostCompGetCostComp9:
        mov bx,sp
        mov bl,byte ptr ss:[bx+4]
        cmp bl,7Ah
        ja Branch24
        cmp bl,61h
        jb Branch25
        sub bl,20h
Branch25:
        sub bl,41h
        inc bl
        xor ax,ax
        call Branch5
        jae Branch24
        mov al,1
Branch24:
        retf 2
Branch5:
        push ax
        push bx
        push cx
        push dx
        mov dl,bl
        mov ah,30h
        int 21h                         ; DOS services
        xchg ah,al
        cmp ax,302h
        jb Branch26
        mov bl,dl
        or bl,bl
        je Branch26
        cmp bl,2
        ja Branch27
        mov ax,440Eh
        int 21h                         ; DOS services
        jb Branch26
        or al,al
        je Branch26
        cmp al,bl
        je Branch26
        stc
        jmp short Branch27
Branch26:
        clc
Branch27:
        pop dx
        pop cx
        pop bx
        pop ax
        retn
code    ends
        end
