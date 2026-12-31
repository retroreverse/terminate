; Long integer arithmetic for the 8086.
.286
CODE    SEGMENT BYTE PUBLIC
        ASSUME CS:CODE
        EXTRN HaltError:NEAR
        public  MoveRecord
        public  LongMul
        public  LongDiv
        public  LongShr
        public  LongShl
; Move Record.
MoveRecord PROC FAR
        mov     bx,sp
        mov     dx,ds
        lds     si,ss:[bx+10]
        les     di,ss:[bx+6]
        mov     cx,ss:[bx+4]
        cld
        rep movsb
        mov     ds,dx
        ret     10
MoveRecord ENDP


; Long Mul.
LongMul PROC FAR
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
LongMul ENDP


; Long Div.
LongDiv PROC FAR
        push    bp
        xor     bp,bp
        or      dx,dx
        jns     PosNum
        inc     bp
        neg     ax
        adc     dx,0
        neg     dx
; Pos Num.
PosNum: or      bx,bx
        je      Small
        jns     PosDiv
        inc     bp
        inc     bp
        neg     cx
        adc     bx,0
        neg     bx
        je      Short16
; Pos Div.
PosDiv: push    bp
        mov     si,cx
        mov     di,bx
        xor     bx,bx
        mov     cx,dx
        mov     dx,ax
        xor     ax,ax
        mov     bp,16
; Next.
Next:   shl     ax,1
        rcl     dx,1
        rcl     cx,1
        rcl     bx,1
        inc     ax
        sub     cx,si
        sbb     bx,di
        jnc     Fits
        dec     ax
        add     cx,si
        adc     bx,di
; Fits.
Fits:   dec     bp
        jne     Next
        pop     bp
        jmp     SHORT Signs
; Div Zero.
DivZero:
        pop     bp
        mov     ax,200
        jmp     NEAR PTR HaltError
; Small.
Small:  jcxz    DivZero
; Short.
Short16:
        xchg    ax,bx
        xchg    ax,dx
        div     cx
        xchg    ax,bx
        div     cx
        mov     cx,dx
        mov     dx,bx
        xor     bx,bx
; Signs.
Signs:  shr     bp,1
        jnc     PosRem
        neg     cx
        adc     bx,0
        neg     bx
        inc     bp
; Pos Rem.
PosRem: dec     bp
        jne     Done
        neg     ax
        adc     dx,0
        neg     dx
; Done.
Done:   pop     bp
        ret
LongDiv ENDP


; Long Shr.
LongShr PROC FAR
        and     cx,1Fh
        jz      ShrEnd
; Shr Nxt.
ShrNxt: shr     dx,1
        rcr     ax,1
        loop    ShrNxt
; Shr End.
ShrEnd: ret
LongShr ENDP


; Long Shl.
LongShl PROC FAR
        and     cx,1Fh
        jz      ShlEnd
; Shl Nxt.
ShlNxt: shl     ax,1
        rcl     dx,1
        loop    ShlNxt
; Shl End.
ShlEnd: ret
LongShl ENDP

CODE    ENDS
        END
