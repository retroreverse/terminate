; Low-level services for InteKeyb.
code    segment byte public
        assume  cs:code,ds:data
        public  GetInteKeyb
        public  InteKeybGetInteKeyb
code    ends
data    segment word public
        extrn   InteArea:word
        extrn   InteArea2:byte
        extrn   InteArea13:byte
        extrn   InteArea14:byte
data    ends
code    segment byte public
Branch:
        xor ax,ax
        mov cl,al
        mov bh,al
        dec ch
        shr cx,1
        mov di,cx
        shr di,1
        shr di,1
        add di,cx
        dec bx
        shl bx,1
        add di,bx
        mov es,word ptr InteArea
        retn
Branch2:
        push bp
        mov bp,sp
        push ds
        mov ch,byte ptr [bp+0Ah]
        mov bl,byte ptr [bp+8]
        call Branch
        mov cl,byte ptr InteArea2
        lds si,dword ptr [bp+0Ch]
        cld
        lodsb
        xchg ax,cx
        jcxz Branch3
        mov ah,byte ptr [bp+6]
        rcr al,1
        jae Branch4
        mov dx,3DAh
Branch5:
        lodsb
        mov bx,ax
Branch6:
        in al,dx
        test al,8
        jne Branch7
        rcr al,1
        jb Branch6
Branch8:
        in al,dx
        rcr al,1
        jae Branch8
Branch7:
        mov ax,bx
        stosw
        loop Branch5
        jmp short Branch3
        nop
Branch4:
        lodsb
        stosw
        loop Branch4
Branch3:
        pop ds
        mov sp,bp
        pop bp
        retf 0Ah
Branch9:
        push bp
        mov bp,sp
        push ds
        mov ch,byte ptr [bp+8]
        mov bl,byte ptr [bp+6]
        call Branch
        mov cl,byte ptr InteArea2
        lds si,dword ptr [bp+0Ah]
        cld
        lodsb
        xchg ax,cx
        jcxz Branch10
        rcr al,1
        jae Branch11
        mov dx,3DAh
Branch12:
        lodsb
        mov ah,al
Branch13:
        in al,dx
        test al,8
        jne Branch14
        rcr al,1
        jb Branch13
Branch15:
        in al,dx
        rcr al,1
        jae Branch15
Branch14:
        mov al,ah
        stosb
        sti
        inc di
        loop Branch12
        jmp short Branch10
        nop
Branch11:
        movsb
        inc di
        loop Branch11
Branch10:
        pop ds
        mov sp,bp
        pop bp
        retf 8
Branch16:
        push bp
        mov bp,sp
        mov ch,byte ptr [bp+0Ah]
        mov bl,byte ptr [bp+8]
        call Branch
        inc di
        cld
        mov cx,word ptr [bp+0Ch]
        jcxz Branch17
        mov al,byte ptr [bp+6]
        cmp byte ptr InteArea2,1
        jne Branch18
        mov ah,al
        mov dx,3DAh
Branch19:
        in al,dx
        test al,8
        jne Branch20
        rcr al,1
        jb Branch19
Branch21:
        in al,dx
        rcr al,1
        jae Branch21
Branch20:
        mov al,ah
        stosb
        sti
        inc di
        loop Branch19
        jmp short Branch17
        nop
Branch18:
        stosb
        inc di
        loop Branch18
Branch17:
        mov sp,bp
        pop bp
        retf 8
Branch22:
        push bp
        mov bp,sp
        mov bx,ds
        mov al,byte ptr InteArea2
        les di,dword ptr [bp+8]
        lds si,dword ptr [bp+0Ch]
        mov cx,word ptr [bp+6]
        cld
        rcr al,1
        jae Branch23
        mov dx,3DAh
Branch24:
        in al,dx
        test al,8
        jne Branch25
        rcr al,1
        jb Branch24
Branch26:
        in al,dx
        rcr al,1
        jae Branch26
Branch25:
        lodsw
        sti
        stosw
        loop Branch24
        jmp short Branch27
        nop
Branch23:
        rep movsw
Branch27:
        mov ds,bx
        mov sp,bp
        pop bp
        retf 0Ah
Branch28:
        push bp
        mov bp,sp
        push ds
        mov al,byte ptr InteArea2
        les di,dword ptr [bp+8]
        lds si,dword ptr [bp+0Ch]
        mov cx,word ptr [bp+6]
        cld
        rcr al,1
        jae Branch29
        mov dx,3DAh
Branch30:
        lodsw
        mov bx,ax
Branch31:
        in al,dx
        test al,8
        jne Branch32
        rcr al,1
        jb Branch31
Branch33:
        in al,dx
        rcr al,1
        jae Branch33
Branch32:
        mov ax,bx
        stosw
        sti
        loop Branch30
        jmp short Branch34
        nop
Branch29:
        rep movsw
Branch34:
        pop ds
        mov sp,bp
        pop bp
        retf 0Ah
Branch35:
        mov ah,0Fh
        int 10h                         ; Video BIOS
        mov byte ptr InteArea13,al
        retn
; Get Inte Keyb.
GetInteKeyb:
        call Branch35
        mov byte ptr InteArea14,4
        mov cx,0FFFFh
        mov ax,1C00h
        int 10h                         ; Video BIOS
        cmp al,1Ch
        je Branch36
        mov byte ptr InteArea14,3
        mov bl,32h
        mov ax,1200h
        int 10h                         ; Video BIOS
        cmp al,12h
        je Branch36
        mov byte ptr InteArea14,2
        mov bx,0FF10h
        mov cx,0FFFFh
        mov ax,1200h
        int 10h                         ; Video BIOS
        xor al,al
        cmp cx,0FFFFh
        je Branch37
        cmp bh,1
        ja Branch37
        cmp bh,1
        je Branch38
        cmp byte ptr InteArea13,7
        je Branch37
        jmp short Branch36
Branch38:
        cmp byte ptr InteArea13,7
        jne Branch37
Branch36:
        mov al,byte ptr InteArea14
        retf
Branch37:
        mov byte ptr InteArea14,1
        cmp byte ptr InteArea13,7
        jne Branch36
        mov byte ptr InteArea14,0
        jmp short Branch36
; Inte Keyb Get Inte Keyb.
InteKeybGetInteKeyb:
        call Branch35
        retf
code    ends
        end
