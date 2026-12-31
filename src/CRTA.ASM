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
        extrn   OpCrArea:byte
        extrn   OpCrArea2:byte
        extrn   OpCrArea3:byte
        extrn   OpCrArea4:byte
        extrn   OpCrArea5:byte
        extrn   OpCrArea7:byte
        extrn   OpCrArea8:word
        extrn   OpCrArea9:word
        extrn   BiosSeg:word
        extrn   DirectVideo:byte
        extrn   CheckSnow:byte
        extrn   OpCrArea11:byte
        extrn   OpCrArea12:byte
        extrn   UserArea95:byte
        extrn   OpCrArea13:byte
        extrn   OpCrArea14:byte
        extrn   OpCrArea15:byte
        extrn   OpCrArea16:byte
        extrn   OpCrArea17:word
        extrn   OpCrArea18:byte
        extrn   OpCrArea19:byte
        extrn   OpCrArea20:byte
        extrn   OpCrArea21:word
        extrn   OpCrArea22:byte
        extrn   OpCrArea23:byte
        extrn   OpCrArea24:byte
        extrn   OpCrArea25:byte
        extrn   OpCrArea26:byte
        extrn   OpCrArea27:word
        extrn   OpCrArea28:word
        extrn   OpCrArea29:byte
        extrn   OpCrArea30:word
        extrn   OpCrArea32:word
        extrn   OpCrArea33:word
        extrn   OpCrArea34:byte
        extrn   OpCrArea35:word
        extrn   OpCrArea39:byte
        extrn   OpCrArea42:byte
        extrn   OpCrArea43:byte
data    ends
code    segment byte public
Branch    dw seg data
Branch2    db 0FFh,0,1,0FFh,3,3,5,4,4,0FFh,2,2,2
Branch3    db 0,0,0,0,3,3,5,4,4,0,2,2,2
Branch4:
        mov word ptr OpCrArea21,19h
        mov word ptr OpCrArea35,19h
        mov word ptr OpCrArea32,18h
        and word ptr OpCrArea17,0FFh
        mov al,byte ptr OpCrArea3
        cmp al,0FFh
        je Branch5
        cmp al,4
        ja Branch5
        mov byte ptr OpCrArea22,al
        mov byte ptr OpCrArea23,al
        cmp al,2
        jae Branch6
        mov byte ptr OpCrArea23,0
        mov byte ptr OpCrArea22,1
        cmp byte ptr OpCrArea17,7
        jne Branch7
        mov byte ptr OpCrArea22,0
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
        mov byte ptr OpCrArea22,al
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
        mov byte ptr OpCrArea23,al
        jmp short Branch8
Branch9:
        mov byte ptr OpCrArea22,3
        mov byte ptr OpCrArea23,3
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
        cmp byte ptr OpCrArea17,7
        je Branch13
        jmp short Branch8
Branch12:
        cmp byte ptr OpCrArea17,7
        jne Branch13
Branch8:
        mov cx,word ptr BiosSeg
        mov es,cx
        mov cl,byte ptr es:[84h]
        mov byte ptr OpCrArea32,cl
        inc cl
        mov byte ptr OpCrArea21,cl
        mov byte ptr OpCrArea35,cl
        cmp byte ptr OpCrArea20,50h
        ja Branch14
        cmp cl,19h
        je Branch14
        cmp cl,2Bh
        jne Branch15
        cmp byte ptr OpCrArea22,3
        je Branch16
Branch15:
        cmp cl,32h
        jne Branch14
        cmp byte ptr OpCrArea22,4
        jne Branch14
Branch16:
        or word ptr OpCrArea17,100h
Branch14:
        retn
Branch11:
        mov byte ptr OpCrArea23,0
Branch13:
        cmp byte ptr OpCrArea22,3
        jne Branch14
        mov byte ptr OpCrArea22,1
        cmp byte ptr OpCrArea17,7
        jne Branch14
        mov byte ptr OpCrArea22,0
        retn
; Update Op Crt.
UpdateOpCrt:
        cmp byte ptr OpCrArea42,0
        ja Branch17
        cmp byte ptr OpCrArea4,1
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
        cmp byte ptr OpCrArea4,1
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
        cmp byte ptr OpCrArea18,0
        je Branch24
        mov byte ptr OpCrArea18,0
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
        mov al,byte ptr OpCrArea42
        mov byte ptr OpCrArea42,0
        or al,al
        jne Branch28
        push cs
        call near ptr UpdateOpCrt2
        or al,al
        jne Branch28
        mov byte ptr OpCrArea42,ah
        or ah,ah
        jne Branch28
        mov al,3
Branch28:
        call Branch23
        retf
Branch29:
        cmp byte ptr OpCrArea11,0
        je Branch30
        cmp byte ptr OpCrArea29,1
        je Branch30
        mov bx,word ptr BiosSeg
        mov es,bx
        xor bx,bx
        mov bl,byte ptr OpCrArea19
        shl bx,1
        mov word ptr es:[bx+50h],dx
        xor ah,ah
        mov al,dh
        mul byte ptr OpCrArea20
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
        mov bh,byte ptr OpCrArea19
        mov ah,2
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retn
Branch35:
        cmp byte ptr OpCrArea11,0
        je Branch36
        cmp byte ptr OpCrArea29,1
        je Branch36
        mov bx,word ptr BiosSeg
        mov es,bx
        xor bx,bx
        mov bl,byte ptr OpCrArea19
        shl bx,1
        mov dx,word ptr es:[bx+50h]
        mov cx,word ptr es:[60h]
        retn
Branch36:
        mov bh,byte ptr OpCrArea19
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
        mov bx,4
Branch39:
        dec bx
        jne Branch39
        cmp al,byte ptr es:[di]
        loope Branch38
        retn
Branch40:
        push ds
        push ax
        mov ds,word ptr cs:Branch
        mov al,byte ptr DirectVideo
        mov byte ptr OpCrArea18,al
        pop ax
        pop ds
        iret
Branch41:
        mov al,byte ptr es:[0DECEh]
        mov byte ptr es:[0DEDAh],al
        cld
        lodsw
        mov word ptr es:[di+2Ah],ax
        lodsw
        mov word ptr es:[di+2Ch],ax
        lodsw
        mov word ptr es:[di+20h],ax
        add word ptr es:[di+2Eh],6
        iret
Branch42:
        mov bh,byte ptr OpCrArea19
        mov ah,8
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retn
Branch43:
        call Branch42
        and ah,7Fh
        mov byte ptr UserArea95,ah
        mov byte ptr OpCrArea26,ah
        retn
Branch44:
        mov ah,0Fh
        push bp
        int 10h                         ; Video BIOS
        pop bp
        and al,7Fh
        mov byte ptr OpCrArea17,al
        mov byte ptr OpCrArea20,ah
        mov byte ptr OpCrArea34,ah
        mov byte ptr OpCrArea19,bh
        mov byte ptr OpCrArea25,1
        cmp byte ptr OpCrArea7,0
        je Branch45
        mov byte ptr OpCrArea,0
Branch45:
        xor dx,dx
        mov cx,word ptr OpCrArea9
        cmp al,7
        je Branch46
        mov cx,word ptr BiosSeg
        mov es,cx
        mov cx,word ptr es:[4Eh]
        shr cx,1
        shr cx,1
        shr cx,1
        shr cx,1
        add cx,0B800h
        cmp byte ptr OpCrArea7,0
        je Branch47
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
        mov bx,word ptr OpCrArea8
        int 31h
        pop ax
        mov cx,word ptr OpCrArea8
Branch47:
        cmp al,3
        jbe Branch46
        mov byte ptr OpCrArea25,0
Branch46:
        mov word ptr OpCrArea27,cx
        mov word ptr OpCrArea33,cx
        cmp byte ptr OpCrArea,1
        je Branch48
        mov byte ptr OpCrArea29,0
        retn
Branch48:
        mov es,cx
        xor di,di
        mov ax,0FE00h
        push bp
        int 10h                         ; Video BIOS
        pop bp
        xor al,al
        mov bx,es
        cmp bx,word ptr OpCrArea27
        je Branch49
        mov word ptr OpCrArea27,bx
        mov word ptr OpCrArea33,bx
        inc al
Branch49:
        mov byte ptr OpCrArea29,al
        mov al,byte ptr OpCrArea17
        retn
Branch50:
        mov byte ptr OpCrArea13,dl
        mov byte ptr OpCrArea15,dh
        mov byte ptr OpCrArea14,cl
        mov byte ptr OpCrArea16,ch
        retn
Branch51:
        xor dl,dl
        mov cl,dl
        mov dh,byte ptr OpCrArea20
        dec dh
        mov ch,byte ptr OpCrArea32
        call Branch50
        retn
Branch52:
        cmp byte ptr OpCrArea2,0
        je Branch53
        cmp byte ptr OpCrArea5,20h
        jne Branch53
        mov ah,6
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retn
Branch53:
        cld
        push ds
        push bp
        mov bp,sp
        sub sp,5
        push es
        push ds
        push dx
        mov dx,word ptr OpCrArea27
        mov es,dx
        mov ds,dx
        pop dx
        pop ds
        pop es
        mov byte ptr [bp-4],bh
        mov ah,byte ptr OpCrArea5
        mov byte ptr [bp-5],ah
        mov byte ptr OpCrArea5,20h
        mov ah,dh
        sub ah,ch
        inc ah
        cmp al,ah
        jbe Branch54
        mov al,ah
        jmp short Branch55
Branch54:
        or al,al
        jne Branch55
        mov al,ah
Branch55:
        mov byte ptr [bp-3],al
        sub ah,al
        mov byte ptr [bp-2],ah
        xor ah,ah
        mov al,dl
        sub al,cl
        inc al
        mov byte ptr [bp-1],al
        mov si,ax
        mov bx,word ptr OpCrArea20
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
        mov al,byte ptr OpCrArea12
        mov dx,word ptr OpCrArea27
        mov es,dx
        mov ds,dx
        xor ch,ch
        shr al,1
        jae Branch56
        cmp dh,0B8h
        jne Branch56
        mov dx,3DAh
        cmp byte ptr [bp-2],0
        je Branch57
Branch58:
        mov cl,byte ptr [bp-1]
Branch59:
        cli
Branch60:
        in al,dx
        shr al,1
        jb Branch60
Branch61:
        in al,dx
        shr al,1
        jae Branch61
        movsw
        sti
        loop Branch59
        add di,bx
        add si,bx
        dec byte ptr [bp-2]
        jne Branch58
Branch57:
        mov si,bx
        mov bh,byte ptr [bp-4]
        mov bl,byte ptr [bp-5]
Branch62:
        mov cl,byte ptr [bp-1]
Branch63:
        cli
Branch64:
        in al,dx
        test al,8
        jne Branch65
        shr al,1
        jb Branch64
Branch66:
        in al,dx
        shr al,1
        jae Branch66
Branch65:
        xchg ax,bx
        stosw
        sti
        xchg ax,bx
        loop Branch63
        add di,si
        dec byte ptr [bp-3]
        jne Branch62
        jmp short Branch67
Branch56:
        mov dl,byte ptr [bp-1]
        mov dh,byte ptr [bp-2]
        mov ah,byte ptr [bp-4]
        mov al,byte ptr [bp-5]
        or dh,dh
        je Branch68
Branch69:
        mov cl,dl
        rep movsw
        add di,bx
        add si,bx
        dec dh
        jne Branch69
Branch68:
        mov dh,byte ptr [bp-3]
Branch70:
        mov cl,dl
        rep stosw
        add di,bx
        dec dh
        jne Branch70
Branch67:
        mov sp,bp
        pop bp
        pop ds
        retn
Branch71:
        cmp byte ptr OpCrArea2,0
        je Branch72
        cmp byte ptr OpCrArea5,20h
        jne Branch72
        mov ah,7
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retn
Branch72:
        cld
        push ds
        push bp
        mov bp,sp
        sub sp,5
        mov byte ptr [bp-4],bh
        mov ah,byte ptr OpCrArea5
        mov byte ptr [bp-5],ah
        mov byte ptr OpCrArea5,20h
        mov bl,dh
        sub bl,ch
        inc bl
        cmp al,bl
        jbe Branch73
        mov al,bl
        jmp short Branch74
Branch73:
        or al,al
        jne Branch74
        mov al,bl
Branch74:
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
        mov bx,word ptr OpCrArea20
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
        mov al,byte ptr OpCrArea12
        mov dx,word ptr OpCrArea27
        mov es,dx
        mov ds,dx
        xor ch,ch
        shr al,1
        jae Branch75
        cmp dh,0B8h
        jne Branch75
        mov dx,3DAh
        cmp byte ptr [bp-2],0
        je Branch76
Branch77:
        mov cl,byte ptr [bp-1]
Branch78:
        cli
Branch79:
        in al,dx
        shr al,1
        jb Branch79
Branch80:
        in al,dx
        shr al,1
        jae Branch80
        movsw
        sti
        loop Branch78
        sub di,bx
        sub si,bx
        dec byte ptr [bp-2]
        jne Branch77
Branch76:
        mov si,bx
        mov bh,byte ptr [bp-4]
        mov bl,byte ptr [bp-5]
Branch81:
        mov cl,byte ptr [bp-1]
Branch82:
        cli
Branch83:
        in al,dx
        test al,8
        jne Branch84
        shr al,1
        jb Branch83
Branch85:
        in al,dx
        shr al,1
        jae Branch85
Branch84:
        mov ax,bx
        stosw
        sti
        loop Branch82
        sub di,si
        dec byte ptr [bp-3]
        jne Branch81
        jmp short Branch86
Branch75:
        mov dl,byte ptr [bp-1]
        mov dh,byte ptr [bp-2]
        mov ah,byte ptr [bp-4]
        mov al,byte ptr [bp-5]
        or dh,dh
        je Branch87
Branch88:
        mov cl,dl
        rep movsw
        sub di,bx
        sub si,bx
        dec dh
        jne Branch88
Branch87:
        mov dh,byte ptr [bp-3]
Branch89:
        mov cl,dl
        rep stosw
        sub di,bx
        dec dh
        jne Branch89
Branch86:
        mov sp,bp
        pop bp
        pop ds
        retn
Branch90:
        xor ax,ax
        retf 4
Branch91:
        push di
        mov cl,al
        mov ch,byte ptr UserArea95
        cmp byte ptr OpCrArea11,1
        jne Branch92
        cmp byte ptr OpCrArea25,1
        jne Branch92
        cmp byte ptr OpCrArea29,1
        jne Branch93
        push cx
        mov bh,byte ptr OpCrArea19
        mov ah,3
        push bp
        int 10h                         ; Video BIOS
        pop bp
        pop cx
        jmp short Branch94
Branch93:
        mov bx,word ptr BiosSeg
        mov es,bx
        xor bx,bx
        mov bl,byte ptr OpCrArea19
        shl bx,1
        mov dx,word ptr es:[bx+50h]
Branch94:
        mov al,dh
        xor dh,dh
        mul byte ptr OpCrArea20
        mov di,ax
        add di,dx
        shl di,1
        mov es,word ptr OpCrArea27
        cmp byte ptr OpCrArea12,0
        je Branch95
        mov dx,3DAh
        cli
Branch96:
        in al,dx
        test al,8
        jne Branch95
        shr al,1
        jb Branch96
Branch97:
        in al,dx
        shr al,1
        jae Branch97
Branch95:
        xchg ax,cx
        stosw
        sti
        xchg ax,cx
        jmp short Branch98
Branch92:
        mov al,cl
        mov bl,ch
        mov bh,byte ptr OpCrArea19
        mov cx,1
        mov ah,9
        push bp
        int 10h                         ; Video BIOS
        pop bp
Branch98:
        pop di
        retn
Branch99:
        inc dh
        cmp dh,byte ptr OpCrArea16
        jbe Branch100
        dec dh
        push bx
        push cx
        push di
        push si
        push es
        push dx
        mov bh,byte ptr UserArea95
        mov cx,word ptr OpCrArea13
        mov dx,word ptr OpCrArea15
        mov al,1
        call Branch52
        pop dx
        pop es
        pop si
        pop di
        pop cx
        pop bx
Branch100:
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
        je Branch101
        cmp al,0Ah
        je Branch102
        cmp al,8
        je Branch103
        cmp al,7
        je Branch104
        push dx
        call Branch91
        pop dx
        inc dl
        cmp dl,byte ptr OpCrArea15
        jbe Branch105
        mov dl,byte ptr OpCrArea13
        jmp short Branch102
Branch104:
        mov ah,0Eh
        push bp
        int 10h                         ; Video BIOS
        pop bp
        jmp short Branch106
Branch103:
        cmp dl,byte ptr OpCrArea13
        je Branch106
        dec dl
        jmp short Branch105
Branch101:
        mov dl,byte ptr OpCrArea13
        jmp short Branch105
Branch102:
        call Branch99
Branch105:
        call Branch29
Branch106:
        pop es
        pop dx
        pop cx
        pop bx
        pop si
        pop di
        retn
Branch107:
        push cx
        mov cx,di
        sub cx,si
        jcxz Branch108
        push dx
        push di
        push ds
        push es
        mov al,bh
        xor bh,bh
        mul byte ptr OpCrArea20
        mov di,ax
        add di,bx
        shl di,1
        mov ah,byte ptr UserArea95
        mov al,byte ptr OpCrArea12
        mov bx,word ptr OpCrArea27
        push es
        pop ds
        mov es,bx
        cld
        or al,al
        je Branch109
        mov dx,3DAh
Branch110:
        lodsb
        mov bx,ax
        cli
Branch111:
        in al,dx
        test al,8
        jne Branch112
        shr al,1
        jb Branch111
Branch113:
        in al,dx
        shr al,1
        jae Branch113
Branch112:
        xchg ax,bx
        stosw
        sti
        xchg ax,bx
        loop Branch110
        jmp short Branch114
Branch109:
        lodsb
        stosw
        loop Branch109
Branch114:
        pop es
        pop ds
        pop di
        pop dx
Branch108:
        pop cx
        retn
Branch115:
        push es
        push di
        push cx
        call Branch35
        pop cx
        pop di
        pop es
        mov bx,dx
        mov si,di
Branch116:
        mov al,byte ptr es:[di]
        cmp al,0Dh
        ja Branch117
        je Branch118
        cmp al,0Ah
        je Branch119
        cmp al,8
        je Branch120
        cmp al,7
        je Branch121
Branch117:
        inc di
        inc dl
        cmp dl,byte ptr OpCrArea15
        jbe Branch122
        call Branch107
        call Branch99
        mov dl,byte ptr OpCrArea13
        jmp short Branch123
Branch121:
        call Branch107
        mov al,7
        call Branch27
        jmp short Branch124
Branch120:
        call Branch107
        cmp dl,byte ptr OpCrArea13
        je Branch124
        dec dl
        jmp short Branch124
Branch119:
        call Branch107
        call Branch99
        jmp short Branch124
Branch118:
        call Branch107
        mov dl,byte ptr OpCrArea13
Branch124:
        inc di
Branch123:
        mov si,di
        mov bx,dx
Branch122:
        loop Branch116
        call Branch107
        call Branch29
        retn
Branch125:
        mov bx,sp
        les di,dword ptr ss:[bx+4]
        mov cx,word ptr es:[di+8]
        jcxz Branch126
        sub word ptr es:[di+8],cx
        les di,dword ptr es:[di+0Ch]
        mov byte ptr OpCrArea5,20h
        cmp byte ptr OpCrArea11,1
        jne Branch127
        cmp byte ptr OpCrArea25,1
        jne Branch127
        call Branch115
        jmp short Branch126
Branch127:
        mov al,byte ptr es:[di]
        call Branch27
        inc di
        loop Branch127
Branch126:
        call Branch23
        xor ax,ax
        retf 4
Branch128:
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
        mov ax,word ptr OpCrArea28
        or ax,ax
        je Branch129
        cmp ax,cx
        jbe Branch130
Branch129:
        mov word ptr OpCrArea28,cx
Branch130:
        mov byte ptr OpCrArea42,0
        push cs
        call near ptr UpdateOpCrt3
        mov cx,1
        cmp al,8
        je Branch131
        cmp al,13h
        je Branch131
        cmp al,4
        je Branch132
        dec cx
        cmp al,1Bh
        je Branch131
        cmp al,7Fh
        je Branch131
        cmp al,1
        je Branch131
        cmp al,6
        je Branch132
        cmp al,1Ah
        je Branch133
        cmp al,0Dh
        je Branch134
        cmp al,20h
        jb Branch130
        cmp bx,word ptr OpCrArea28
        je Branch130
        mov byte ptr es:[bx+di],al
        call Branch27
        inc bx
        cmp bx,si
        jbe Branch130
        mov si,bx
        jmp short Branch130
Branch135:
        les di,dword ptr [bp+6]
        pop cx
        mov word ptr OpCrArea28,cx
        xor ax,ax
        mov word ptr es:[di+8],ax
        mov word ptr es:[di+0Ah],bx
        mov sp,bp
        pop bp
        retf 4
Branch132:
        cmp bx,si
        je Branch130
        mov al,byte ptr es:[bx+di]
        cmp al,20h
        jb Branch130
        call Branch27
        inc bx
        loop Branch132
Branch136:
        jmp short Branch130
Branch133:
        cmp byte ptr CheckSnow,0
        je Branch130
        mov byte ptr es:[bx+di],al
        inc bx
        jmp short Branch135
Branch131:
        or bx,bx
        je Branch136
        mov al,8
        call Branch27
        mov al,20h
        call Branch27
        mov al,8
        call Branch27
        dec bx
        loop Branch131
        jmp near ptr Branch130
Branch134:
        mov al,0Dh
        call Branch27
        mov al,0Ah
        call Branch27
        mov word ptr es:[bx+di],0A0Dh
        inc bx
        inc bx
        jmp short Branch135
Branch137:
        mov bx,sp
        les di,dword ptr ss:[bx+4]
        mov cx,876h
        mov bx,cx
        mov ax,0A72h
        cmp word ptr es:[di+2],0D7B1h
        je Branch138
        mov word ptr es:[di+2],0D7B2h
        mov ax,0A35h
        mov bx,ax
Branch138:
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
        mov bx,offset Branch137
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
        mov word ptr OpCrArea28,ax
        retf 4
; Update Op Crt.
UpdateOpCrt4:
        call Branch44
        call Branch4
        call near ptr GetAdapterType
        mov byte ptr OpCrArea24,al
        mov byte ptr OpCrArea12,0
        cmp byte ptr OpCrArea39,1
        je Branch139
        cmp byte ptr OpCrArea22,1
        jne Branch139
        inc byte ptr OpCrArea12
Branch139:
        call Branch51
        retf
Branch140:
        mov ax,word ptr BiosSeg
        mov es,ax
        mov di,6Ch
        mov al,byte ptr es:[di]
        sti
Branch141:
        cmp al,byte ptr es:[di]
        je Branch141
        xor dx,dx
        mov al,byte ptr es:[di]
        mov cx,0FFFFh
Branch142:
        call Branch38
        jne Branch143
        inc dx
        jmp short Branch142
Branch143:
        mov ax,37h
        xchg ax,cx
        not ax
        div cx
        mov word ptr OpCrArea30,ax
        retf
; Op Crt Update Op Crt.
OpCrtUpdateOpCrt35:
        xor al,al
        mov byte ptr OpCrArea42,al
        mov byte ptr OpCrArea18,al
        mov word ptr OpCrArea20,50h
        mov word ptr OpCrArea34,50h
        push cs
        call near ptr UpdateOpCrt4
        mov byte ptr OpCrArea11,0
        call Branch35
        push dx
        mov byte ptr OpCrArea11,1
        call Branch35
        pop ax
        cmp ax,dx
        je Branch144
        mov byte ptr OpCrArea11,0
Branch144:
        call Branch43
        cmp byte ptr OpCrArea7,0
        jne Branch145
        mov dx,offset Branch40
        push ds
        mov ax,cs
        mov ds,ax
        mov ax,251Bh
        int 21h                         ; DOS services
        pop ds
        jmp short Branch146
Branch145:
        mov ax,303h
        mov si,offset Branch41
        mov di,offset OpCrArea43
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
        call Branch140
        retn
Branch147:
        and byte ptr UserArea95,77h
        retf
Branch148:
        or byte ptr UserArea95,8
        retf
Branch149:
        mov al,byte ptr OpCrArea26
        mov byte ptr UserArea95,al
        retf
Branch150:
        mov bx,sp
        mov al,byte ptr ss:[bx+4]
        test al,0F0h
        je Branch151
        and al,0Fh
        or al,80h
Branch151:
        and byte ptr UserArea95,70h
        or byte ptr UserArea95,al
        call near ptr FlushScreen
        retf 2
Branch152:
        mov bx,sp
        mov al,byte ptr ss:[bx+4]
        and al,7
        mov cl,4
        shl al,cl
        and byte ptr UserArea95,8Fh
        or byte ptr UserArea95,al
        call near ptr FlushScreen
        retf 2
; Update Op Crt.
UpdateOpCrt5:
        mov bx,sp
        mov dh,byte ptr ss:[bx+4]
        dec dh
        add dh,byte ptr OpCrArea14
        jb Branch153
        cmp dh,byte ptr OpCrArea16
        ja Branch153
        mov dl,byte ptr ss:[bx+6]
        dec dl
        add dl,byte ptr OpCrArea13
        jb Branch153
        cmp dl,byte ptr OpCrArea15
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
        sub dl,byte ptr OpCrArea13
        inc dl
        xor ah,ah
        mov al,dl
        retf
; Update Op Crt.
UpdateOpCrt7:
        call Branch35
        sub dh,byte ptr OpCrArea14
        inc dh
        xor ah,ah
        mov al,dh
        retf
Branch155:
        call Branch44
        call Branch4
        xor ax,ax
        test word ptr OpCrArea17,100h
        je Branch156
        inc ax
Branch156:
        retf
Branch157:
        call Branch4
        mov bx,sp
        mov ch,byte ptr ss:[bx+4]
        mov cl,byte ptr OpCrArea22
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
        cmp byte ptr OpCrArea17,7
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
        call Branch44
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
        call Branch44
        call Branch4
        call Branch51
        cmp byte ptr OpCrArea25,0
        jne Branch165
        call Branch43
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
        cmp dh,byte ptr OpCrArea20
        jae Branch166
        cmp ch,byte ptr OpCrArea21
        jae Branch166
        call Branch50
        mov dx,word ptr OpCrArea13
        call Branch29
Branch166:
        retf 8
; Update Op Crt.
UpdateOpCrt10:
        mov bh,byte ptr UserArea95
        mov cx,word ptr OpCrArea13
        mov dx,word ptr OpCrArea15
        xor al,al
        call Branch52
        mov dx,word ptr OpCrArea13
        call Branch29
        call near ptr FlushScreen
        retf
; Update Op Crt.
UpdateOpCrt11:
        mov bx,sp
        mov dx,word ptr ss:[bx+4]
        or dx,dx
        je Branch167
        mov ax,word ptr BiosSeg
        mov es,ax
        xor di,di
        mov al,byte ptr es:[di]
Branch168:
        mov cx,word ptr OpCrArea30
        call Branch38
        dec dx
        jne Branch168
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
        cmp byte ptr OpCrArea4,1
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
        cmp byte ptr OpCrArea4,1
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
        call Branch44
        retf 2
Branch186:
        call Branch35
        mov cx,dx
        mov dl,byte ptr OpCrArea15
        mov bh,byte ptr UserArea95
        xor al,al
        call Branch52
        retf
Branch187:
        call Branch35
        mov ch,dh
        mov cl,byte ptr OpCrArea13
        mov dx,word ptr OpCrArea15
        mov bh,byte ptr UserArea95
        mov al,1
        cmp ch,dh
        jne Branch188
        xor al,al
Branch188:
        retn
Branch189:
        call Branch187
        call Branch71
        retf
Branch190:
        call Branch187
        call Branch52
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
        mov bh,byte ptr UserArea95
        cmp ch,dh
        jne Branch192
        xor al,al
Branch192:
        retn
Branch193:
        call Branch191
        call Branch52
        retf 0Ah
Branch194:
        call Branch191
        call Branch71
        retf 0Ah
Branch195:
        call Branch42
        retf
Branch196:
        call Branch42
        mov al,ah
        retf
code    ends
        end
