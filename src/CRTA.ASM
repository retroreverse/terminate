; Text mode display, console and keyboard.
code    segment byte public
        assume  cs:code,ds:data
        public  KeyReady
        public  ReadKeyWord
        public  ReadKeyChar
        public  AssignConsole
        public  InitVideo
        public  ResetConsole
        public  MoveCursor
        public  CursorCol
        public  CursorRow
        public  SetTextMode
        public  SetWindow
        public  ClearWindow
        public  WaitMillis
        public  StartTone
        public  StopTone
        extrn   GetAdapterType:near
        extrn   FlushScreen:near
code    ends
data    segment word public
        extrn   IrqPFlag3:byte
        extrn   DefFlag52:byte
        extrn   DefFlag53:byte
        extrn   DefFlag55:byte
        extrn   SetuFlag3:byte
        extrn   DefFlag56:byte
        extrn   DefFlag57:byte
        extrn   VideNum:word
        extrn   VideNum2:word
        extrn   TimeNum:word
        extrn   MainFlag10:byte
        extrn   OpCrFlag3:byte
        extrn   DirectVideo:byte
        extrn   CheckSnow:byte
        extrn   UserFlag50:byte
        extrn   StarFlag29:byte
        extrn   Flag118:byte
        extrn   WindFlag34:byte
        extrn   WindFlag35:byte
        extrn   OpCrFlag4:byte
        extrn   Flag120:byte
        extrn   Flag121:byte
        extrn   MousFlag7:byte
        extrn   MousFlag8:byte
        extrn   OpCrFlag5:byte
        extrn   Flag124:byte
        extrn   OpCrFlag6:byte
        extrn   Flag125:byte
        extrn   Flag126:byte
        extrn   Num2:word
        extrn   Num3:word
        extrn   Flag127:byte
        extrn   Num4:word
        extrn   Flag128:byte
        extrn   Num5:word
        extrn   Flag129:byte
        extrn   Flag131:byte
        extrn   OpCrFlag8:byte
        extrn   Flag133:byte
data    ends
code    segment byte public
Saved   dw seg DATA
Saved2   db 0FFh,0,1,0FFh,3,3,5,4,4,0FFh,2,2,2
Saved3   db 0,0,0,0,3,3,5,4,4,0,2,2,2
Branch:
        mov word ptr MousFlag8,19h
        mov word ptr Flag131,19h
        mov word ptr Flag128,18h
        and word ptr OpCrFlag4,0FFh
        mov al,byte ptr DefFlag55
        cmp al,0FFh
        je Branch2
        cmp al,4
        ja Branch2
        mov byte ptr OpCrFlag5,al
        mov byte ptr Flag124,al
        cmp al,2
        jae Branch3
        mov byte ptr Flag124,0
        mov byte ptr OpCrFlag5,1
        cmp byte ptr OpCrFlag4,7
        jne Branch4
        mov byte ptr OpCrFlag5,0
Branch4:
        retn
Branch3:
        jmp short Branch5
Branch2:
        mov ax,1A00h
        push bp
        int 10h                         ; Video BIOS
        pop bp
        cmp al,1Ah
        jne Branch6
        mov dx,bx
        cmp dl,0Ch
        ja Branch6
        mov al,dl
        mov bx,offset Saved2
        xlat byte ptr cs:[bx]
        cmp al,0FFh
        je Branch6
        mov byte ptr OpCrFlag5,al
        mov al,dl
        or dh,dh
        je Branch7
        cmp dh,0Ch
        ja Branch7
        cmp dh,dl
        jb Branch7
        mov al,dh
Branch7:
        mov bx,offset Saved3
        xlat byte ptr cs:[bx]
        mov byte ptr Flag124,al
        jmp short Branch5
Branch6:
        mov byte ptr OpCrFlag5,3
        mov byte ptr Flag124,3
        mov bx,0FF10h
        mov cx,0FFFFh
        mov ax,1200h
        push bp
        int 10h                         ; Video BIOS
        pop bp
        xor al,al
        cmp cx,-1
        je Branch8
        cmp bh,1
        ja Branch8
        cmp bh,1
        je Branch9
        cmp byte ptr OpCrFlag4,7
        je Branch10
        jmp short Branch5
Branch9:
        cmp byte ptr OpCrFlag4,7
        jne Branch10
Branch5:
        mov cx,word ptr TimeNum
        mov es,cx
        mov cl,byte ptr es:[84h]
        mov byte ptr Flag128,cl
        inc cl
        mov byte ptr MousFlag8,cl
        mov byte ptr Flag131,cl
        cmp byte ptr MousFlag7,50h
        ja Branch11
        cmp cl,19h
        je Branch11
        cmp cl,2Bh
        jne Branch12
        cmp byte ptr OpCrFlag5,3
        je Branch13
Branch12:
        cmp cl,32h
        jne Branch11
        cmp byte ptr OpCrFlag5,4
        jne Branch11
Branch13:
        or word ptr OpCrFlag4,100h
Branch11:
        retn
Branch8:
        mov byte ptr Flag124,0
Branch10:
        cmp byte ptr OpCrFlag5,3
        jne Branch11
        mov byte ptr OpCrFlag5,1
        cmp byte ptr OpCrFlag4,7
        jne Branch11
        mov byte ptr OpCrFlag5,0
        retn

; Check the keyboard buffer without removing a key.
KeyReady:
        cmp byte ptr Flag133,0
        ja Branch14
        cmp byte ptr SetuFlag3,1
        jne Branch15
        mov ah,11h
        int 16h                         ; Keyboard BIOS
        jmp short Branch16
Branch15:
        mov ah,1
        int 16h                         ; Keyboard BIOS
Branch16:
        mov al,0
        je Branch17
Branch14:
        mov al,1
Branch17:
        retf

; Wait for a key and return its scan and character codes.
ReadKeyWord:
        int 28h                         ; DOS idle
        push cs
        call near ptr KeyReady
        or al,al
        je ReadKeyWord
        cmp byte ptr SetuFlag3,1
        jne Branch18
        mov ah,10h
        int 16h                         ; Keyboard BIOS
        cmp al,0E0h
        jne Branch19
        cmp ah,0
        je Branch19
        xor al,al
Branch19:
        retf
Branch18:
        mov ah,0
        int 16h                         ; Keyboard BIOS
        retf
Branch20:
        cmp byte ptr Flag120,0
        je Branch21
        mov byte ptr Flag120,0
Branch22:
        push cs
        call near ptr KeyReady
        or al,al
        je Branch23
        push cs
        call near ptr ReadKeyWord
        jmp short Branch22
Branch23:
        mov al,5Eh
        call near ptr Branch24
        mov al,43h
        call near ptr Branch24
        mov al,0Dh
        call near ptr Branch24
        mov al,0Ah
        call near ptr Branch24
        int 23h
Branch21:
        retn

; Read Key Char.
ReadKeyChar:
        mov al,byte ptr Flag133
        mov byte ptr Flag133,0
        or al,al
        jne Branch25
        push cs
        call near ptr ReadKeyWord
        or al,al
        jne Branch25
        mov byte ptr Flag133,ah
        or ah,ah
        jne Branch25
        mov al,3
Branch25:
        call near ptr Branch20
        retf
Branch26:
        cmp byte ptr DirectVideo,0
        je Branch27
        cmp byte ptr Flag127,1
        je Branch27
        mov bx,word ptr TimeNum
        mov es,bx
        xor bx,bx
        mov bl,byte ptr Flag121
        shl bx,1
        mov word ptr es:[bx+50h],dx
        xor ah,ah
        mov al,dh
        mul byte ptr MousFlag7
        xor dh,dh
        add ax,dx
        shl ax,1
        add ax,word ptr es:[4Eh]
        shr ax,1
        mov bx,ax
        mov dx,word ptr es:[63h]
        mov al,0Eh
        out dx,al
        jmp short Branch28
Branch28:
        mov al,bh
        inc dx
        out dx,al
        jmp short Branch29
Branch29:
        dec dx
        mov al,0Fh
        out dx,al
        jmp short Branch30
Branch30:
        mov al,bl
        inc dx
        out dx,al
        jmp short Branch31
Branch31:
        retn
Branch27:
        mov bh,byte ptr Flag121
        mov ah,2
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retn
Branch32:
        cmp byte ptr DirectVideo,0
        je Branch33
        cmp byte ptr Flag127,1
        je Branch33
        mov bx,word ptr TimeNum
        mov es,bx
        xor bx,bx
        mov bl,byte ptr Flag121
        shl bx,1
        mov dx,word ptr es:[bx+50h]
        mov cx,word ptr es:[60h]
        retn
Branch33:
        mov bh,byte ptr Flag121
        mov ah,3
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retn
Branch34:
        call near ptr Branch32
        mov ax,cx
        retn
Branch35:
        mov bx,4
Branch36:
        dec bx
        jne Branch36
        cmp al,byte ptr es:[di]
        loope Branch35
        retn
Branch37:
        push ds
        push ax
        mov ds,word ptr cs:Saved
        mov al,byte ptr MainFlag10
        mov byte ptr Flag120,al
        pop ax
        pop ds
        iret
Branch38:
        mov bh,byte ptr Flag121
        mov ah,8
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retn
Branch39:
        call near ptr Branch38
        and ah,7Fh
        mov byte ptr UserFlag50,ah
        mov byte ptr Flag126,ah
        retn
Branch40:
        mov ah,0Fh
        push bp
        int 10h                         ; Video BIOS
        pop bp
        and al,7Fh
        mov byte ptr OpCrFlag4,al
        mov byte ptr MousFlag7,ah
        mov byte ptr Flag129,ah
        mov byte ptr Flag121,bh
        mov byte ptr Flag125,1
        cmp byte ptr DefFlag57,0
        je Branch41
        mov byte ptr DefFlag52,0
Branch41:
        xor dx,dx
        mov cx,word ptr VideNum2
        cmp al,7
        je Branch42
        mov cx,word ptr TimeNum
        mov es,cx
        mov cx,word ptr es:[4Eh]
        shr cx,1
        shr cx,1
        shr cx,1
        shr cx,1
        add cx,0B800h
        cmp byte ptr DefFlag57,0
        je Branch43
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
        mov bx,word ptr VideNum
        int 31h
        pop ax
        mov cx,word ptr VideNum
Branch43:
        cmp al,3
        jbe Branch42
        mov byte ptr Flag125,0
Branch42:
        mov word ptr Num2,cx
        mov word ptr Num5,cx
        cmp byte ptr DefFlag52,1
        je Branch44
        mov byte ptr Flag127,0
        retn
Branch44:
        mov es,cx
        xor di,di
        mov ax,0FE00h
        push bp
        int 10h                         ; Video BIOS
        pop bp
        xor al,al
        mov bx,es
        cmp bx,word ptr Num2
        je Branch45
        mov word ptr Num2,bx
        mov word ptr Num5,bx
        inc al
Branch45:
        mov byte ptr Flag127,al
        mov al,byte ptr OpCrFlag4
        retn
Branch46:
        mov byte ptr StarFlag29,dl
        mov byte ptr WindFlag34,dh
        mov byte ptr Flag118,cl
        mov byte ptr WindFlag35,ch
        retn
Branch47:
        xor dl,dl
        mov cl,dl
        mov dh,byte ptr MousFlag7
        dec dh
        mov ch,byte ptr Flag128
        call near ptr Branch46
        retn
Branch48:
        cmp byte ptr DefFlag53,0
        je Branch49
        cmp byte ptr DefFlag56,20h
        jne Branch49
        mov ah,6
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retn
Branch49:
        cld
        push ds
        push bp
        mov bp,sp
        sub sp,5
        push es
        push ds
        push dx
        mov dx,word ptr Num2
        mov es,dx
        mov ds,dx
        pop dx
        pop ds
        pop es
        mov byte ptr [bp-4],bh
        mov ah,byte ptr DefFlag56
        mov byte ptr [bp-5],ah
        mov byte ptr DefFlag56,20h
        mov ah,dh
        sub ah,ch
        inc ah
        cmp al,ah
        jbe Branch50
        mov al,ah
        jmp short Branch51
Branch50:
        or al,al
        jne Branch51
        mov al,ah
Branch51:
        mov byte ptr [bp-3],al
        sub ah,al
        mov byte ptr [bp-2],ah
        xor ah,ah
        mov al,dl
        sub al,cl
        inc al
        mov byte ptr [bp-1],al
        mov si,ax
        mov bx,word ptr MousFlag7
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
        mov al,byte ptr CheckSnow
        mov dx,word ptr Num2
        mov es,dx
        mov ds,dx
        xor ch,ch
        shr al,1
        jae Branch52
        cmp dh,0B8h
        jne Branch52
        mov dx,3DAh
        cmp byte ptr [bp-2],0
        je Branch53
Branch54:
        mov cl,byte ptr [bp-1]
Branch55:
        cli
Branch56:
        in al,dx
        shr al,1
        jb Branch56
Branch57:
        in al,dx
        shr al,1
        jae Branch57
        movsw
        sti
        loop Branch55
        add di,bx
        add si,bx
        dec byte ptr [bp-2]
        jne Branch54
Branch53:
        mov si,bx
        mov bh,byte ptr [bp-4]
        mov bl,byte ptr [bp-5]
Branch58:
        mov cl,byte ptr [bp-1]
Branch59:
        cli
Branch60:
        in al,dx
        test al,8
        jne Branch61
        shr al,1
        jb Branch60
Branch62:
        in al,dx
        shr al,1
        jae Branch62
Branch61:
        xchg bx,ax
        stosw
        sti
        xchg bx,ax
        loop Branch59
        add di,si
        dec byte ptr [bp-3]
        jne Branch58
        jmp short Branch63
Branch52:
        mov dl,byte ptr [bp-1]
        mov dh,byte ptr [bp-2]
        mov ah,byte ptr [bp-4]
        mov al,byte ptr [bp-5]
        or dh,dh
        je Branch64
Branch65:
        mov cl,dl
        rep movsw
        add di,bx
        add si,bx
        dec dh
        jne Branch65
Branch64:
        mov dh,byte ptr [bp-3]
Branch66:
        mov cl,dl
        rep stosw
        add di,bx
        dec dh
        jne Branch66
Branch63:
        mov sp,bp
        pop bp
        pop ds
        retn
Branch67:
        cmp byte ptr DefFlag53,0
        je Branch68
        cmp byte ptr DefFlag56,20h
        jne Branch68
        mov ah,7
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retn
Branch68:
        cld
        push ds
        push bp
        mov bp,sp
        sub sp,5
        mov byte ptr [bp-4],bh
        mov ah,byte ptr DefFlag56
        mov byte ptr [bp-5],ah
        mov byte ptr DefFlag56,20h
        mov bl,dh
        sub bl,ch
        inc bl
        cmp al,bl
        jbe Branch69
        mov al,bl
        jmp short Branch70
Branch69:
        or al,al
        jne Branch70
        mov al,bl
Branch70:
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
        mov bx,word ptr MousFlag7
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
        mov al,byte ptr CheckSnow
        mov dx,word ptr Num2
        mov es,dx
        mov ds,dx
        xor ch,ch
        shr al,1
        jae Branch71
        cmp dh,0B8h
        jne Branch71
        mov dx,3DAh
        cmp byte ptr [bp-2],0
        je Branch72
Branch73:
        mov cl,byte ptr [bp-1]
Branch74:
        cli
Branch75:
        in al,dx
        shr al,1
        jb Branch75
Branch76:
        in al,dx
        shr al,1
        jae Branch76
        movsw
        sti
        loop Branch74
        sub di,bx
        sub si,bx
        dec byte ptr [bp-2]
        jne Branch73
Branch72:
        mov si,bx
        mov bh,byte ptr [bp-4]
        mov bl,byte ptr [bp-5]
Branch77:
        mov cl,byte ptr [bp-1]
Branch78:
        cli
Branch79:
        in al,dx
        test al,8
        jne Branch80
        shr al,1
        jb Branch79
Branch81:
        in al,dx
        shr al,1
        jae Branch81
Branch80:
        mov ax,bx
        stosw
        sti
        loop Branch78
        sub di,si
        dec byte ptr [bp-3]
        jne Branch77
        jmp short Branch82
Branch71:
        mov dl,byte ptr [bp-1]
        mov dh,byte ptr [bp-2]
        mov ah,byte ptr [bp-4]
        mov al,byte ptr [bp-5]
        or dh,dh
        je Branch83
Branch84:
        mov cl,dl
        rep movsw
        sub di,bx
        sub si,bx
        dec dh
        jne Branch84
Branch83:
        mov dh,byte ptr [bp-3]
Branch85:
        mov cl,dl
        rep stosw
        sub di,bx
        dec dh
        jne Branch85
Branch82:
        mov sp,bp
        pop bp
        pop ds
        retn
Branch86:
        xor ax,ax
        retf 4
Branch87:
        push di
        mov cl,al
        mov ch,byte ptr UserFlag50
        cmp byte ptr DirectVideo,1
        jne Branch88
        cmp byte ptr Flag125,1
        jne Branch88
        cmp byte ptr Flag127,1
        jne Branch89
        push cx
        mov bh,byte ptr Flag121
        mov ah,3
        push bp
        int 10h                         ; Video BIOS
        pop bp
        pop cx
        jmp short Branch90
Branch89:
        mov bx,word ptr TimeNum
        mov es,bx
        xor bx,bx
        mov bl,byte ptr Flag121
        shl bx,1
        mov dx,word ptr es:[bx+50h]
Branch90:
        mov al,dh
        xor dh,dh
        mul byte ptr MousFlag7
        mov di,ax
        add di,dx
        shl di,1
        mov es,word ptr Num2
        cmp byte ptr CheckSnow,0
        je Branch91
        mov dx,3DAh
        cli
Branch92:
        in al,dx
        test al,8
        jne Branch91
        shr al,1
        jb Branch92
Branch93:
        in al,dx
        shr al,1
        jae Branch93
Branch91:
        xchg cx,ax
        stosw
        sti
        xchg cx,ax
        jmp short Branch94
Branch88:
        mov al,cl
        mov bl,ch
        mov bh,byte ptr Flag121
        mov cx,1
        mov ah,9
        push bp
        int 10h                         ; Video BIOS
        pop bp
Branch94:
        pop di
        retn
Branch95:
        inc dh
        cmp dh,byte ptr WindFlag35
        jbe Branch96
        dec dh
        push bx
        push cx
        push di
        push si
        push es
        push dx
        mov bh,byte ptr UserFlag50
        mov cx,word ptr StarFlag29
        mov dx,word ptr WindFlag34
        mov al,1
        call near ptr Branch48
        pop dx
        pop es
        pop si
        pop di
        pop cx
        pop bx
Branch96:
        retn
Branch24:
        push di
        push si
        push bx
        push cx
        push dx
        push es
        push ax
        call near ptr Branch32
        pop ax
        cmp al,0Dh
        je Branch97
        cmp al,0Ah
        je Branch98
        cmp al,8
        je Branch99
        cmp al,7
        je Branch100
        push dx
        call near ptr Branch87
        pop dx
        inc dl
        cmp dl,byte ptr WindFlag34
        jbe Branch101
        mov dl,byte ptr StarFlag29
        jmp short Branch98
Branch100:
        mov ah,0Eh
        push bp
        int 10h                         ; Video BIOS
        pop bp
        jmp short Branch102
Branch99:
        cmp dl,byte ptr StarFlag29
        je Branch102
        dec dl
        jmp short Branch101
Branch97:
        mov dl,byte ptr StarFlag29
        jmp short Branch101
Branch98:
        call near ptr Branch95
Branch101:
        call near ptr Branch26
Branch102:
        pop es
        pop dx
        pop cx
        pop bx
        pop si
        pop di
        retn
Branch103:
        push cx
        mov cx,di
        sub cx,si
        jcxz Branch104
        push dx
        push di
        push ds
        push es
        mov al,bh
        xor bh,bh
        mul byte ptr MousFlag7
        mov di,ax
        add di,bx
        shl di,1
        mov ah,byte ptr UserFlag50
        mov al,byte ptr CheckSnow
        mov bx,word ptr Num2
        push es
        pop ds
        mov es,bx
        cld
        or al,al
        je Branch105
        mov dx,3DAh
Branch106:
        lodsb
        mov bx,ax
        cli
Branch107:
        in al,dx
        test al,8
        jne Branch108
        shr al,1
        jb Branch107
Branch109:
        in al,dx
        shr al,1
        jae Branch109
Branch108:
        xchg bx,ax
        stosw
        sti
        xchg bx,ax
        loop Branch106
        jmp short Branch110
Branch105:
        lodsb
        stosw
        loop Branch105
Branch110:
        pop es
        pop ds
        pop di
        pop dx
Branch104:
        pop cx
        retn
Branch111:
        push es
        push di
        push cx
        call near ptr Branch32
        pop cx
        pop di
        pop es
        mov bx,dx
        mov si,di
Branch112:
        mov al,byte ptr es:[di]
        cmp al,0Dh
        ja Branch113
        je Branch114
        cmp al,0Ah
        je Branch115
        cmp al,8
        je Branch116
        cmp al,7
        je Branch117
Branch113:
        inc di
        inc dl
        cmp dl,byte ptr WindFlag34
        jbe Branch118
        call near ptr Branch103
        call near ptr Branch95
        mov dl,byte ptr StarFlag29
        jmp short Branch119
Branch117:
        call near ptr Branch103
        mov al,7
        call near ptr Branch24
        jmp short Branch120
Branch116:
        call near ptr Branch103
        cmp dl,byte ptr StarFlag29
        je Branch120
        dec dl
        jmp short Branch120
Branch115:
        call near ptr Branch103
        call near ptr Branch95
        jmp short Branch120
Branch114:
        call near ptr Branch103
        mov dl,byte ptr StarFlag29
Branch120:
        inc di
Branch119:
        mov si,di
        mov bx,dx
Branch118:
        loop Branch112
        call near ptr Branch103
        call near ptr Branch26
        retn
Branch121:
        mov bx,sp
        les di,dword ptr ss:[bx+4]
        mov cx,word ptr es:[di+8]
        jcxz Branch122
        sub word ptr es:[di+8],cx
        les di,dword ptr es:[di+0Ch]
        mov byte ptr DefFlag56,20h
        cmp byte ptr DirectVideo,1
        jne Branch123
        cmp byte ptr Flag125,1
        jne Branch123
        call near ptr Branch111
        jmp short Branch122
Branch123:
        mov al,byte ptr es:[di]
        call near ptr Branch24
        inc di
        loop Branch123
Branch122:
        call near ptr Branch20
        xor ax,ax
        retf 4
Branch124:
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
        mov ax,word ptr Num3
        or ax,ax
        je Branch125
        cmp ax,cx
        jbe Branch126
Branch125:
        mov word ptr Num3,cx
Branch126:
        mov byte ptr Flag133,0
        push cs
        call near ptr ReadKeyChar
        mov cx,1
        cmp al,8
        je Branch127
        cmp al,13h
        je Branch127
        cmp al,4
        je Branch128
        dec cx
        cmp al,1Bh
        je Branch127
        cmp al,7Fh
        je Branch127
        cmp al,1
        je Branch127
        cmp al,6
        je Branch128
        cmp al,1Ah
        je Branch129
        cmp al,0Dh
        je Branch130
        cmp al,20h
        jb Branch126
        cmp bx,word ptr Num3
        je Branch126
        mov byte ptr es:[bx][di],al
        call near ptr Branch24
        inc bx
        cmp bx,si
        jbe Branch126
        mov si,bx
        jmp short Branch126
Branch131:
        les di,dword ptr [bp+6]
        pop cx
        mov word ptr Num3,cx
        xor ax,ax
        mov word ptr es:[di+8],ax
        mov word ptr es:[di+0Ah],bx
        mov sp,bp
        pop bp
        retf 4
Branch128:
        cmp bx,si
        je Branch126
        mov al,byte ptr es:[bx][di]
        cmp al,20h
        jb Branch126
        call near ptr Branch24
        inc bx
        loop Branch128
Branch132:
        jmp short Branch126
Branch129:
        cmp byte ptr OpCrFlag3,0
        je Branch126
        mov byte ptr es:[bx][di],al
        inc bx
        jmp short Branch131
Branch127:
        or bx,bx
        je Branch132
        mov al,8
        call near ptr Branch24
        mov al,20h
        call near ptr Branch24
        mov al,8
        call near ptr Branch24
        dec bx
        loop Branch127
        jmp near ptr Branch126
Branch130:
        mov al,0Dh
        call near ptr Branch24
        mov al,0Ah
        call near ptr Branch24
        mov word ptr es:[bx][di],0A0Dh
        inc bx
        inc bx
        jmp short Branch131
Branch133:
        mov bx,sp
        les di,dword ptr ss:[bx+4]
        mov cx,offset Branch86
        mov bx,cx
        mov ax,offset Branch124
        cmp word ptr es:[di+2],0D7B1h
        je Branch134
        mov word ptr es:[di+2],0D7B2h
        mov ax,offset Branch121
        mov bx,ax
Branch134:
        mov word ptr es:[di+14h],ax
        mov word ptr es:[di+16h],cs
        mov word ptr es:[di+18h],bx
        mov word ptr es:[di+1Ah],cs
        mov word ptr es:[di+1Ch],cx
        mov word ptr es:[di+1Eh],cs
        xor ax,ax
        retf 4

; Assign Console.
AssignConsole:
        mov bx,sp
        les di,dword ptr ss:[bx+4]
        mov bx,offset Branch133
        mov word ptr es:[di+10h],bx
        mov word ptr es:[di+12h],cs
        mov word ptr es:[di+2],0D7B0h
        mov byte ptr es:[di+30h],0
        lea ax,IrqPFlag3[di]
        mov word ptr es:[di+0Eh],es
        mov word ptr es:[di+0Ch],ax
        mov ax,80h
        mov word ptr es:[di+4],ax
        dec ax
        dec ax
        mov word ptr Num3,ax
        retf 4

; Init Video.
InitVideo:
        call near ptr Branch40
        call near ptr Branch
        call near ptr GetAdapterType
        mov byte ptr OpCrFlag6,al
        mov byte ptr CheckSnow,0
        cmp byte ptr OpCrFlag8,1
        je Branch135
        cmp byte ptr OpCrFlag5,1
        jne Branch135
        inc byte ptr CheckSnow
Branch135:
        call near ptr Branch47
        retf
Branch136:
        mov ax,word ptr TimeNum
        mov es,ax
        mov di,6Ch
        mov al,byte ptr es:[di]
        sti
Branch137:
        cmp al,byte ptr es:[di]
        je Branch137
        xor dx,dx
        mov al,byte ptr es:[di]
        mov cx,0FFFFh
Branch138:
        call near ptr Branch35
        jne Branch139
        inc dx
        jmp short Branch138
Branch139:
        mov ax,37h
        xchg cx,ax
        not ax
        div cx
        mov word ptr Num4,ax
        retf

; Reset Console.
ResetConsole:
        xor al,al
        mov byte ptr Flag133,al
        mov byte ptr Flag120,al
        mov word ptr MousFlag7,50h
        mov word ptr Flag129,50h
        push cs
        call near ptr InitVideo
        mov byte ptr DirectVideo,0
        call near ptr Branch32
        push dx
        mov byte ptr DirectVideo,1
        call near ptr Branch32
        pop ax
        cmp ax,dx
        je Branch140
        mov byte ptr DirectVideo,0
Branch140:
        call near ptr Branch39
        mov dx,offset Branch37
        push ds
        mov ax,cs
        mov ds,ax
        mov ax,251Bh
        int 21h                         ; DOS services
        pop ds
        push cs
        call near ptr Branch136
        retn
Branch141:
        and byte ptr UserFlag50,77h
        retf
Branch142:
        or byte ptr UserFlag50,8
        retf
Branch143:
        mov al,byte ptr Flag126
        mov byte ptr UserFlag50,al
        retf
Branch144:
        mov bx,sp
        mov al,byte ptr ss:[bx+4]
        test al,0F0h
        je Branch145
        and al,0Fh
        or al,80h
Branch145:
        and byte ptr UserFlag50,70h
        or byte ptr UserFlag50,al
        call near ptr FlushScreen
        retf 2
Branch146:
        mov bx,sp
        mov al,byte ptr ss:[bx+4]
        and al,7
        mov cl,4
        shl al,cl
        and byte ptr UserFlag50,8Fh
        or byte ptr UserFlag50,al
        call near ptr FlushScreen
        retf 2

; Move Cursor.
MoveCursor:
        mov bx,sp
        mov dh,byte ptr ss:[bx+4]
        dec dh
        add dh,byte ptr Flag118
        jb Branch147
        cmp dh,byte ptr WindFlag35
        ja Branch147
        mov dl,byte ptr ss:[bx+6]
        dec dl
        add dl,byte ptr StarFlag29
        jb Branch147
        cmp dl,byte ptr WindFlag34
        ja Branch147
        call near ptr Branch26
Branch147:
        call near ptr FlushScreen
        retf 4
Branch148:
        mov bx,sp
        mov dh,byte ptr ss:[bx+4]
        dec dh
        mov dl,byte ptr ss:[bx+6]
        dec dl
        call near ptr Branch26
        retf 4

; Return the column relative to the left edge.
CursorCol:
        call near ptr Branch32
        sub dl,byte ptr StarFlag29
        inc dl
        xor ah,ah
        mov al,dl
        retf

; Return the row relative to the top edge.
CursorRow:
        call near ptr Branch32
        sub dh,byte ptr Flag118
        inc dh
        xor ah,ah
        mov al,dh
        retf
Branch149:
        call near ptr Branch40
        call near ptr Branch
        xor ax,ax
        test word ptr OpCrFlag4,100h
        je Branch150
        inc ax
Branch150:
        retf
Branch151:
        call near ptr Branch
        mov bx,sp
        mov ch,byte ptr ss:[bx+4]
        mov cl,byte ptr OpCrFlag5
        cmp cl,3
        jb Branch152
        mov ax,1112h
        cmp ch,1
        je Branch153
        dec ax
        cmp cl,3
        je Branch153
        mov ax,1114h
Branch153:
        xor bl,bl
        push bp
        int 10h                         ; Video BIOS
        pop bp
        mov ax,word ptr TimeNum
        mov es,ax
        mov di,87h
        shr ch,1
        jb Branch154
        and byte ptr es:[di],0FEh
        mov cx,607h
        jmp short Branch155
Branch154:
        or byte ptr es:[di],1
        mov cx,507h
Branch155:
        cmp byte ptr OpCrFlag4,7
        je Branch156
        mov ah,1
        push bp
        int 10h                         ; Video BIOS
        pop bp
Branch156:
        call near ptr Branch
        mov ah,12h
        mov bl,20h
        push bp
        int 10h                         ; Video BIOS
        pop bp
Branch152:
        retf 2
Branch157:
        call near ptr Branch40
        xor ah,ah
        retf

; Set Text Mode.
SetTextMode:
        mov bx,sp
        mov ax,word ptr TimeNum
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
        je Branch158
        mov al,1
        push ax
        push cs
        call near ptr Branch151
Branch158:
        call near ptr Branch40
        call near ptr Branch
        call near ptr Branch47
        cmp byte ptr Flag125,0
        jne Branch159
        call near ptr Branch39
Branch159:
        retf 2

; Set Window.
SetWindow:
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
        ja Branch160
        cmp dl,dh
        ja Branch160
        cmp dh,byte ptr MousFlag7
        jae Branch160
        cmp ch,byte ptr MousFlag8
        jae Branch160
        call near ptr Branch46
        mov dx,word ptr StarFlag29
        call near ptr Branch26
Branch160:
        retf 8

; Clear Window.
ClearWindow:
        mov bh,byte ptr UserFlag50
        mov cx,word ptr StarFlag29
        mov dx,word ptr WindFlag34
        xor al,al
        call near ptr Branch48
        mov dx,word ptr StarFlag29
        call near ptr Branch26
        call near ptr FlushScreen
        retf

; Delay for the requested number of milliseconds.
WaitMillis:
        mov bx,sp
        mov dx,word ptr ss:[bx+4]
        or dx,dx
        je Branch161
        mov ax,word ptr TimeNum
        mov es,ax
        xor di,di
        mov al,byte ptr es:[di]
Branch162:
        mov cx,word ptr Num4
        call near ptr Branch35
        dec dx
        jne Branch162
Branch161:
        retf 2
Branch163:
        mov bx,sp
        mov ch,byte ptr ss:[bx+6]
        mov cl,byte ptr ss:[bx+4]
        mov ah,1
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retf 4
Branch164:
        call near ptr Branch34
        retf
Branch165:
        call near ptr Branch34
        xor al,al
        xchg ah,al
        retf
Branch166:
        call near ptr Branch34
        xor ah,ah
        retf
Branch167:
        call near ptr Branch32
        inc dl
        xor ah,ah
        mov al,dl
        retf
Branch168:
        call near ptr Branch32
        inc dh
        xor ah,ah
        mov al,dh
        retf
Branch169:
        call near ptr Branch32
        inc dl
        inc dh
        mov ax,dx
        retf
Branch170:
        cmp byte ptr SetuFlag3,1
        jne Branch171
        mov ah,12h
        int 16h                         ; Keyboard BIOS
        jmp short Branch172
Branch171:
        mov ah,2
        int 16h                         ; Keyboard BIOS
Branch172:
        xor ah,ah
        retf
Branch173:
        mov bx,sp
        xor dx,dx
        cmp byte ptr SetuFlag3,1
        jne Branch174
        mov ah,11h
        int 16h                         ; Keyboard BIOS
        je Branch175
        cmp al,0E0h
        jne Branch176
        xor al,al
        jmp short Branch176
Branch174:
        mov ah,1
        int 16h                         ; Keyboard BIOS
        je Branch175
Branch176:
        inc dx
        les di,dword ptr ss:[bx+4]
        mov word ptr es:[di],ax
Branch175:
        mov ax,dx
        retf 4

; Set the speaker frequency in cycles per second.
StartTone:
        mov bx,sp
        mov bx,word ptr ss:[bx+4]
        mov ax,34DCh
        mov dx,12h
        cmp dx,bx
        jae Branch177
        div bx
        mov bx,ax
        in al,61h
        test al,3
        jne Branch178
        or al,3
        out 61h,al
        mov al,0B6h
        out 43h,al
Branch178:
        mov al,bl
        out 42h,al
        mov al,bh
        out 42h,al
Branch177:
        retf 2

; Disconnect the speaker from the timer.
StopTone:
        in al,61h
        and al,0FCh
        out 61h,al
        retf
Branch179:
        mov bx,sp
        mov al,byte ptr ss:[bx+4]
        mov ah,5
        push bp
        int 10h                         ; Video BIOS
        pop bp
        call near ptr Branch40
        retf 2
Branch180:
        call near ptr Branch32
        mov cx,dx
        mov dl,byte ptr WindFlag34
        mov bh,byte ptr UserFlag50
        xor al,al
        call near ptr Branch48
        retf
Branch181:
        call near ptr Branch32
        mov ch,dh
        mov cl,byte ptr StarFlag29
        mov dx,word ptr WindFlag34
        mov bh,byte ptr UserFlag50
        mov al,1
        cmp ch,dh
        jne Branch182
        xor al,al
Branch182:
        retn
Branch183:
        call near ptr Branch181
        call near ptr Branch67
        retf
Branch184:
        call near ptr Branch181
        call near ptr Branch48
        retf
Branch185:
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
        mov bh,byte ptr UserFlag50
        cmp ch,dh
        jne Branch186
        xor al,al
Branch186:
        retn
Branch187:
        call near ptr Branch185
        call near ptr Branch48
        retf 0Ah
Branch188:
        call near ptr Branch185
        call near ptr Branch67
        retf 0Ah
Branch189:
        call near ptr Branch38
        retf
Branch190:
        call near ptr Branch38
        mov al,ah
        retf
code    ends
        end
