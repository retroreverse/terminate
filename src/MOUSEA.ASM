; Mouse events and text coordinates.
code    segment byte public
        assume  cs:code,ds:data
        public  ResetMouse
        public  ShowPointer
        public  HidePointer
        public  SetMouseWindow
        public  SetMouseHandler
        public  MouseEvent
        public  MouseCol
        public  MouseRow
        public  SetMousePos
        public  MousePress
        public  MouseRelease
code    ends
data    segment word public
        extrn   MousBuf:word
        extrn   DefNum3:word
        extrn   MousFlag:byte
        extrn   MousFlag2:byte
        extrn   MousFlag3:byte
        extrn   SetuFlag2:byte
        extrn   KeysFlag6:byte
        extrn   MousFlag4:byte
        extrn   Flag58:byte
        extrn   MousFlag5:byte
        extrn   Flag60:byte
        extrn   Flag61:byte
        extrn   Flag62:byte
        extrn   Flag63:byte
        extrn   MousFlag6:byte
        extrn   MousFlag7:byte
        extrn   MousFlag8:byte
data    ends
code    segment byte public

; Reset Mouse.
ResetMouse:
        mov byte ptr MousFlag5,0
        mov byte ptr MousFlag4,0
        mov byte ptr MousFlag6,0
        mov byte ptr Flag58,0
        mov word ptr DefNum3,0
        mov word ptr MousBuf,0
        mov byte ptr MousFlag,0
        mov byte ptr MousFlag2,0
        mov byte ptr MousFlag3,0
        mov ax,3533h
        int 21h                         ; DOS services
        mov ax,es
        or bx,ax
        je Branch
        mov ax,0
        int 33h                         ; Mouse driver
        cmp ax,0FFFFh
        jne Branch
        inc byte ptr MousFlag4
        mov byte ptr Flag58,bl
Branch:
        retf

; Show Pointer.
ShowPointer:
        cmp byte ptr MousFlag4,1
        je Branch2
        xor ax,ax
        retf
Branch2:
        mov byte ptr MousFlag5,1
        mov ax,1
        int 33h                         ; Mouse driver
        retf

; Hide Pointer.
HidePointer:
        mov byte ptr MousFlag5,0
        cmp byte ptr MousFlag4,1
        je Branch3
        xor ax,ax
        retf
Branch3:
        mov ax,2
        int 33h                         ; Mouse driver
        retf
Branch4:
        dec bl
        mov al,8
        mul bl
        retn
Branch5:
        dec bl
        mov al,8
        cmp byte ptr MousFlag7,50h
        jae Branch6
        mov al,10h
Branch6:
        mul bl
        retn
        db 0C3h
Branch7:
        push bx
        cmp ax,0
        jg Branch8
        mov al,byte ptr Flag61
        jmp short Branch9
Branch8:
        mov bl,8
        div bl
Branch9:
        sub al,byte ptr Flag61
        inc al
        pop bx
        retn
Branch10:
        push bx
        cmp ax,0
        jg Branch11
        mov al,byte ptr Flag60
        jmp short Branch12
Branch11:
        mov bl,8
        cmp byte ptr MousFlag7,50h
        jae Branch13
        mov bl,10h
Branch13:
        div bl
Branch12:
        sub al,byte ptr Flag60
        inc al
        pop bx
        retn

; Set Mouse Window.
SetMouseWindow:
        cmp byte ptr MousFlag4,1
        je Branch14
        xor ax,ax
        retf 8
Branch14:
        push bp
        mov bp,sp
        mov bl,byte ptr [bp+0Ch]
        dec bl
        mov bh,byte ptr [bp+8]
        dec bh
        cmp bl,bh
        ja Branch15
        cmp bh,byte ptr MousFlag7
        jae Branch15
        mov al,byte ptr [bp+0Ah]
        dec al
        mov ah,byte ptr [bp+6]
        dec ah
        cmp al,ah
        ja Branch15
        cmp ah,byte ptr MousFlag8
        jae Branch15
        mov byte ptr Flag60,bl
        mov byte ptr Flag61,al
        inc bh
        mov byte ptr Flag62,bh
        inc ah
        mov byte ptr Flag63,ah
        inc bl
        call near ptr Branch5
        mov cx,ax
        mov bl,byte ptr [bp+8]
        call near ptr Branch5
        mov dx,ax
        mov ax,7
        int 33h                         ; Mouse driver
        mov bl,byte ptr [bp+0Ah]
        call near ptr Branch4
        mov cx,ax
        mov bl,byte ptr [bp+6]
        call near ptr Branch4
        mov dx,ax
        mov ax,8
        int 33h                         ; Mouse driver
Branch15:
        mov sp,bp
        pop bp
        retf 8
Branch16:
        cmp byte ptr MousFlag4,1
        je Branch17
        xor ax,ax
        retf
Branch17:
        xor bx,bx
        mov ax,15h
        int 33h                         ; Mouse driver
        mov ax,bx
        retf
Branch18:
        cmp byte ptr MousFlag4,1
        je Branch19
        xor ax,ax
        retf 4
Branch19:
        push bp
        mov bp,sp
        les dx,dword ptr [bp+6]
        mov ax,16h
        int 33h                         ; Mouse driver
        mov sp,bp
        pop bp
        retf 4
Branch20:
        cmp byte ptr MousFlag4,1
        je Branch21
        xor ax,ax
        retf 4
Branch21:
        push bp
        mov bp,sp
        les dx,dword ptr [bp+6]
        mov ax,17h
        int 33h                         ; Mouse driver
        mov sp,bp
        pop bp
        retf 4

; Set Mouse Handler.
SetMouseHandler:
        cmp byte ptr MousFlag4,1
        je Branch22
        xor ax,ax
        retf 6
Branch22:
        push bp
        mov bp,sp
        mov cx,word ptr [bp+0Ah]
        les dx,dword ptr [bp+6]
        mov ax,0Ch
        int 33h                         ; Mouse driver
        mov sp,bp
        pop bp
        retf 6

; Mouse Event.
MouseEvent:
        push ax
        push bx
        push cx
        push dx
        push si
        push di
        push ds
        push es
        push bp
        mov si,seg DATA
        mov ds,si
        push ax
        mov byte ptr MousFlag2,al
        mov byte ptr MousFlag3,bl
        mov ax,cx
        call near ptr Branch10
        mov byte ptr SetuFlag2,al
        mov ax,dx
        call near ptr Branch7
        mov byte ptr KeysFlag6,al
        pop ax
        test byte ptr MousFlag,al
        je Branch23
        les di,dword ptr MousBuf
        mov si,es
        or si,di
        je Branch23
        call dword ptr MousBuf
Branch23:
        pop bp
        pop es
        pop ds
        pop di
        pop si
        pop dx
        pop cx
        pop bx
        pop ax
        retf
Branch24:
        cmp byte ptr MousFlag4,1
        je Branch25
        xor ax,ax
        retf 0Ch
Branch25:
        push bp
        mov bp,sp
        mov ax,3
        int 33h                         ; Mouse driver
        mov al,bl
        les di,dword ptr [bp+6]
        stosb
        mov ax,cx
        call near ptr Branch10
        les di,dword ptr [bp+0Eh]
        stosb
        mov ax,dx
        call near ptr Branch7
        les di,dword ptr [bp+0Ah]
        stosb
        mov sp,bp
        pop bp
        retf 0Ch

; Mouse Col.
MouseCol:
        cmp byte ptr MousFlag4,1
        je Branch26
        xor ax,ax
        retf
Branch26:
        mov ax,3
        int 33h                         ; Mouse driver
        mov ax,cx
        call near ptr Branch10
        mov byte ptr SetuFlag2,al
        retf

; Mouse Row.
MouseRow:
        cmp byte ptr MousFlag4,1
        je Branch27
        xor ax,ax
        retf
Branch27:
        mov ax,3
        int 33h                         ; Mouse driver
        mov ax,dx
        call near ptr Branch7
        mov byte ptr KeysFlag6,al
        retf

; Set Mouse Pos.
SetMousePos:
        cmp byte ptr MousFlag4,1
        je Branch28
        xor ax,ax
        retf 4
Branch28:
        push bp
        mov bp,sp
        mov cl,byte ptr [bp+6]
        add cl,byte ptr Flag61
        cmp cl,byte ptr Flag63
        ja Branch29
        mov bl,byte ptr [bp+8]
        add bl,byte ptr Flag60
        cmp bl,byte ptr Flag62
        ja Branch29
        call near ptr Branch5
        mov bl,cl
        mov cx,ax
        call near ptr Branch4
        mov dx,ax
        mov ax,4
        int 33h                         ; Mouse driver
        push cs
        call near ptr MouseCol
        push cs
        call near ptr MouseRow
Branch29:
        mov sp,bp
        pop bp
        retf 4

; Mouse Press.
MousePress:
        cmp byte ptr MousFlag4,1
        je Branch30
        xor ax,ax
        retf 0Eh
Branch30:
        push bp
        mov bp,sp
        mov bl,byte ptr [bp+12h]
        dec bl
        xor bh,bh
        mov ax,5
        int 33h                         ; Mouse driver
        les di,dword ptr [bp+0Eh]
        mov word ptr es:[di],bx
        mov ax,cx
        call near ptr Branch10
        les di,dword ptr [bp+0Ah]
        stosb
        mov ax,dx
        call near ptr Branch7
        les di,dword ptr [bp+6]
        stosb
        xor al,al
        or bx,bx
        je Branch31
        inc al
Branch31:
        mov sp,bp
        pop bp
        retf 0Eh

; Mouse Release.
MouseRelease:
        cmp byte ptr MousFlag4,1
        je Branch32
        xor ax,ax
        retf 0Eh
Branch32:
        push bp
        mov bp,sp
        mov bl,byte ptr [bp+12h]
        dec bl
        xor bh,bh
        mov ax,6
        int 33h                         ; Mouse driver
        les di,dword ptr [bp+0Eh]
        mov word ptr es:[di],bx
        mov ax,cx
        call near ptr Branch10
        les di,dword ptr [bp+0Ah]
        stosb
        mov ax,dx
        call near ptr Branch7
        les di,dword ptr [bp+6]
        stosb
        xor al,al
        or bx,bx
        je Branch33
        inc al
Branch33:
        mov sp,bp
        pop bp
        retf 0Eh
Branch34:
        xor bx,bx
        jmp short Branch35
Branch36:
        mov bx,1
Branch35:
        cmp byte ptr MousFlag4,1
        je Branch37
        xor ax,ax
        retf 4
Branch37:
        push bp
        mov bp,sp
        mov cx,word ptr [bp+8]
        mov dx,word ptr [bp+6]
        mov ax,0Ah
        int 33h                         ; Mouse driver
        mov sp,bp
        pop bp
        retf 4
Branch38:
        cmp byte ptr MousFlag4,1
        je Branch39
        xor ax,ax
        retf 8
Branch39:
        push bp
        mov bp,sp
        mov ax,0Bh
        int 33h                         ; Mouse driver
        les di,dword ptr [bp+0Ah]
        mov word ptr es:[di],cx
        les di,dword ptr [bp+6]
        mov word ptr es:[di],dx
        mov sp,bp
        pop bp
        retf 8
Branch40:
        cmp byte ptr MousFlag4,1
        je Branch41
        xor ax,ax
        retf 4
Branch41:
        push bp
        mov bp,sp
        mov ax,7FFFh
        mov cx,word ptr [bp+8]
        and cx,ax
        mov dx,word ptr [bp+6]
        and dx,ax
        mov ax,0Fh
        int 33h                         ; Mouse driver
        mov sp,bp
        pop bp
        retf 4
Branch42:
        cmp byte ptr MousFlag4,1
        je Branch43
        xor ax,ax
        retf 2
Branch43:
        push bp
        mov bp,sp
        mov bl,byte ptr [bp+6]
        xor bh,bh
        mov ax,1Dh
        int 33h                         ; Mouse driver
        mov sp,bp
        pop bp
        retf 2
Branch44:
        cmp byte ptr MousFlag4,1
        je Branch45
        xor ax,ax
        retf
Branch45:
        mov ax,1Eh
        int 33h                         ; Mouse driver
        mov ax,bx
        retf
code    ends
        end
