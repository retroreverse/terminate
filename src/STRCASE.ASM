; Low-level services for MouseDrv.
code    segment byte public
        assume  cs:code,ds:data
        public  ResetMouse
        public  ShowPointer
        public  HidePointer
        public  SetMouseWindow
        public  SetMouseHandler
        public  GetMouseDrv5
        public  GetMouseDrv6
        public  UpdateMouseDrv3
        public  GetMouseDrv4
code    ends
data    segment word public
        extrn   MousArea:word
        extrn   MousArea2:word
        extrn   MousArea3:byte
        extrn   MousArea4:byte
        extrn   MousArea5:byte
        extrn   SessArea3:byte
        extrn   MouseKeys:byte
        extrn   MousArea6:byte
        extrn   MousArea7:byte
        extrn   MousArea8:byte
        extrn   MousArea9:byte
        extrn   MousArea10:byte
        extrn   MousArea11:byte
        extrn   MousArea12:byte
        extrn   MousArea14:byte
        extrn   OpCrArea20:byte
        extrn   OpCrArea21:byte
data    ends
code    segment byte public
; Reset Mouse.
ResetMouse:
        mov byte ptr MousArea8,0
        mov byte ptr MousArea6,0
        mov byte ptr MousArea14,0
        mov byte ptr MousArea7,0
        mov word ptr MousArea2,0
        mov word ptr MousArea,0
        mov byte ptr MousArea3,0
        mov byte ptr MousArea4,0
        mov byte ptr MousArea5,0
        mov ax,3533h
        int 21h                         ; DOS services
        mov ax,es
        or bx,ax
        je Branch
        mov ax,0
        int 33h                         ; Mouse driver
        cmp ax,0FFFFh
        jne Branch
        inc byte ptr MousArea6
        mov byte ptr MousArea7,bl
Branch:
        retf
; Show Pointer.
ShowPointer:
        cmp byte ptr MousArea6,1
        je Branch2
        xor ax,ax
        retf
Branch2:
        mov byte ptr MousArea8,1
        mov ax,1
        int 33h                         ; Mouse driver
        retf
; Hide Pointer.
HidePointer:
        mov byte ptr MousArea8,0
        cmp byte ptr MousArea6,1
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
        cmp byte ptr OpCrArea20,50h
        jae Branch6
        mov al,10h
Branch6:
        mul bl
        retn
Branch7:
        retn
Branch8:
        push bx
        cmp ax,0
        jg Branch9
        mov al,byte ptr MousArea10
        jmp short Branch10
Branch9:
        mov bl,8
        div bl
Branch10:
        sub al,byte ptr MousArea10
        inc al
        pop bx
        retn
Branch11:
        push bx
        cmp ax,0
        jg Branch12
        mov al,byte ptr MousArea9
        jmp short Branch13
Branch12:
        mov bl,8
        cmp byte ptr OpCrArea20,50h
        jae Branch14
        mov bl,10h
Branch14:
        div bl
Branch13:
        sub al,byte ptr MousArea9
        inc al
        pop bx
        retn
; Set Mouse Window.
SetMouseWindow:
        cmp byte ptr MousArea6,1
        je Branch15
        xor ax,ax
        retf 8
Branch15:
        push bp
        mov bp,sp
        mov bl,byte ptr [bp+0Ch]
        dec bl
        mov bh,byte ptr [bp+8]
        dec bh
        cmp bl,bh
        ja Branch16
        cmp bh,byte ptr OpCrArea20
        jae Branch16
        mov al,byte ptr [bp+0Ah]
        dec al
        mov ah,byte ptr [bp+6]
        dec ah
        cmp al,ah
        ja Branch16
        cmp ah,byte ptr OpCrArea21
        jae Branch16
        mov byte ptr MousArea9,bl
        mov byte ptr MousArea10,al
        inc bh
        mov byte ptr MousArea11,bh
        inc ah
        mov byte ptr MousArea12,ah
        inc bl
        call Branch5
        mov cx,ax
        mov bl,byte ptr [bp+8]
        call Branch5
        mov dx,ax
        mov ax,7
        int 33h                         ; Mouse driver
        mov bl,byte ptr [bp+0Ah]
        call Branch4
        mov cx,ax
        mov bl,byte ptr [bp+6]
        call Branch4
        mov dx,ax
        mov ax,8
        int 33h                         ; Mouse driver
Branch16:
        mov sp,bp
        pop bp
        retf 8
Branch17:
        cmp byte ptr MousArea6,1
        je Branch18
        xor ax,ax
        retf
Branch18:
        xor bx,bx
        mov ax,15h
        int 33h                         ; Mouse driver
        mov ax,bx
        retf
Branch19:
        cmp byte ptr MousArea6,1
        je Branch20
        xor ax,ax
        retf 4
Branch20:
        push bp
        mov bp,sp
        les dx,dword ptr [bp+6]
        mov ax,16h
        int 33h                         ; Mouse driver
        mov sp,bp
        pop bp
        retf 4
Branch21:
        cmp byte ptr MousArea6,1
        je Branch22
        xor ax,ax
        retf 4
Branch22:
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
        cmp byte ptr MousArea6,1
        je Branch23
        xor ax,ax
        retf 6
Branch23:
        push bp
        mov bp,sp
        mov cx,word ptr [bp+0Ah]
        les dx,dword ptr [bp+6]
        mov ax,0Ch
        int 33h                         ; Mouse driver
        mov sp,bp
        pop bp
        retf 6
Branch24:
        push ax
        push bx
        push cx
        push dx
        push si
        push di
        push ds
        push es
        push bp
        mov si,seg data
        mov ds,si
        push ax
        cmp al,1
        je Branch25
        and al,0FEh
Branch25:
        mov byte ptr MousArea4,al
        mov byte ptr MousArea5,bl
        mov ax,cx
        call Branch11
        mov byte ptr SessArea3,al
        mov ax,dx
        call Branch8
        mov byte ptr MouseKeys,al
        pop ax
        test byte ptr MousArea3,al
        je Branch26
        les di,dword ptr MousArea
        mov si,es
        or si,di
        je Branch26
        call dword ptr MousArea
Branch26:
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
Branch27:
        cmp byte ptr MousArea6,1
        je Branch28
        xor ax,ax
        retf 0Ch
Branch28:
        push bp
        mov bp,sp
        mov ax,3
        int 33h                         ; Mouse driver
        mov al,bl
        les di,dword ptr [bp+6]
        stosb
        mov ax,cx
        call Branch11
        les di,dword ptr [bp+0Eh]
        stosb
        mov ax,dx
        call Branch8
        les di,dword ptr [bp+0Ah]
        stosb
        mov sp,bp
        pop bp
        retf 0Ch
; Get Mouse Drv.
GetMouseDrv5:
        cmp byte ptr MousArea6,1
        je Branch29
        xor ax,ax
        retf
Branch29:
        mov ax,3
        int 33h                         ; Mouse driver
        mov ax,cx
        call Branch11
        mov byte ptr SessArea3,al
        retf
; Get Mouse Drv.
GetMouseDrv6:
        cmp byte ptr MousArea6,1
        je Branch30
        xor ax,ax
        retf
Branch30:
        mov ax,3
        int 33h                         ; Mouse driver
        mov ax,dx
        call Branch8
        mov byte ptr MouseKeys,al
        retf
; Update Mouse Drv.
UpdateMouseDrv3:
        cmp byte ptr MousArea6,1
        je Branch31
        xor ax,ax
        retf 4
Branch31:
        push bp
        mov bp,sp
        mov cl,byte ptr [bp+6]
        add cl,byte ptr MousArea10
        cmp cl,byte ptr MousArea12
        ja Branch32
        mov bl,byte ptr [bp+8]
        add bl,byte ptr MousArea9
        cmp bl,byte ptr MousArea11
        ja Branch32
        call Branch5
        mov bl,cl
        mov cx,ax
        call Branch4
        mov dx,ax
        mov ax,4
        int 33h                         ; Mouse driver
        push cs
        call near ptr GetMouseDrv5
        push cs
        call near ptr GetMouseDrv6
Branch32:
        mov sp,bp
        pop bp
        retf 4
Branch33:
        cmp byte ptr MousArea6,1
        je Branch34
        xor ax,ax
        retf 0Eh
Branch34:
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
        call Branch11
        les di,dword ptr [bp+0Ah]
        stosb
        mov ax,dx
        call Branch8
        les di,dword ptr [bp+6]
        stosb
        xor al,al
        or bx,bx
        je Branch35
        inc al
Branch35:
        mov sp,bp
        pop bp
        retf 0Eh
; Get Mouse Drv.
GetMouseDrv4:
        cmp byte ptr MousArea6,1
        je Branch36
        xor ax,ax
        retf 0Eh
Branch36:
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
        call Branch11
        les di,dword ptr [bp+0Ah]
        stosb
        mov ax,dx
        call Branch8
        les di,dword ptr [bp+6]
        stosb
        xor al,al
        or bx,bx
        je Branch37
        inc al
Branch37:
        mov sp,bp
        pop bp
        retf 0Eh
Branch38:
        xor bx,bx
        jmp short Branch39
Branch40:
        mov bx,1
Branch39:
        cmp byte ptr MousArea6,1
        je Branch41
        xor ax,ax
        retf 4
Branch41:
        push bp
        mov bp,sp
        mov cx,word ptr [bp+8]
        mov dx,word ptr [bp+6]
        mov ax,0Ah
        int 33h                         ; Mouse driver
        mov sp,bp
        pop bp
        retf 4
Branch42:
        cmp byte ptr MousArea6,1
        je Branch43
        xor ax,ax
        retf 8
Branch43:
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
Branch44:
        cmp byte ptr MousArea6,1
        je Branch45
        xor ax,ax
        retf 4
Branch45:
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
Branch46:
        cmp byte ptr MousArea6,1
        je Branch47
        xor ax,ax
        retf 2
Branch47:
        push bp
        mov bp,sp
        mov bl,byte ptr [bp+6]
        xor bh,bh
        mov ax,1Dh
        int 33h                         ; Mouse driver
        mov sp,bp
        pop bp
        retf 2
Branch48:
        cmp byte ptr MousArea6,1
        je Branch49
        xor ax,ax
        retf
Branch49:
        mov ax,1Eh
        int 33h                         ; Mouse driver
        mov ax,bx
        retf
code    ends
        end
