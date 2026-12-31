; DOS country tables and case conversion.
code    segment byte public
        assume  cs:code,ds:data
        public  InitCountryTable
        public  CountryUpper
        public  UpperText
        public  MoveStringData
code    ends
data    segment word public
        extrn   DosLower:byte
        extrn   DefFlag57:byte
        extrn   StrCArea:byte
        extrn   StrCBuf4:word
        extrn   Num:word
data    ends
code    segment byte public

; Init Country Table.
InitCountryTable:
        push bp
        mov bp,sp
        sub sp,22h
        mov ah,30h
        int 21h                         ; DOS services
        cmp al,2
        jbe Branch
        mov ax,3800h
        mov dx,sp
        push ds
        push ss
        pop ds
        int 21h                         ; DOS services
        pop ds
        jb Branch
        mov ax,word ptr [bp-0Eh]
        mov word ptr Num,ax
        mov ax,word ptr [bp-10h]
        mov word ptr StrCBuf4,ax
Branch:
        mov sp,bp
        pop bp
        retn

; Upper AL.
UpperAL:
        cmp al,80h
        jb Branch2
        cmp al,0A5h
        ja Branch3
        sub al,80h
        mov bx,offset StrCArea
        push ds
        push ax
        mov ax,seg DATA
        mov ds,ax
        pop ax
        xlatb
        pop ds
        jmp short Branch3
Branch2:
        cmp al,61h
        jb Branch3
        cmp al,7Ah
        ja Branch3
        sub al,20h
Branch3:
        retf

; Country Upper.
CountryUpper:
        mov bx,sp
        mov al,byte ptr ss:[bx+4]
        push cs
        call near ptr UpperAL
        retf 2

; Lower AL.
LowerAL:
        cmp al,80h
        jb Branch4
        cmp al,0A5h
        ja Branch5
        sub al,80h
        mov bx,offset DosLower
        push ds
        push ax
        mov ax,seg DATA
        mov ds,ax
        pop ax
        xlatb
        pop ds
        jmp short Branch5
Branch4:
        cmp al,41h
        jb Branch5
        cmp al,5Ah
        ja Branch5
        add al,20h
Branch5:
        retf

; Country Lower.
CountryLower:
        mov bx,sp
        mov al,byte ptr ss:[bx+4]
        push cs
        call near ptr LowerAL
        retf 2

; Lower Text.
LowerText:
        mov dx,offset LowerAL
        jmp short Branch6

; Upper Text.
UpperText:
        mov dx,offset UpperAL
Branch6:
        mov bx,sp
        push ds
        cld
        lds si,dword ptr ss:[bx+4]
        les di,dword ptr ss:[bx+8]
        lodsb
        stosb
        xor ch,ch
        mov cl,al
        jcxz Branch7
Branch8:
        lodsb
        push cs
        call dx
        stosb
        loop Branch8
Branch7:
        pop ds
        retf 4

; Move String Data.
MoveStringData:
        push bp
        mov bp,sp
        push ds
        mov al,byte ptr DefFlag57
        lds si,dword ptr [bp+0Ch]
        les di,dword ptr [bp+8]
        mov cx,word ptr [bp+6]
        jcxz Branch9
        mov dx,ds
        mov bx,es
        cmp al,1
        jb Branch10
        cmp bx,dx
        je Branch11
        jmp short Branch12
Branch10:
        cmp bx,dx
        je Branch11
        push cx
        mov ax,si
        mov cl,4
        shr ax,cl
        add dx,ax
        and si,0Fh
        mov ax,di
        mov cl,4
        shr ax,cl
        add bx,ax
        and di,0Fh
        pop cx
        mov ds,dx
        mov es,bx
        cmp dx,bx
        ja Branch12
        jb Branch13
Branch11:
        cmp si,di
        ja Branch12
Branch13:
        std
        add si,cx
        add di,cx
        dec si
        dec di
        test di,1
        jne Branch14
        movsb
        dec cx
Branch14:
        dec si
        dec di
        shr cx,1
        rep movsw
        jae Branch9
        inc si
        inc di
        jmp short Branch15
Branch12:
        cld
        test di,1
        je Branch16
        movsb
        dec cx
Branch16:
        shr cx,1
        rep movsw
        jae Branch9
Branch15:
        movsb
Branch9:
        pop ds
        pop bp
        retf 0Ah
code    ends
        end
