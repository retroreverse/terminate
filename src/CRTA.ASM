; Low-level services for OpCrt.
code    segment byte public
        assume  cs:code,ds:data
        public  UpdateOpCrt
        public  UpdateOpCrt2
        public  UpdateOpCrt3
        public  OpCrtUpdateOpCrt34
        public  UpdateOpCrt4
        public  OpCrtUpdateOpCrt35
        public  UpdateOpCrt5
        public  UpdateOpCrt6
        public  UpdateOpCrt7
        public  UpdateOpCrt8
        public  UpdateOpCrt9
        public  UpdateOpCrt10
        public  UpdateOpCrt11
        public  UpdateOpCrt12
        public  UpdateOpCrt13
        extrn   ExitOpCrt:near
        extrn   GetAdapterType:near
        extrn   FlushScreen:near
code    ends
data    segment word public
        extrn   OpCrArea2:byte
        extrn   OpCrArea3:byte
        extrn   OpCrArea4:byte
        extrn   OpCrArea5:byte
        extrn   OpCrArea6:byte
        extrn   OpCrArea8:byte
        extrn   OpCrArea9:word
        extrn   OpCrArea10:word
        extrn   BiosSeg:word
        extrn   DirectVideo:byte
        extrn   CheckSnow:byte
        extrn   OpCrArea12:byte
        extrn   OpCrArea13:byte
        extrn   UserArea76:byte
        extrn   OpCrArea14:byte
        extrn   OpCrArea15:byte
        extrn   OpCrArea16:byte
        extrn   OpCrArea17:byte
        extrn   OpCrArea18:word
        extrn   OpCrArea19:byte
        extrn   OpCrArea20:byte
        extrn   OpCrArea21:byte
        extrn   OpCrArea22:word
        extrn   OpCrArea23:byte
        extrn   OpCrArea24:byte
        extrn   OpCrArea25:byte
        extrn   OpCrArea26:byte
        extrn   OpCrArea27:byte
        extrn   OpCrArea28:word
        extrn   OpCrArea29:word
        extrn   OpCrArea30:byte
        extrn   OpCrArea31:word
        extrn   OpCrArea33:word
        extrn   OpCrArea34:word
        extrn   OpCrArea35:byte
        extrn   OpCrArea36:word
        extrn   OpCrArea40:byte
        extrn   OpCrArea43:byte
        extrn   OpCrArea44:byte
data    ends
code    segment byte public
Branch    dw seg data
Branch2    db 0FFh,0,1,0FFh,3,3,5,4,4,0FFh,2,2,2
Branch3    db 0,0,0,0,3,3,5,4,4,0,2,2,2
Branch4:
        mov word ptr OpCrArea22,19h
        mov word ptr OpCrArea36,19h
        mov word ptr OpCrArea33,18h
        and word ptr OpCrArea18,0FFh
        mov al,byte ptr OpCrArea4
        cmp al,0FFh
        je Branch5
        cmp al,4
        ja Branch5
        mov byte ptr OpCrArea23,al
        mov byte ptr OpCrArea24,al
        cmp al,2
        jae Branch6
        mov byte ptr OpCrArea24,0
        mov byte ptr OpCrArea23,1
        cmp byte ptr OpCrArea18,7
        jne Branch7
        mov byte ptr OpCrArea23,0
Branch7:
        retn
Branch6:
        jmp short Branch8
Branch5:
        mov ax,1A00h
        push bp
        int 10h                         ; Video BIOS
        pop bp
        cmp al,1Ah
        jne Branch9
        mov dx,bx
        cmp dl,0Ch
        ja Branch9
        mov al,dl
        mov bx,offset Branch2
        xlat byte ptr cs:[bx]
        cmp al,0FFh
        je Branch9
        mov byte ptr OpCrArea23,al
        mov al,dl
        or dh,dh
        je Branch10
        cmp dh,0Ch
        ja Branch10
        cmp dh,dl
        jb Branch10
        mov al,dh
Branch10:
        mov bx,offset Branch3
        xlat byte ptr cs:[bx]
        mov byte ptr OpCrArea24,al
        jmp short Branch8
Branch9:
        mov byte ptr OpCrArea23,3
        mov byte ptr OpCrArea24,3
        mov bx,0FF10h
        mov cx,0FFFFh
        mov ax,1200h
        push bp
        int 10h                         ; Video BIOS
        pop bp
        xor al,al
        cmp cx,0FFFFh
        je Branch11
        cmp bh,1
        ja Branch11
        cmp bh,1
        je Branch12
        cmp byte ptr OpCrArea18,7
        je Branch13
        jmp short Branch8
Branch12:
        cmp byte ptr OpCrArea18,7
        jne Branch13
Branch8:
        mov cx,word ptr BiosSeg
        mov es,cx
        mov cl,byte ptr es:[84h]
        mov byte ptr OpCrArea33,cl
        inc cl
        mov byte ptr OpCrArea22,cl
        mov byte ptr OpCrArea36,cl
        cmp byte ptr OpCrArea21,50h
        ja Branch14
        cmp cl,19h
        je Branch14
        cmp cl,2Bh
        jne Branch15
        cmp byte ptr OpCrArea23,3
        je Branch16
Branch15:
        cmp cl,32h
        jne Branch14
        cmp byte ptr OpCrArea23,4
        jne Branch14
Branch16:
        or word ptr OpCrArea18,100h
Branch14:
        retn
Branch11:
        mov byte ptr OpCrArea24,0
Branch13:
        cmp byte ptr OpCrArea23,3
        jne Branch14
        mov byte ptr OpCrArea23,1
        cmp byte ptr OpCrArea18,7
        jne Branch14
        mov byte ptr OpCrArea23,0
        retn
; Update Op Crt.
UpdateOpCrt:
        cmp byte ptr OpCrArea43,0
        ja Branch17
        cmp byte ptr OpCrArea5,1
        jne Branch18
        mov ah,11h
        int 16h                         ; Keyboard BIOS
        jmp short Branch19
Branch18:
        mov ah,1
        int 16h                         ; Keyboard BIOS
Branch19:
        mov al,0
        je Branch20
Branch17:
        mov al,1
Branch20:
        retf
; Update Op Crt.
UpdateOpCrt2:
        int 28h                         ; DOS idle
        push cs
        call near ptr UpdateOpCrt
        or al,al
        je UpdateOpCrt2
        cmp byte ptr OpCrArea5,1
        jne Branch21
        mov ah,10h
        int 16h                         ; Keyboard BIOS
        cmp al,0E0h
        jne Branch22
        cmp ah,0
        je Branch22
        xor al,al
Branch22:
        retf
Branch21:
        mov ah,0
        int 16h                         ; Keyboard BIOS
        retf
Branch23:
        cmp byte ptr OpCrArea19,0
        je Branch24
        mov byte ptr OpCrArea19,0
Branch25:
        push cs
        call near ptr UpdateOpCrt
        or al,al
        je Branch26
        push cs
        call near ptr UpdateOpCrt2
        jmp short Branch25
Branch26:
        mov al,5Eh
        call Branch27
        mov al,43h
        call Branch27
        mov al,0Dh
        call Branch27
        mov al,0Ah
        call Branch27
        call near ptr ExitOpCrt
Branch24:
        retn
; Update Op Crt.
UpdateOpCrt3:
        mov al,byte ptr OpCrArea43
        mov byte ptr OpCrArea43,0
        or al,al
        jne Branch28
        push cs
        call near ptr UpdateOpCrt2
        or al,al
        jne Branch28
        mov byte ptr OpCrArea43,ah
        or ah,ah
        jne Branch28
        mov al,3
Branch28:
        call Branch23
        retf
Branch29:
        cmp byte ptr OpCrArea12,0
        je Branch30
        cmp byte ptr OpCrArea30,1
        je Branch30
        mov bx,word ptr BiosSeg
        mov es,bx
        xor bx,bx
        mov bl,byte ptr OpCrArea20
        shl bx,1
        mov word ptr es:[bx+50h],dx
        xor ah,ah
        mov al,dh
        mul byte ptr OpCrArea21
        xor dh,dh
        add ax,dx
        shl ax,1
        add ax,word ptr es:[4Eh]
        shr ax,1
        mov bx,ax
        mov dx,word ptr es:[63h]
        mov al,0Eh
        out dx,al
        jmp short Branch31
Branch31:
        mov al,bh
        inc dx
        out dx,al
        jmp short Branch32
Branch32:
        dec dx
        mov al,0Fh
        out dx,al
        jmp short Branch33
Branch33:
        mov al,bl
        inc dx
        out dx,al
        jmp short Branch34
Branch34:
        retn
Branch30:
        mov bh,byte ptr OpCrArea20
        mov ah,2
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retn
Branch35:
        cmp byte ptr OpCrArea12,0
        je Branch36
        cmp byte ptr OpCrArea30,1
        je Branch36
        mov bx,word ptr BiosSeg
        mov es,bx
        xor bx,bx
        mov bl,byte ptr OpCrArea20
        shl bx,1
        mov dx,word ptr es:[bx+50h]
        mov cx,word ptr es:[60h]
        retn
Branch36:
        mov bh,byte ptr OpCrArea20
        mov ah,3
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retn
Branch37:
        call Branch35
        mov ax,cx
        retn
Branch38:
        push cx
Branch39:
        mov cx,0Ah
Branch40:
        loop Branch40
        sub ax,1
        sbb dx,0
        jb Branch41
        cmp bl,byte ptr es:[di]
        je Branch39
Branch41:
        pop cx
        retn
Branch42:
        push ds
        push ax
        mov ds,word ptr cs:Branch
        mov al,byte ptr DirectVideo
        mov byte ptr OpCrArea19,al
        pop ax
        pop ds
        iret
Branch43:
        mov al,byte ptr es:[0E410h]
        mov byte ptr es:[0E41Ch],al
        cld
        lodsw
        mov word ptr es:[di+2Ah],ax
        lodsw
        mov word ptr es:[di+2Ch],ax
        lodsw
        mov word ptr es:[di+20h],ax
        add word ptr es:[di+2Eh],6
        iret
Branch44:
        mov bh,byte ptr OpCrArea20
        mov ah,8
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retn
Branch45:
        call Branch44
        and ah,7Fh
        mov byte ptr UserArea76,ah
        mov byte ptr OpCrArea27,ah
        retn
Branch46:
        mov ah,0Fh
        push bp
        int 10h                         ; Video BIOS
        pop bp
        and al,7Fh
        mov byte ptr OpCrArea18,al
        mov byte ptr OpCrArea21,ah
        mov byte ptr OpCrArea35,ah
        mov byte ptr OpCrArea20,bh
        mov byte ptr OpCrArea26,1
        cmp byte ptr OpCrArea8,0
        je Branch47
        mov byte ptr OpCrArea2,0
Branch47:
        xor dx,dx
        mov cx,word ptr OpCrArea10
        cmp al,7
        je Branch48
        mov cx,word ptr BiosSeg
        mov es,cx
        mov cx,word ptr es:[4Eh]
        shr cx,1
        shr cx,1
        shr cx,1
        shr cx,1
        add cx,0B800h
        cmp byte ptr OpCrArea8,0
        je Branch49
        mov dx,cx
        xor cx,cx
        shl dx,1
        rcl cx,1
        shl dx,1
        rcl cx,1
        shl dx,1
        rcl cx,1
        shl dx,1
        rcl cx,1
        push ax
        mov ax,7
        mov bx,word ptr OpCrArea9
        int 31h
        pop ax
        mov cx,word ptr OpCrArea9
Branch49:
        cmp al,3
        jbe Branch48
        mov byte ptr OpCrArea26,0
Branch48:
        mov word ptr OpCrArea28,cx
        mov word ptr OpCrArea34,cx
        cmp byte ptr OpCrArea2,1
        je Branch50
        mov byte ptr OpCrArea30,0
        retn
Branch50:
        mov es,cx
        xor di,di
        mov ax,0FE00h
        push bp
        int 10h                         ; Video BIOS
        pop bp
        xor al,al
        mov bx,es
        cmp bx,word ptr OpCrArea28
        je Branch51
        mov word ptr OpCrArea28,bx
        mov word ptr OpCrArea34,bx
        inc al
Branch51:
        mov byte ptr OpCrArea30,al
        mov al,byte ptr OpCrArea18
        retn
Branch52:
        mov byte ptr OpCrArea14,dl
        mov byte ptr OpCrArea16,dh
        mov byte ptr OpCrArea15,cl
        mov byte ptr OpCrArea17,ch
        retn
Branch53:
        xor dl,dl
        mov cl,dl
        mov dh,byte ptr OpCrArea21
        dec dh
        mov ch,byte ptr OpCrArea33
        call Branch52
        retn
Branch54:
        cmp byte ptr OpCrArea3,0
        je Branch55
        cmp byte ptr OpCrArea6,20h
        jne Branch55
        mov ah,6
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retn
Branch55:
        cld
        push ds
        push bp
        mov bp,sp
        sub sp,5
        mov byte ptr [bp-4],bh
        mov ah,byte ptr OpCrArea6
        mov byte ptr [bp-5],ah
        mov byte ptr OpCrArea6,20h
        mov ah,dh
        sub ah,ch
        inc ah
        cmp al,ah
        jbe Branch56
        mov al,ah
        jmp short Branch57
Branch56:
        or al,al
        jne Branch57
        mov al,ah
Branch57:
        mov byte ptr [bp-3],al
        sub ah,al
        mov byte ptr [bp-2],ah
        xor ah,ah
        mov al,dl
        sub al,cl
        inc al
        mov byte ptr [bp-1],al
        mov si,ax
        mov bx,word ptr OpCrArea21
        mov al,ch
        mul bx
        xor ch,ch
        add ax,cx
        shl ax,1
        mov di,ax
        shl si,1
        shl bx,1
        mov cx,bx
        sub bx,si
        xor ah,ah
        mov al,byte ptr [bp-3]
        mul cx
        mov si,di
        add si,ax
        mov al,byte ptr OpCrArea13
        mov dx,word ptr OpCrArea28
        mov es,dx
        mov ds,dx
        xor ch,ch
        shr al,1
        jae Branch58
        cmp dh,0B8h
        jne Branch58
        mov dx,3DAh
        cmp byte ptr [bp-2],0
        je Branch59
Branch60:
        mov cl,byte ptr [bp-1]
Branch61:
        cli
Branch62:
        in al,dx
        shr al,1
        jb Branch62
Branch63:
        in al,dx
        shr al,1
        jae Branch63
        movsw
        sti
        loop Branch61
        add di,bx
        add si,bx
        dec byte ptr [bp-2]
        jne Branch60
Branch59:
        mov si,bx
        mov bh,byte ptr [bp-4]
        mov bl,byte ptr [bp-5]
Branch64:
        mov cl,byte ptr [bp-1]
Branch65:
        cli
Branch66:
        in al,dx
        test al,8
        jne Branch67
        shr al,1
        jb Branch66
Branch68:
        in al,dx
        shr al,1
        jae Branch68
Branch67:
        xchg ax,bx
        stosw
        sti
        xchg ax,bx
        loop Branch65
        add di,si
        dec byte ptr [bp-3]
        jne Branch64
        jmp short Branch69
Branch58:
        mov dl,byte ptr [bp-1]
        mov dh,byte ptr [bp-2]
        mov ah,byte ptr [bp-4]
        mov al,byte ptr [bp-5]
        or dh,dh
        je Branch70
Branch71:
        mov cl,dl
        rep movsw
        add di,bx
        add si,bx
        dec dh
        jne Branch71
Branch70:
        mov dh,byte ptr [bp-3]
Branch72:
        mov cl,dl
        rep stosw
        add di,bx
        dec dh
        jne Branch72
Branch69:
        mov sp,bp
        pop bp
        pop ds
        retn
Branch73:
        cmp byte ptr OpCrArea3,0
        je Branch74
        cmp byte ptr OpCrArea6,20h
        jne Branch74
        mov ah,7
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retn
Branch74:
        cld
        push ds
        push bp
        mov bp,sp
        sub sp,5
        mov byte ptr [bp-4],bh
        mov ah,byte ptr OpCrArea6
        mov byte ptr [bp-5],ah
        mov byte ptr OpCrArea6,20h
        mov bl,dh
        sub bl,ch
        inc bl
        cmp al,bl
        jbe Branch75
        mov al,bl
        jmp short Branch76
Branch75:
        or al,al
        jne Branch76
        mov al,bl
Branch76:
        mov byte ptr [bp-3],al
        sub bl,al
        mov byte ptr [bp-2],bl
        xor ah,ah
        mov al,dl
        sub al,cl
        inc al
        mov byte ptr [bp-1],al
        mov si,ax
        mov al,dh
        mov bx,word ptr OpCrArea21
        mul bx
        xor ch,ch
        add ax,cx
        shl ax,1
        mov di,ax
        shl si,1
        shl bx,1
        mov cx,bx
        add bx,si
        xor ah,ah
        mov al,byte ptr [bp-3]
        mul cx
        mov si,di
        sub si,ax
        mov al,byte ptr OpCrArea13
        mov dx,word ptr OpCrArea28
        mov es,dx
        mov ds,dx
        xor ch,ch
        shr al,1
        jae Branch77
        cmp dh,0B8h
        jne Branch77
        mov dx,3DAh
        cmp byte ptr [bp-2],0
        je Branch78
Branch79:
        mov cl,byte ptr [bp-1]
Branch80:
        cli
Branch81:
        in al,dx
        shr al,1
        jb Branch81
Branch82:
        in al,dx
        shr al,1
        jae Branch82
        movsw
        sti
        loop Branch80
        sub di,bx
        sub si,bx
        dec byte ptr [bp-2]
        jne Branch79
Branch78:
        mov si,bx
        mov bh,byte ptr [bp-4]
        mov bl,byte ptr [bp-5]
Branch83:
        mov cl,byte ptr [bp-1]
Branch84:
        cli
Branch85:
        in al,dx
        test al,8
        jne Branch86
        shr al,1
        jb Branch85
Branch87:
        in al,dx
        shr al,1
        jae Branch87
Branch86:
        mov ax,bx
        stosw
        sti
        loop Branch84
        sub di,si
        dec byte ptr [bp-3]
        jne Branch83
        jmp short Branch88
Branch77:
        mov dl,byte ptr [bp-1]
        mov dh,byte ptr [bp-2]
        mov ah,byte ptr [bp-4]
        mov al,byte ptr [bp-5]
        or dh,dh
        je Branch89
Branch90:
        mov cl,dl
        rep movsw
        sub di,bx
        sub si,bx
        dec dh
        jne Branch90
Branch89:
        mov dh,byte ptr [bp-3]
Branch91:
        mov cl,dl
        rep stosw
        sub di,bx
        dec dh
        jne Branch91
Branch88:
        mov sp,bp
        pop bp
        pop ds
        retn
Branch92:
        xor ax,ax
        retf 4
Branch93:
        push di
        mov cl,al
        mov ch,byte ptr UserArea76
        cmp byte ptr OpCrArea12,1
        jne Branch94
        cmp byte ptr OpCrArea26,1
        jne Branch94
        cmp byte ptr OpCrArea30,1
        jne Branch95
        push cx
        mov bh,byte ptr OpCrArea20
        mov ah,3
        push bp
        int 10h                         ; Video BIOS
        pop bp
        pop cx
        jmp short Branch96
Branch95:
        mov bx,word ptr BiosSeg
        mov es,bx
        xor bx,bx
        mov bl,byte ptr OpCrArea20
        shl bx,1
        mov dx,word ptr es:[bx+50h]
Branch96:
        mov al,dh
        xor dh,dh
        mul byte ptr OpCrArea21
        mov di,ax
        add di,dx
        shl di,1
        mov es,word ptr OpCrArea28
        cmp byte ptr OpCrArea13,0
        je Branch97
        mov dx,3DAh
        cli
Branch98:
        in al,dx
        test al,8
        jne Branch97
        shr al,1
        jb Branch98
Branch99:
        in al,dx
        shr al,1
        jae Branch99
Branch97:
        xchg ax,cx
        stosw
        sti
        xchg ax,cx
        jmp short Branch100
Branch94:
        mov al,cl
        mov bl,ch
        mov bh,byte ptr OpCrArea20
        mov cx,1
        mov ah,9
        push bp
        int 10h                         ; Video BIOS
        pop bp
Branch100:
        pop di
        retn
Branch101:
        inc dh
        cmp dh,byte ptr OpCrArea17
        jbe Branch102
        dec dh
        push bx
        push cx
        push di
        push si
        push es
        push dx
        mov bh,byte ptr UserArea76
        mov cx,word ptr OpCrArea14
        mov dx,word ptr OpCrArea16
        mov al,1
        call Branch54
        pop dx
        pop es
        pop si
        pop di
        pop cx
        pop bx
Branch102:
        retn
Branch27:
        push di
        push si
        push bx
        push cx
        push dx
        push es
        push ax
        call Branch35
        pop ax
        cmp al,0Dh
        je Branch103
        cmp al,0Ah
        je Branch104
        cmp al,8
        je Branch105
        cmp al,7
        je Branch106
        push dx
        call Branch93
        pop dx
        inc dl
        cmp dl,byte ptr OpCrArea16
        jbe Branch107
        mov dl,byte ptr OpCrArea14
        jmp short Branch104
Branch106:
        mov ah,0Eh
        push bp
        int 10h                         ; Video BIOS
        pop bp
        jmp short Branch108
Branch105:
        cmp dl,byte ptr OpCrArea14
        je Branch108
        dec dl
        jmp short Branch107
Branch103:
        mov dl,byte ptr OpCrArea14
        jmp short Branch107
Branch104:
        call Branch101
Branch107:
        call Branch29
Branch108:
        pop es
        pop dx
        pop cx
        pop bx
        pop si
        pop di
        retn
Branch109:
        push cx
        mov cx,di
        sub cx,si
        jcxz Branch110
        push dx
        push di
        push ds
        push es
        mov al,bh
        xor bh,bh
        mul byte ptr OpCrArea21
        mov di,ax
        add di,bx
        shl di,1
        mov ah,byte ptr UserArea76
        mov al,byte ptr OpCrArea13
        mov bx,word ptr OpCrArea28
        push es
        pop ds
        mov es,bx
        cld
        or al,al
        je Branch111
        mov dx,3DAh
Branch112:
        lodsb
        mov bx,ax
        cli
Branch113:
        in al,dx
        test al,8
        jne Branch114
        shr al,1
        jb Branch113
Branch115:
        in al,dx
        shr al,1
        jae Branch115
Branch114:
        xchg ax,bx
        stosw
        sti
        xchg ax,bx
        loop Branch112
        jmp short Branch116
Branch111:
        lodsb
        stosw
        loop Branch111
Branch116:
        pop es
        pop ds
        pop di
        pop dx
Branch110:
        pop cx
        retn
Branch117:
        push es
        push di
        push cx
        call Branch35
        pop cx
        pop di
        pop es
        mov bx,dx
        mov si,di
Branch118:
        mov al,byte ptr es:[di]
        cmp al,0Dh
        ja Branch119
        je Branch120
        cmp al,0Ah
        je Branch121
        cmp al,8
        je Branch122
        cmp al,7
        je Branch123
Branch119:
        inc di
        inc dl
        cmp dl,byte ptr OpCrArea16
        jbe Branch124
        call Branch109
        call Branch101
        mov dl,byte ptr OpCrArea14
        jmp short Branch125
Branch123:
        call Branch109
        mov al,7
        call Branch27
        jmp short Branch126
Branch122:
        call Branch109
        cmp dl,byte ptr OpCrArea14
        je Branch126
        dec dl
        jmp short Branch126
Branch121:
        call Branch109
        call Branch101
        jmp short Branch126
Branch120:
        call Branch109
        mov dl,byte ptr OpCrArea14
Branch126:
        inc di
Branch125:
        mov si,di
        mov bx,dx
Branch124:
        loop Branch118
        call Branch109
        call Branch29
        retn
Branch127:
        mov bx,sp
        les di,dword ptr ss:[bx+4]
        mov cx,word ptr es:[di+8]
        jcxz Branch128
        sub word ptr es:[di+8],cx
        les di,dword ptr es:[di+0Ch]
        mov byte ptr OpCrArea6,20h
        cmp byte ptr OpCrArea12,1
        jne Branch129
        cmp byte ptr OpCrArea26,1
        jne Branch129
        call Branch117
        jmp short Branch128
Branch129:
        mov al,byte ptr es:[di]
        call Branch27
        inc di
        loop Branch129
Branch128:
        call Branch23
        xor ax,ax
        retf 4
Branch130:
        push bp
        mov bp,sp
        les di,dword ptr [bp+6]
        mov si,word ptr es:[di+8]
        mov cx,word ptr es:[di+4]
        dec cx
        dec cx
        push cx
        xor bx,bx
        les di,dword ptr es:[di+0Ch]
        mov ax,word ptr OpCrArea29
        or ax,ax
        je Branch131
        cmp ax,cx
        jbe Branch132
Branch131:
        mov word ptr OpCrArea29,cx
Branch132:
        mov byte ptr OpCrArea43,0
        push cs
        call near ptr UpdateOpCrt3
        mov cx,1
        cmp al,8
        je Branch133
        cmp al,13h
        je Branch133
        cmp al,4
        je Branch134
        dec cx
        cmp al,1Bh
        je Branch133
        cmp al,7Fh
        je Branch133
        cmp al,1
        je Branch133
        cmp al,6
        je Branch134
        cmp al,1Ah
        je Branch135
        cmp al,0Dh
        je Branch136
        cmp al,20h
        jb Branch132
        cmp bx,word ptr OpCrArea29
        je Branch132
        mov byte ptr es:[bx+di],al
        call Branch27
        inc bx
        cmp bx,si
        jbe Branch132
        mov si,bx
        jmp short Branch132
Branch137:
        les di,dword ptr [bp+6]
        pop cx
        mov word ptr OpCrArea29,cx
        xor ax,ax
        mov word ptr es:[di+8],ax
        mov word ptr es:[di+0Ah],bx
        mov sp,bp
        pop bp
        retf 4
Branch134:
        cmp bx,si
        je Branch132
        mov al,byte ptr es:[bx+di]
        cmp al,20h
        jb Branch132
        call Branch27
        inc bx
        loop Branch134
Branch138:
        jmp short Branch132
Branch135:
        cmp byte ptr CheckSnow,0
        je Branch132
        mov byte ptr es:[bx+di],al
        inc bx
        jmp short Branch137
Branch133:
        or bx,bx
        je Branch138
        mov al,8
        call Branch27
        mov al,20h
        call Branch27
        mov al,8
        call Branch27
        dec bx
        loop Branch133
        jmp near ptr Branch132
Branch136:
        mov al,0Dh
        call Branch27
        mov al,0Ah
        call Branch27
        mov word ptr es:[bx+di],0A0Dh
        inc bx
        inc bx
        jmp short Branch137
Branch139:
        mov bx,sp
        les di,dword ptr ss:[bx+4]
        mov cx,871h
        mov bx,cx
        mov ax,0A6Dh
        cmp word ptr es:[di+2],0D7B1h
        je Branch140
        mov word ptr es:[di+2],0D7B2h
        mov ax,0A30h
        mov bx,ax
Branch140:
        mov word ptr es:[di+14h],ax
        mov word ptr es:[di+16h],cs
        mov word ptr es:[di+18h],bx
        mov word ptr es:[di+1Ah],cs
        mov word ptr es:[di+1Ch],cx
        mov word ptr es:[di+1Eh],cs
        xor ax,ax
        retf 4
; Op Crt Update Op Crt.
OpCrtUpdateOpCrt34:
        mov bx,sp
        les di,dword ptr ss:[bx+4]
        mov bx,offset Branch139
        mov word ptr es:[di+10h],bx
        mov word ptr es:[di+12h],cs
        mov word ptr es:[di+2],0D7B0h
        mov byte ptr es:[di+30h],0
        lea ax,[di+80h]
        mov word ptr es:[di+0Eh],es
        mov word ptr es:[di+0Ch],ax
        mov ax,80h
        mov word ptr es:[di+4],ax
        dec ax
        dec ax
        mov word ptr OpCrArea29,ax
        retf 4
; Update Op Crt.
UpdateOpCrt4:
        call Branch46
        call Branch4
        call near ptr GetAdapterType
        mov byte ptr OpCrArea25,al
        mov byte ptr OpCrArea13,0
        cmp byte ptr OpCrArea40,1
        je Branch141
        cmp byte ptr OpCrArea23,1
        jne Branch141
        inc byte ptr OpCrArea13
Branch141:
        call Branch53
        retf
Branch142:
        mov es,word ptr BiosSeg
        mov di,6Ch
        sti
        mov bl,byte ptr es:[di]
Branch143:
        cmp bl,byte ptr es:[di]
        je Branch143
        mov ax,0FFE4h
        cwd
        mov bl,byte ptr es:[di]
        call Branch38
        not ax
        not dx
        mov cx,37h
        div cx
        mov word ptr OpCrArea31,ax
        retf
; Op Crt Update Op Crt.
OpCrtUpdateOpCrt35:
        xor al,al
        mov byte ptr OpCrArea43,al
        mov byte ptr OpCrArea19,al
        mov word ptr OpCrArea21,50h
        mov word ptr OpCrArea35,50h
        push cs
        call near ptr UpdateOpCrt4
        mov byte ptr OpCrArea12,0
        call Branch35
        push dx
        mov byte ptr OpCrArea12,1
        call Branch35
        pop ax
        cmp ax,dx
        je Branch144
        mov byte ptr OpCrArea12,0
Branch144:
        call Branch45
        cmp byte ptr OpCrArea8,0
        jne Branch145
        mov dx,offset Branch42
        push ds
        mov ax,cs
        mov ds,ax
        mov ax,251Bh
        int 21h                         ; DOS services
        pop ds
        jmp short Branch146
Branch145:
        mov ax,303h
        mov si,offset Branch43
        mov di,offset OpCrArea44
        push ds
        pop es
        push cs
        pop ds
        int 31h
        push es
        pop ds
        mov ax,201h
        mov bl,1Bh
        int 31h
Branch146:
        push cs
        call Branch142
        retn
Branch147:
        and byte ptr UserArea76,77h
        retf
Branch148:
        or byte ptr UserArea76,8
        retf
Branch149:
        mov al,byte ptr OpCrArea27
        mov byte ptr UserArea76,al
        retf
Branch150:
        mov bx,sp
        mov al,byte ptr ss:[bx+4]
        test al,0F0h
        je Branch151
        and al,0Fh
        or al,80h
Branch151:
        and byte ptr UserArea76,70h
        or byte ptr UserArea76,al
        call near ptr FlushScreen
        retf 2
Branch152:
        mov bx,sp
        mov al,byte ptr ss:[bx+4]
        and al,7
        mov cl,4
        shl al,cl
        and byte ptr UserArea76,8Fh
        or byte ptr UserArea76,al
        call near ptr FlushScreen
        retf 2
; Update Op Crt.
UpdateOpCrt5:
        mov bx,sp
        mov dh,byte ptr ss:[bx+4]
        dec dh
        add dh,byte ptr OpCrArea15
        jb Branch153
        cmp dh,byte ptr OpCrArea17
        ja Branch153
        mov dl,byte ptr ss:[bx+6]
        dec dl
        add dl,byte ptr OpCrArea14
        jb Branch153
        cmp dl,byte ptr OpCrArea16
        ja Branch153
        call Branch29
Branch153:
        call near ptr FlushScreen
        retf 4
Branch154:
        mov bx,sp
        mov dh,byte ptr ss:[bx+4]
        dec dh
        mov dl,byte ptr ss:[bx+6]
        dec dl
        call Branch29
        retf 4
; Update Op Crt.
UpdateOpCrt6:
        call Branch35
        sub dl,byte ptr OpCrArea14
        inc dl
        xor ah,ah
        mov al,dl
        retf
; Update Op Crt.
UpdateOpCrt7:
        call Branch35
        sub dh,byte ptr OpCrArea15
        inc dh
        xor ah,ah
        mov al,dh
        retf
Branch155:
        call Branch46
        call Branch4
        xor ax,ax
        test word ptr OpCrArea18,100h
        je Branch156
        inc ax
Branch156:
        retf
Branch157:
        call Branch4
        mov bx,sp
        mov ch,byte ptr ss:[bx+4]
        mov cl,byte ptr OpCrArea23
        cmp cl,3
        jb Branch158
        mov ax,1112h
        cmp ch,1
        je Branch159
        dec ax
        cmp cl,3
        je Branch159
        mov ax,1114h
Branch159:
        xor bl,bl
        push bp
        int 10h                         ; Video BIOS
        pop bp
        mov ax,word ptr BiosSeg
        mov es,ax
        mov di,87h
        shr ch,1
        jb Branch160
        and byte ptr es:[di],0FEh
        mov cx,607h
        jmp short Branch161
Branch160:
        or byte ptr es:[di],1
        mov cx,507h
Branch161:
        cmp byte ptr OpCrArea18,7
        je Branch162
        mov ah,1
        push bp
        int 10h                         ; Video BIOS
        pop bp
Branch162:
        call Branch4
        mov ah,12h
        mov bl,20h
        push bp
        int 10h                         ; Video BIOS
        pop bp
Branch158:
        retf 2
Branch163:
        call Branch46
        xor ah,ah
        retf
; Update Op Crt.
UpdateOpCrt8:
        mov bx,sp
        mov ax,word ptr BiosSeg
        mov es,ax
        and byte ptr es:[87h],0FEh
        mov ax,word ptr ss:[bx+4]
        push ax
        mov ah,0
        push bp
        int 10h                         ; Video BIOS
        pop bp
        pop ax
        test ax,100h
        je Branch164
        mov al,1
        push ax
        push cs
        call Branch157
Branch164:
        call Branch46
        call Branch4
        call Branch53
        cmp byte ptr OpCrArea26,0
        jne Branch165
        call Branch45
Branch165:
        retf 2
; Update Op Crt.
UpdateOpCrt9:
        call near ptr FlushScreen
        mov bx,sp
        mov dl,byte ptr ss:[bx+0Ah]
        mov dh,byte ptr ss:[bx+6]
        mov cl,byte ptr ss:[bx+8]
        mov ch,byte ptr ss:[bx+4]
        dec dl
        dec dh
        dec cl
        dec ch
        cmp cl,ch
        ja Branch166
        cmp dl,dh
        ja Branch166
        cmp dh,byte ptr OpCrArea21
        jae Branch166
        cmp ch,byte ptr OpCrArea22
        jae Branch166
        call Branch52
        mov dx,word ptr OpCrArea14
        call Branch29
Branch166:
        retf 8
; Update Op Crt.
UpdateOpCrt10:
        mov bh,byte ptr UserArea76
        mov cx,word ptr OpCrArea14
        mov dx,word ptr OpCrArea16
        xor al,al
        call Branch54
        mov dx,word ptr OpCrArea14
        call Branch29
        call near ptr FlushScreen
        retf
; Update Op Crt.
UpdateOpCrt11:
        mov bx,sp
        mov cx,word ptr ss:[bx+4]
        jcxz Branch167
        mov es,word ptr BiosSeg
        xor di,di
        mov bl,byte ptr es:[di]
Branch168:
        mov ax,word ptr OpCrArea31
        xor dx,dx
        call Branch38
        loop Branch168
Branch167:
        retf 2
Branch169:
        mov bx,sp
        mov ch,byte ptr ss:[bx+6]
        mov cl,byte ptr ss:[bx+4]
        mov ah,1
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retf 4
Branch170:
        call Branch37
        retf
Branch171:
        call Branch37
        xor al,al
        xchg ah,al
        retf
Branch172:
        call Branch37
        xor ah,ah
        retf
Branch173:
        call Branch35
        inc dl
        xor ah,ah
        mov al,dl
        retf
Branch174:
        call Branch35
        inc dh
        xor ah,ah
        mov al,dh
        retf
Branch175:
        call Branch35
        inc dl
        inc dh
        mov ax,dx
        retf
Branch176:
        cmp byte ptr OpCrArea5,1
        jne Branch177
        mov ah,12h
        int 16h                         ; Keyboard BIOS
        jmp short Branch178
Branch177:
        mov ah,2
        int 16h                         ; Keyboard BIOS
Branch178:
        xor ah,ah
        retf
Branch179:
        mov bx,sp
        xor dx,dx
        cmp byte ptr OpCrArea5,1
        jne Branch180
        mov ah,11h
        int 16h                         ; Keyboard BIOS
        je Branch181
        cmp al,0E0h
        jne Branch182
        xor al,al
        jmp short Branch182
Branch180:
        mov ah,1
        int 16h                         ; Keyboard BIOS
        je Branch181
Branch182:
        inc dx
        les di,dword ptr ss:[bx+4]
        mov word ptr es:[di],ax
Branch181:
        mov ax,dx
        retf 4
; Update Op Crt.
UpdateOpCrt12:
        mov bx,sp
        mov bx,word ptr ss:[bx+4]
        mov ax,34DCh
        mov dx,12h
        cmp dx,bx
        jae Branch183
        div bx
        mov bx,ax
        in al,61h
        test al,3
        jne Branch184
        or al,3
        out 61h,al
        mov al,0B6h
        out 43h,al
Branch184:
        mov al,bl
        out 42h,al
        mov al,bh
        out 42h,al
Branch183:
        retf 2
; Update Op Crt.
UpdateOpCrt13:
        in al,61h
        and al,0FCh
        out 61h,al
        retf
Branch185:
        mov bx,sp
        mov al,byte ptr ss:[bx+4]
        mov ah,5
        push bp
        int 10h                         ; Video BIOS
        pop bp
        call Branch46
        retf 2
Branch186:
        call Branch35
        mov cx,dx
        mov dl,byte ptr OpCrArea16
        mov bh,byte ptr UserArea76
        xor al,al
        call Branch54
        retf
Branch187:
        call Branch35
        mov ch,dh
        mov cl,byte ptr OpCrArea14
        mov dx,word ptr OpCrArea16
        mov bh,byte ptr UserArea76
        mov al,1
        cmp ch,dh
        jne Branch188
        xor al,al
Branch188:
        retn
Branch189:
        call Branch187
        call Branch73
        retf
Branch190:
        call Branch187
        call Branch54
        retf
Branch191:
        mov bx,sp
        mov cl,byte ptr ss:[bx+0Eh]
        dec cl
        mov ch,byte ptr ss:[bx+0Ch]
        dec ch
        mov dl,byte ptr ss:[bx+0Ah]
        dec dl
        mov dh,byte ptr ss:[bx+8]
        dec dh
        mov al,byte ptr ss:[bx+6]
        mov bh,byte ptr UserArea76
        cmp ch,dh
        jne Branch192
        xor al,al
Branch192:
        retn
Branch193:
        call Branch191
        call Branch54
        retf 0Ah
Branch194:
        call Branch191
        call Branch73
        retf 0Ah
Branch195:
        call Branch44
        retf
Branch196:
        call Branch44
        mov al,ah
        retf
code    ends
        end
