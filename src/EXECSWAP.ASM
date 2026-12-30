; Low-level services for ExecSwap.
code    segment byte public
        assume  cs:code,ds:data
        public  SwapAndExec
        public  SetSwapMessages
        public  EmsInstalled
        public  LinearAddress
        public  EmsPageFrame
        public  AllocEmsPages
        public  ExecSwapUpdateExecSwap12
code    ends
data    segment word public
        extrn   ExecArea:word
        extrn   ExecArea4:word
        extrn   ExecArea5:word
        extrn   ExecArea6:word
        extrn   ExecArea7:word
        extrn   ExecArea8:word
        extrn   ExecArea9:word
        extrn   ExecArea10:byte
        extrn   ExecArea11:byte
        extrn   ExecArea12:word
        extrn   ExecArea13:word
        extrn   ExecArea14:word
        extrn   ExecArea15:word
        extrn   ExecArea16:word
        extrn   ExecArea17:word
        extrn   ExecArea18:word
        extrn   ExecArea19:word
        extrn   ExecArea20:byte
        extrn   ExecArea23:word
        extrn   SwapSize:word
        extrn   ExecArea24:word
        extrn   SwapToEms:byte
        extrn   SwapToDisk:byte
        extrn   SwapToXms:byte
        extrn   ExecArea25:word
        extrn   ExecArea26:word
        extrn   ExecArea27:word
        extrn   XmsDArea:word
        extrn   XmsDArea2:word
        extrn   DosStatus:word
data    ends
code    segment byte public
Branch    db 0,0
Branch2    db 0,0
Branch3    db 0,0
Branch4    db 0,0
Branch5    db 0,0
Branch6    db 0,0
Branch7    db 0,0
Branch8    db 0,0
Branch9    db 4 dup (0)
Branch10    db 0
Branch11    db 0
Branch12    db 0,0
Branch13    db 0,0
Branch14:
        iret
Branch15    db 0,0
Branch16    db 0,0
Branch17    db 0,0
Branch18    db 0,0
Branch19    db 0,0
Branch20    db 0,0
Branch21    db 0,0
Branch22    db 0,0
Branch23    db 0,0
Branch24    db 0,0
Branch25    db 0,0
Branch26    db 0,0
Branch27    db 0,0
Branch28    db 514 dup (0)
Branch29    db 16 dup (0)
Branch30    db 53h,77h,61h,70h,70h,69h,6Eh,67h,20h,6Fh,75h,74h,2Eh,2Eh,2Eh
Branch31    db 0Dh,20h,20h,20h,20h,20h,20h,20h,20h,20h,20h,20h,20h,20h,20h,20h
         db 0Dh
Branch32    db 0Dh,0Ah,53h,77h,61h,70h,70h,69h,6Eh,67h,20h,69h,6Eh,2Eh,2Eh,2Eh
Branch33    db 0Dh,20h,20h,20h,20h,20h,20h,20h,20h,20h,20h,20h,20h,20h,20h,0Dh
Branch34    db 1
; Save the parent and give its memory to DOS.
SwapAndExec:
        push bp
        mov bp,sp
        les di,dword ptr [bp+6]
        mov word ptr cs:Branch20,di
        mov word ptr cs:Branch21,es
        les di,dword ptr [bp+0Ah]
        mov word ptr cs:Branch18,di
        mov word ptr cs:Branch19,es
        mov word ptr cs:Branch16,sp
        mov word ptr cs:Branch17,ss
        mov word ptr cs:Branch15,ds
        mov ax,word ptr SwapSize
        mov word ptr cs:Branch,ax
        mov ax,word ptr ExecArea24
        mov word ptr cs:Branch2,ax
        mov ax,word ptr ExecArea25
        mov word ptr cs:Branch3,ax
        mov ax,word ptr ExecArea26
        mov word ptr cs:Branch4,ax
        mov ax,word ptr ExecArea27
        mov word ptr cs:Branch5,ax
        mov ax,word ptr ExecArea23
        mov word ptr cs:Branch6,ax
        mov word ptr cs:Branch7,1
        push ds
        push cs
        pop ds
        mov ax,351Bh
        int 21h                         ; DOS services
        mov word ptr ExecArea14,bx
        mov word ptr ExecArea15,es
        mov ax,3523h
        int 21h                         ; DOS services
        mov word ptr ExecArea16,bx
        mov word ptr ExecArea17,es
        mov ax,251Bh
        mov dx,offset Branch14
        int 21h                         ; DOS services
        mov al,23h
        int 21h                         ; DOS services
        cmp byte ptr ExecArea20,1
        jne Branch35
        mov ah,40h
        mov bx,2
        mov cx,0Fh
        mov dx,offset Branch30
        int 21h                         ; DOS services
Branch35:
        pop ds
        mov ax,word ptr SwapSize
        mov word ptr cs:Branch8,ax
        mov ax,word ptr ExecArea24
        mov word ptr cs:Branch9,ax
        mov byte ptr cs:Branch10,0
        mov byte ptr cs:Branch11,0
        cmp byte ptr SwapToEms,0
        je Branch36
        jmp short Branch37
Branch36:
        cmp byte ptr SwapToXms,0
        je Branch38
        jmp near ptr Branch39
Branch38:
        cmp byte ptr SwapToDisk,0
        jne Branch40
        jmp near ptr Branch41
Branch40:
        push cs
        pop ds
        mov bx,word ptr cs:Branch5
        mov ax,4200h
        xor cx,cx
        xor dx,dx
        int 21h                         ; DOS services
        jae Branch42
        jmp near ptr Branch41
Branch42:
        mov cx,8000h
        cmp word ptr cs:Branch9,0
        jne Branch43
        cmp word ptr cs:Branch8,8000h
        jae Branch43
        mov cx,word ptr cs:Branch8
Branch43:
        sub word ptr cs:Branch8,cx
        sbb word ptr cs:Branch9,0
        mov dx,offset SetSwapMessages
        mov ah,40h
        int 21h                         ; DOS services
        jb Branch44
        cmp ax,cx
        je Branch45
Branch44:
        jmp near ptr Branch41
Branch45:
        mov ax,ds
        add ax,800h
        mov ds,ax
        mov ax,word ptr cs:Branch8
        or ax,word ptr cs:Branch9
        jne Branch42
        mov ah,45h
        int 21h                         ; DOS services
        jb Branch46
        mov bx,ax
        mov ah,3Eh
        int 21h                         ; DOS services
Branch46:
        jmp near ptr Branch47
Branch37:
        mov es,word ptr ExecArea26
        mov dx,word ptr ExecArea25
        mov ah,47h
        int 67h                         ; Expanded memory manager
        xor bx,bx
        mov ax,cs
        mov ds,ax
Branch48:
        mov ax,4400h
        int 67h                         ; Expanded memory manager
        or ah,ah
        je Branch49
        jmp near ptr Branch41
Branch49:
        mov cx,4000h
        cmp word ptr cs:Branch9,0
        jne Branch50
        cmp word ptr cs:Branch8,4000h
        jae Branch50
        mov cx,word ptr cs:Branch8
Branch50:
        sub word ptr cs:Branch8,cx
        sbb word ptr cs:Branch9,0
        xor di,di
        mov si,offset SetSwapMessages
        cld
        shr cx,1
        jae Branch51
        movsb
Branch51:
        rep movsw
        inc bx
        mov ax,ds
        add ax,400h
        mov ds,ax
        mov ax,word ptr cs:Branch8
        or ax,word ptr cs:Branch9
        jne Branch48
        mov byte ptr cs:Branch10,1
        jmp short Branch47
Branch39:
        mov ax,word ptr XmsDArea
        mov word ptr cs:Branch12,ax
        mov ax,word ptr XmsDArea2
        mov word ptr cs:Branch13,ax
        mov ax,cs
        mov es,ax
        mov bx,offset SetSwapMessages
        mov di,offset Branch29
        mov si,di
        cld
        mov ax,word ptr cs:Branch8
        mov dx,word ptr cs:Branch9
        test ax,1
        je Branch52
        add ax,1
        adc dx,0
Branch52:
        stosw
        mov ax,dx
        stosw
        xor ax,ax
        stosw
        mov ax,bx
        stosw
        mov ax,cs
        stosw
        mov ax,word ptr cs:Branch3
        stosw
        xor ax,ax
        stosw
        stosw
        mov ah,0Bh
        push ds
        push cs
        pop ds
        call dword ptr cs:Branch12
        pop ds
        mov byte ptr cs:Branch11,1
Branch47:
        push cs
        pop ds
        cmp byte ptr ExecArea20,1
        jne Branch53
        mov ah,40h
        mov bx,2
        mov cx,11h
        mov dx,offset Branch31
        int 21h                         ; DOS services
Branch53:
        mov ah,2Fh
        int 21h                         ; DOS services
        mov word ptr ExecArea18,bx
        mov word ptr ExecArea19,es
        mov ax,word ptr ExecArea6
        mov es,ax
        dec ax
        mov ds,ax
        mov cx,word ptr ExecArea
        mov word ptr cs:Branch22,cx
        mov ax,offset Branch29
        mov bx,cs
        cli
        mov ss,bx
        mov sp,ax
        sti
        mov bp,sp
        sub sp,0EEh
        mov ax,offset Branch54
        mov cl,4
        shr ax,cl
        add bx,ax
        sub bx,word ptr cs:Branch6
        mov ah,4Ah
        int 21h                         ; DOS services
        jae Branch55
        jmp near ptr Branch56
Branch55:
        mov ax,word ptr es:[2Ch]
        mov word ptr [bp-0Eh],ax
        push ss
        pop es
        cld
        lds si,dword ptr cs:Branch18
        lea di,[bp-6Eh]
        lodsb
        cmp al,3Fh
        jb Branch57
        mov al,3Fh
Branch57:
        mov cl,al
        xor ch,ch
        rep movsb
        xor al,al
        stosb
        lds si,dword ptr cs:Branch20
        lea di,[bp-0EEh]
        lodsb
        cmp al,7Eh
        jb Branch58
        mov al,7Eh
Branch58:
        stosb
        mov cl,al
        xor ch,ch
        rep movsb
        mov al,0Dh
        stosb
        push ss
        pop ds
        lea si,[bp-0EEh]
        mov word ptr [bp-0Ch],si
        mov word ptr [bp-0Ah],ds
        inc si
        lea di,[bp-1Eh]
        mov word ptr [bp-8],di
        mov word ptr [bp-6],es
        mov ax,2901h
        int 21h                         ; DOS services
        lea di,[bp-2Eh]
        mov word ptr [bp-4],di
        mov word ptr [bp-2],es
        mov ax,2901h
        int 21h                         ; DOS services
        lea dx,[bp-6Eh]
        lea bx,[bp-0Eh]
        mov ax,4B00h
        int 21h                         ; DOS services
        jb Branch59
        xor ax,ax
Branch59:
        mov word ptr cs:Branch7,ax
        mov ax,offset Branch29
        mov bx,cs
        cli
        mov ss,bx
        mov sp,ax
        sti
        mov es,word ptr cs:Branch6
        mov bx,word ptr cs:Branch22
        mov ah,4Ah
        int 21h                         ; DOS services
        jae Branch56
        mov ax,4C01h
        int 21h                         ; DOS services
Branch56:
        mov dx,word ptr cs:Branch27
        mov ds,word ptr cs:Branch28
        mov ah,1Ah
        int 21h                         ; DOS services
        push cs
        pop ds
        mov ax,251Bh
        mov dx,offset Branch14
        int 21h                         ; DOS services
        mov al,23h
        int 21h                         ; DOS services
        cmp byte ptr ExecArea20,1
        jne Branch60
        xor bh,bh
        mov ah,3
        int 10h                         ; Video BIOS
        mov word ptr ExecArea9,dx
        mov ah,40h
        mov bx,2
        mov cx,10h
        mov dx,offset Branch32
        int 21h                         ; DOS services
Branch60:
        mov ax,word ptr ExecArea4
        mov word ptr ExecArea7,ax
        mov ax,word ptr ExecArea5
        mov word ptr ExecArea8,ax
        cmp byte ptr ExecArea10,0
        je Branch61
        jmp short Branch62
Branch61:
        cmp byte ptr ExecArea11,0
        je Branch63
        jmp near ptr Branch64
Branch63:
        push cs
        pop ds
        mov bx,word ptr cs:Branch5
        mov ax,4200h
        xor cx,cx
        xor dx,dx
        int 21h                         ; DOS services
        jae Branch65
        mov ax,4C01h
        int 21h                         ; DOS services
Branch65:
        mov cx,8000h
        cmp word ptr cs:Branch9,0
        jne Branch66
        cmp word ptr cs:Branch8,8000h
        jae Branch66
        mov cx,word ptr cs:Branch8
Branch66:
        sub word ptr cs:Branch8,cx
        sbb word ptr cs:Branch9,0
        mov dx,offset SetSwapMessages
        mov ah,3Fh
        int 21h                         ; DOS services
        jae Branch67
        mov ax,4C01h
        int 21h                         ; DOS services
Branch67:
        cmp ax,cx
        je Branch68
        mov ax,4C01h
        int 21h                         ; DOS services
Branch68:
        mov ax,ds
        add ax,800h
        mov ds,ax
        mov ax,word ptr cs:Branch8
        or ax,word ptr cs:Branch9
        jne Branch65
        jmp near ptr Branch41
Branch62:
        mov ds,word ptr cs:Branch4
        mov dx,word ptr cs:Branch3
        mov ax,cs
        mov es,ax
        xor bx,bx
Branch69:
        mov ax,4400h
        int 67h                         ; Expanded memory manager
        or ah,ah
        je Branch70
        mov ax,4C01h
        int 21h                         ; DOS services
Branch70:
        mov cx,4000h
        cmp word ptr cs:Branch9,0
        jne Branch71
        cmp word ptr cs:Branch8,4000h
        jae Branch71
        mov cx,word ptr cs:Branch8
Branch71:
        sub word ptr cs:Branch8,cx
        sbb word ptr cs:Branch9,0
        xor si,si
        mov di,offset SetSwapMessages
        cld
        shr cx,1
        jae Branch72
        movsb
Branch72:
        rep movsw
        inc bx
        mov ax,es
        add ax,400h
        mov es,ax
        mov ax,word ptr cs:Branch8
        or ax,word ptr cs:Branch9
        jne Branch69
        mov ah,48h
        int 67h                         ; Expanded memory manager
        jmp short Branch41
Branch64:
        mov ax,cs
        mov es,ax
        mov bx,offset SetSwapMessages
        mov di,offset Branch29
        mov si,di
        cld
        mov ax,word ptr cs:Branch8
        mov dx,word ptr cs:Branch9
        test ax,1
        je Branch73
        add ax,1
        adc dx,0
Branch73:
        stosw
        mov ax,dx
        stosw
        mov ax,word ptr cs:Branch3
        stosw
        xor ax,ax
        stosw
        stosw
        xor ax,ax
        stosw
        mov ax,bx
        stosw
        mov ax,cs
        stosw
        mov ah,0Bh
        push ds
        push cs
        pop ds
        call dword ptr cs:Branch12
        pop ds
Branch41:
        push cs
        pop ds
        cmp byte ptr ExecArea20,1
        jne Branch74
        mov ah,40h
        mov bx,2
        mov cx,10h
        mov dx,offset Branch33
        int 21h                         ; DOS services
        xor bh,bh
        mov ah,2
        mov dx,word ptr ExecArea9
        int 10h                         ; Video BIOS
Branch74:
        cli
        mov ss,word ptr ExecArea13
        mov sp,word ptr ExecArea12
        sti
        mov ax,251Bh
        mov dx,word ptr cs:Branch23
        mov ds,word ptr cs:Branch24
        int 21h                         ; DOS services
        mov ax,2523h
        mov dx,word ptr cs:Branch25
        mov ds,word ptr cs:Branch26
        int 21h                         ; DOS services
        mov ds,word ptr cs:Branch15
        mov ax,word ptr cs:Branch7
        mov word ptr DosStatus,ax
        pop bp
        retf 8
        nop
; Set Swap Messages.
SetSwapMessages:
        mov bx,sp
        mov al,byte ptr ss:[bx+4]
        mov byte ptr cs:Branch34,al
        retf 2
Branch75:
        inc bp
        dec bp
Branch54:
        dec bp
        pop ax
        pop ax
        pop ax
        pop ax
        xor byte ptr [bx+si],al
; Ems Installed.
EmsInstalled:
        mov ax,3567h
        int 21h                         ; DOS services
        mov ax,es
        or ax,bx
        jne Branch76
        cmp byte ptr es:[bx],0CFh
        jne Branch76
        xor al,al
        retf
Branch76:
        push ds
        push cs
        pop ds
        mov dx,offset Branch75
        mov ax,3D02h
        int 21h                         ; DOS services
        pop ds
        mov bx,ax
        mov al,0
        jb Branch77
        mov ax,4400h
        int 21h                         ; DOS services
        jb Branch78
        and dx,80h
        je Branch78
        mov ax,4407h
        int 21h                         ; DOS services
        jb Branch78
        or al,al
        je Branch78
        push bx
        mov ah,30h
        int 21h                         ; DOS services
        pop bx
        xchg ah,al
        cmp ax,30Ah
        jb Branch79
        mov ax,440Ah
        int 21h                         ; DOS services
        jb Branch79
        and dx,8000h
        jne Branch78
Branch79:
        mov al,1
        jmp short Branch80
Branch78:
        xor al,al
Branch80:
        push ax
        mov ah,3Eh
        int 21h                         ; DOS services
        pop ax
Branch77:
        retf
; Linear Address.
LinearAddress:
        mov bx,sp
        mov ax,word ptr ss:[bx+4]
        xor dx,dx
        mov cx,4
Branch81:
        shl ax,1
        rcl dx,1
        loop Branch81
        add ax,word ptr ss:[bx+2]
        adc dx,0
        push dx
        push ax
        mov ax,word ptr ss:[bx+8]
        xor dx,dx
        mov cx,4
Branch82:
        shl ax,1
        rcl dx,1
        loop Branch82
        add ax,word ptr ss:[bx+6]
        adc dx,0
        pop bx
        pop cx
        sub ax,bx
        sbb dx,cx
        retn 8
; Obtain the segment of the EMS page frame.
EmsPageFrame:
        mov ah,41h
        int 67h                         ; Expanded memory manager
        or ah,ah
        mov ax,bx
        je Branch83
        xor ax,ax
Branch83:
        retf
; Alloc Ems Pages.
AllocEmsPages:
        mov bx,sp
        mov bx,word ptr ss:[bx+4]
        mov ah,43h
        int 67h                         ; Expanded memory manager
        or ah,ah
        mov ax,dx
        je Branch84
        mov ax,0FFFFh
Branch84:
        retf 2
; Exec Swap Update Exec Swap.
ExecSwapUpdateExecSwap12:
        mov bx,sp
        mov dx,word ptr ss:[bx+4]
        mov ah,45h
        int 67h                         ; Expanded memory manager
        retf 2
code    ends
        end
