; Read and write text cells during retrace.
code    segment byte public
        assume  cs:code,ds:data
        public  RunVideoHW
        public  VideoHWCallDos
code    ends
data    segment word public
        extrn   VideNum3:word
        extrn   VideFlag:byte
        extrn   Flag12:byte
        extrn   Flag13:byte
data    ends
code    segment byte public

; Calc Video Offset.
CalcVideoOffset:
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
        mov es,word ptr VideNum3
        retn
Branch:
        push bp
        mov bp,sp
        push ds
        mov ch,byte ptr [bp+0Ah]
        mov bl,byte ptr [bp+8]
        call near ptr CalcVideoOffset
        mov cl,byte ptr VideFlag
        lds si,dword ptr [bp+0Ch]
        cld
        lodsb
        xchg cx,ax
        jcxz Branch2
        mov ah,byte ptr [bp+6]
        rcr al,1
        jae Branch3
        mov dx,3DAh
Branch4:
        lodsb
        mov bx,ax
Branch5:
        in al,dx
        test al,8
        jne Branch6
        rcr al,1
        jb Branch5
Branch7:
        in al,dx
        rcr al,1
        jae Branch7
Branch6:
        mov ax,bx
        stosw
        loop Branch4
        jmp short Branch2
        nop
Branch3:
        lodsb
        stosw
        loop Branch3
Branch2:
        pop ds
        mov sp,bp
        pop bp
        retf 0Ah
Branch8:
        push bp
        mov bp,sp
        push ds
        mov ch,byte ptr [bp+8]
        mov bl,byte ptr [bp+6]
        call near ptr CalcVideoOffset
        mov cl,byte ptr VideFlag
        lds si,dword ptr [bp+0Ah]
        cld
        lodsb
        xchg cx,ax
        jcxz Branch9
        rcr al,1
        jae Branch10
        mov dx,3DAh
Branch11:
        lodsb
        mov ah,al
Branch12:
        in al,dx
        test al,8
        jne Branch13
        rcr al,1
        jb Branch12
Branch14:
        in al,dx
        rcr al,1
        jae Branch14
Branch13:
        mov al,ah
        stosb
        sti
        inc di
        loop Branch11
        jmp short Branch9
        nop
Branch10:
        movsb
        inc di
        loop Branch10
Branch9:
        pop ds
        mov sp,bp
        pop bp
        retf 8
Branch15:
        push bp
        mov bp,sp
        mov ch,byte ptr [bp+0Ah]
        mov bl,byte ptr [bp+8]
        call near ptr CalcVideoOffset
        inc di
        cld
        mov cx,word ptr [bp+0Ch]
        jcxz Branch16
        mov al,byte ptr [bp+6]
        cmp byte ptr VideFlag,1
        jne Branch17
        mov ah,al
        mov dx,3DAh
Branch18:
        in al,dx
        test al,8
        jne Branch19
        rcr al,1
        jb Branch18
Branch20:
        in al,dx
        rcr al,1
        jae Branch20
Branch19:
        mov al,ah
        stosb
        sti
        inc di
        loop Branch18
        jmp short Branch16
        nop
Branch17:
        stosb
        inc di
        loop Branch17
Branch16:
        mov sp,bp
        pop bp
        retf 8
Branch21:
        push bp
        mov bp,sp
        mov bx,ds
        mov al,byte ptr VideFlag
        les di,dword ptr [bp+8]
        lds si,dword ptr [bp+0Ch]
        mov cx,word ptr [bp+6]
        cld
        rcr al,1
        jae Branch22
        mov dx,3DAh
Branch23:
        in al,dx
        test al,8
        jne Branch24
        rcr al,1
        jb Branch23
Branch25:
        in al,dx
        rcr al,1
        jae Branch25
Branch24:
        lodsw
        sti
        stosw
        loop Branch23
        jmp short Branch26
        nop
Branch22:
        rep movsw
Branch26:
        mov ds,bx
        mov sp,bp
        pop bp
        retf 0Ah
Branch27:
        push bp
        mov bp,sp
        push ds
        mov al,byte ptr VideFlag
        les di,dword ptr [bp+8]
        lds si,dword ptr [bp+0Ch]
        mov cx,word ptr [bp+6]
        cld
        rcr al,1
        jae Branch28
        mov dx,3DAh
Branch29:
        lodsw
        mov bx,ax
Branch30:
        in al,dx
        test al,8
        jne Branch31
        rcr al,1
        jb Branch30
Branch32:
        in al,dx
        rcr al,1
        jae Branch32
Branch31:
        mov ax,bx
        stosw
        sti
        loop Branch29
        jmp short Branch33
        nop
Branch28:
        rep movsw
Branch33:
        pop ds
        mov sp,bp
        pop bp
        retf 0Ah
Branch34:
        mov ah,0Fh
        int 10h                         ; Video BIOS
        mov byte ptr Flag12,al
        retn

; Run Video HW.
RunVideoHW:
        call near ptr Branch34
        mov byte ptr Flag13,4
        mov cx,0FFFFh
        mov ax,1C00h
        int 10h                         ; Video BIOS
        cmp al,1Ch
        je Branch35
        mov byte ptr Flag13,3
        mov bl,32h
        mov ax,1200h
        int 10h                         ; Video BIOS
        cmp al,12h
        je Branch35
        mov byte ptr Flag13,2
        mov bx,0FF10h
        mov cx,0FFFFh
        mov ax,1200h
        int 10h                         ; Video BIOS
        xor al,al
        cmp cx,-1
        je Branch36
        cmp bh,1
        ja Branch36
        cmp bh,1
        je Branch37
        cmp byte ptr Flag12,7
        je Branch36
        jmp short Branch35
Branch37:
        cmp byte ptr Flag12,7
        jne Branch36
Branch35:
        mov al,byte ptr Flag13
        retf
Branch36:
        mov byte ptr Flag13,1
        cmp byte ptr Flag12,7
        jne Branch35
        mov byte ptr Flag13,0
        jmp short Branch35

; Video HWCall Dos.
VideoHWCallDos:
        call near ptr Branch34
        retf
code    ends
        end
