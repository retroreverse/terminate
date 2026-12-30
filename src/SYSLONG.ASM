; Long integer arithmetic for the 8086.
code    segment byte public
        assume  cs:code
        locals  @@
        extrn   HaltError:near
        public  LongMul
        public  LongDiv
        public  LongShr
        public  LongShl
; Long Mul.
LongMul proc    far
        mov     si,ax
        mov     di,dx
        mul     cx
        push    ax
        push    dx
        mov     ax,si
        mul     bx
        mov     bx,ax
        mov     ax,di
        mul     cx
        mov     cx,ax
        pop     dx
        pop     ax
        add     dx,bx
        add     dx,cx
        ret
LongMul endp

; Long Div.
LongDiv proc    far
        push    bp
        xor     bp,bp
        or      dx,dx
        jns     @@1
        inc     bp
        neg     ax
        adc     dx,0
        neg     dx
@@1:    or      bx,bx
        je      @@6
        jns     @@2
        inc     bp
        inc     bp
        neg     cx
        adc     bx,0
        neg     bx
        je      @@7
@@2:    push    bp
        mov     si,cx
        mov     di,bx
        xor     bx,bx
        mov     cx,dx
        mov     dx,ax
        xor     ax,ax
        mov     bp,16
@@3:    shl     ax,1
        rcl     dx,1
        rcl     cx,1
        rcl     bx,1
        inc     ax
        sub     cx,si
        sbb     bx,di
        jae     @@4
        dec     ax
        add     cx,si
        adc     bx,di
@@4:    dec     bp
        jne     @@3
        pop     bp
        jmp     short @@8
@@5:    pop     bp
        mov     ax,200
        jmp     HaltError
@@6:    jcxz    @@5
@@7:    xchg    ax,bx
        xchg    ax,dx
        div     cx
        xchg    ax,bx
        div     cx
        mov     cx,dx
        mov     dx,bx
        xor     bx,bx
@@8:    shr     bp,1
        jae     @@9
        neg     cx
        adc     bx,0
        neg     bx
        inc     bp
@@9:    dec     bp
        jne     @@10
        neg     ax
        adc     dx,0
        neg     dx
@@10:   pop     bp
        ret
LongDiv endp

; Long Shr.
LongShr proc    far
        and     cx,31
        je      @@2
@@1:    shr     dx,1
        rcr     ax,1
        loop    @@1
@@2:    ret
LongShr endp

; Long Shl.
LongShl proc    far
        and     cx,31
        je      @@2
@@1:    shl     ax,1
        rcl     dx,1
        loop    @@1
@@2:    ret
LongShl endp
code    ends
        end
