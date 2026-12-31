; Low-level services for ApUart.
code    segment byte public
        assume  cs:code,ds:data
        public  ApUartUpdateApUart18
        public  ApUartUpdateApUart19
        public  ApUartUpdateApUart20
        public  ApUartUpdateApUart21
        public  UartIntOne
        public  UartIntTwo
        public  UartIntThree
        public  UartIntFour
        public  RunApUart
        public  ProcessApUart
code    ends
data    segment word public
        extrn   UartArea26:dword
        extrn   UartArea27:dword
        extrn   UartArea28:dword
        extrn   UartArea29:dword
        extrn   UartArea30:dword
        extrn   UartArea31:dword
        extrn   UartArea32:dword
        extrn   UartArea33:dword
data    ends
code    segment byte public
; Ap Uart Update Ap Uart.
ApUartUpdateApUart18:
        push ax
        push bx
        push cx
        push dx
        push ds
        push es
        push di
        mov ax,seg data
        mov ds,ax
        lds bx,dword ptr UartArea26
        jmp short Branch
        nop
; Ap Uart Update Ap Uart.
ApUartUpdateApUart19:
        push ax
        push bx
        push cx
        push dx
        push ds
        push es
        push di
        mov ax,seg data
        mov ds,ax
        lds bx,dword ptr UartArea27
        jmp short Branch
; Ap Uart Update Ap Uart.
ApUartUpdateApUart20:
        push ax
        push bx
        push cx
        push dx
        push ds
        push es
        push di
        mov ax,seg data
        mov ds,ax
        lds bx,dword ptr UartArea28
        jmp short Branch
; Ap Uart Update Ap Uart.
ApUartUpdateApUart21:
        push ax
        push bx
        push cx
        push dx
        push ds
        push es
        push di
        mov ax,seg data
        mov ds,ax
        lds bx,dword ptr UartArea29
        jmp short Branch
; Uart Int One.
UartIntOne:
        push ax
        push bx
        push cx
        push dx
        push ds
        push es
        push di
        mov ax,seg data
        mov ds,ax
        lds bx,dword ptr UartArea30
        jmp short Branch
; Uart Int Two.
UartIntTwo:
        push ax
        push bx
        push cx
        push dx
        push ds
        push es
        push di
        mov ax,seg data
        mov ds,ax
        lds bx,dword ptr UartArea31
        jmp short Branch
; Uart Int Three.
UartIntThree:
        push ax
        push bx
        push cx
        push dx
        push ds
        push es
        push di
        mov ax,seg data
        mov ds,ax
        lds bx,dword ptr UartArea32
        jmp short Branch
; Uart Int Four.
UartIntFour:
        push ax
        push bx
        push cx
        push dx
        push ds
        push es
        push di
        mov ax,seg data
        mov ds,ax
        lds bx,dword ptr UartArea33
        jmp short Branch
Branch:
        mov dx,word ptr [bx]
        mov cx,dx
        cld
        add dx,2
        in al,dx
        shr ax,1
        jb Branch2
Branch3:
        rcl ax,1
        push ax
        and ax,6
        mov di,ax
        jmp word ptr cs:Branch4[di]
Branch4:
        retf
Branch5:
        and byte ptr [bx-16E0h],bl
        pop ds
        aad 1Fh
Branch2:
        jmp near ptr Branch6
Branch7:
        mov dx,cx
        add dx,5
        in al,dx
        or byte ptr [bx+52h],al
        test al,10h
        je Branch8
        mov byte ptr [bx+59h],1
Branch8:
        jmp near ptr Branch9
Branch10:
        mov dx,cx
        in al,dx
        mov byte ptr [bx+63h],al
        test byte ptr [bx+54h],2
        je Branch11
        cmp al,byte ptr [bx+58h]
        jne Branch12
        mov byte ptr [bx+55h],1
        jmp near ptr Branch13
Branch12:
        cmp al,byte ptr [bx+57h]
        jne Branch11
        mov byte ptr [bx+55h],0
        cmp word ptr [bx+0Ah],0
        je Branch13
        push ds
        push bx
        call near ptr RunApUart
        jmp short Branch13
Branch11:
        test byte ptr [bx+54h],1
        je Branch14
        mov ax,word ptr [bx+6]
        cmp ax,word ptr [bx+0Eh]
        jl Branch14
        cmp byte ptr [bx+56h],0
        jne Branch14
        mov byte ptr [bx+56h],1
        mov ah,byte ptr [bx+58h]
        mov di,ds
        mov es,di
        call Branch15
Branch14:
        test byte ptr [bx+68h],3
        je Branch16
        mov ax,word ptr [bx+6]
        cmp ax,word ptr [bx+12h]
        jb Branch16
        test byte ptr [bx+69h],1
        jne Branch16
        mov al,byte ptr [bx+68h]
        xor byte ptr [bx+51h],al
        mov byte ptr [bx+69h],1
        mov al,byte ptr [bx+51h]
        mov dx,cx
        add dx,4
        out dx,al
Branch16:
        mov ax,word ptr [bx+4]
        cmp ax,word ptr [bx+6]
        jbe Branch17
        mov al,byte ptr [bx+63h]
        les di,dword ptr [bx+1Eh]
        stosb
        inc word ptr [bx+6]
        mov word ptr [bx+1Eh],di
        cmp di,word ptr [bx+26h]
        jb Branch13
        mov ax,word ptr [bx+1Ah]
        mov word ptr [bx+1Eh],ax
Branch13:
        pop ax
        test ax,0C0h
        je Branch18
        push ax
        mov dx,cx
        add dx,5
        in al,dx
        or byte ptr [bx+52h],al
        test ax,1
        je Branch19
        jmp near ptr Branch10
Branch19:
        jmp short Branch9
Branch17:
        inc word ptr [bx+0Ch]
        jmp short Branch9
Branch20:
        mov byte ptr [bx+5Ah],1
        mov dx,cx
        add dx,5
        in al,dx
        or byte ptr [bx+52h],al
        cmp word ptr [bx+0Ah],0
        je Branch21
        test byte ptr [bx+64h],3
        jne Branch21
        push ds
        push bx
        call near ptr RunApUart
        jmp short Branch9
Branch21:
        sub dx,4
        mov al,0Dh
        out dx,al
        mov byte ptr [bx+5Ch],0
        jmp short Branch9
Branch22:
        mov dx,cx
        add dx,6
        in al,dx
        mov ah,byte ptr [bx+50h]
        and ah,0Bh
        or al,ah
        mov byte ptr [bx+50h],al
        cmp word ptr [bx+0Ah],0
        je Branch9
        push ds
        push bx
        call near ptr RunApUart
Branch9:
        pop ax
Branch18:
        mov dx,cx
        add dx,2
        in al,dx
        shr ax,1
        jb Branch6
        jmp near ptr Branch3
Branch6:
        mov al,20h
        test word ptr [bx+2],1000h
        je Branch23
        out 0A0h,al
Branch23:
        out 20h,al
        cmp byte ptr [bx+5Fh],1
        je Branch24
        mov dx,cx
        inc dx
        in al,dx
        mov ah,al
        xor al,al
        out dx,al
        mov al,ah
        out dx,al
Branch24:
        pop di
        pop es
        pop ds
        pop dx
        pop cx
        pop bx
        pop ax
        iret
; Run Ap Uart.
RunApUart:
        push bp
        mov bp,sp
        push ds
        mov ds,word ptr [bp+6]
        mov bx,word ptr [bp+4]
        mov ah,byte ptr [bx+50h]
        xor ah,byte ptr [bx+65h]
        mov al,byte ptr [bx+66h]
        and al,ah
        je Branch25
        mov byte ptr [bx+64h],1
        jmp short Branch26
Branch25:
        test byte ptr [bx+54h],2
        je Branch27
        cmp byte ptr [bx+55h],1
        mov byte ptr [bx+64h],2
        je Branch26
Branch27:
        mov dx,word ptr [bx]
        inc dx
        mov al,0Fh
        out dx,al
        mov byte ptr [bx+5Ch],1
        les di,dword ptr [bx+32h]
        mov ah,byte ptr es:[di]
        call Branch15
        mov byte ptr [bx+64h],0
        dec word ptr [bx+0Ah]
        inc word ptr [bx+32h]
        mov ax,word ptr [bx+32h]
        cmp ax,word ptr [bx+36h]
        jne Branch26
        mov ax,word ptr [bx+2Ah]
        mov word ptr [bx+32h],ax
Branch26:
        pop ds
        pop bp
        retn 4
Branch15:
        cmp byte ptr [bx+5Ch],1
        jne Branch28
        mov byte ptr [bx+5Ah],0
Branch28:
        mov dx,word ptr [bx]
        add dx,5
Branch29:
        in al,dx
        test al,20h
        je Branch29
        mov al,ah
        mov dx,word ptr [bx]
        out dx,al
        retn
; Process Ap Uart.
ProcessApUart:
        push bp
        mov bp,sp
        push ds
        mov ds,word ptr [bp+8]
        mov bx,word ptr [bp+6]
        mov ah,byte ptr [bp+4]
        call Branch15
        pop ds
        pop bp
        retn 6
code    ends
        end
