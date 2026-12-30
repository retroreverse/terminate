; Identify the processor and coprocessor.
LOCALS
DATA       SEGMENT WORD PUBLIC
DATA       ENDS
CODE       SEGMENT BYTE PUBLIC
           ASSUME  CS:CODE,DS:DATA
           PUBLIC  RunCpuProbe5


; Run Cpu Probe.
RunCpuProbe5:
           pushf
           push    cx
           push    dx
           push    di
           push    si
           push    es
           push    bp
           xor     ax,ax
           push    ax
           popf
           pushf
           pop     ax
           and     ax,0F000h
           cmp     ax,0F000h
           je      Branch
           mov     dl,6
           mov     ax,7000h
           push    ax
           popf
           pushf
           pop     ax
           and     ax,7000h
           je      Branch2
           inc     dl
           .386
           mov     edx,esp
           and     esp,0FFFFFFFCh
           pushfd
           pop     eax
           mov     ecx,eax
           xor     eax,40000h
           push    eax
           popfd
           pushfd
           pop     eax
           xor     eax,ecx
           shr     eax,18
           push    ecx
           popfd
           mov     esp,edx
           and     eax,1
           mov     dl,8
           cmp     eax,1
           .8086
           je      Branch2
           nop
           nop
           dec     dl
           jmp     Branch2
Branch:
           mov     dl,4
           mov     al,0FFh
           mov     cl,21h
           shr     al,cl
           jne     Branch3
           mov     dl,2
           sti
           mov     si,0
           mov     cx,0FFFFh
           rep lods byte ptr es:[si]
           or      cx,cx
           je      Branch3
           mov     dl,0
Branch3:
           push    cs
           pop     es
           std
           mov     al,0FBh
           mov     cx,3
           call    Branch4
Branch5:
           cli
           rep stosb
           cld
           nop
           nop
           nop
           inc     dx
           nop
           sti
Branch2:
           pop     bp
           mov     al,dl
           pop     es
           pop     si
           pop     di
           pop     dx
           pop     cx
           popf
           retf
Branch4:
           pop     di
           add     di,9
           jmp     short Branch5
CODE       ENDS
           END
