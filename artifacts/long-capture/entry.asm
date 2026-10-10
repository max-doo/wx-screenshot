FUNCTION 0x1d63200 0x1d6337a size 378
0x1d63200 push rbp 
0x1d63201 push rsi 
0x1d63202 sub rsp, 0x118 
0x1d63209 lea rbp, [rsp + 0x80] 
0x1d63211 movaps xmmword ptr [rbp + 0x80], xmm8 
0x1d63219 movaps xmmword ptr [rbp + 0x70], xmm7 
0x1d6321d movaps xmmword ptr [rbp + 0x60], xmm6 
0x1d63221 mov qword ptr [rbp + 0x58], 0xfffffffffffffffe 
0x1d63229 mov rsi, rcx 
0x1d6322c mov edx, 0x1c0 
0x1d63231 add rdx, qword ptr [rcx + 0xa0] 
0x1d63238 lea rcx, [rbp - 0x30] 
0x1d6323c call 0x181d77380 
0x1d63241 movq xmm6, qword ptr [rbp - 0x2c] 
0x1d63246 movq xmm7, qword ptr [rbp - 0x24] 
0x1d6324b mov rax, qword ptr [rbp + 0x28] 
0x1d6324f cmp rax, 0x10 
0x1d63253 jb 0x181d6328a 
0x1d63255 mov rcx, qword ptr [rbp + 0x10] 
0x1d63259 lea rdx, [rax + 1] 
0x1d6325d cmp rdx, 0x1000 
0x1d63264 jb 0x181d63285 
0x1d63266 mov r8, qword ptr [rcx - 8] 
0x1d6326a add rcx, -8 
0x1d6326e sub rcx, r8 
0x1d63271 cmp rcx, 0x20 
0x1d63275 jae 0x181d63374 
0x1d6327b add rax, 0x28 
0x1d6327f mov rdx, rax 
0x1d63282 mov rcx, r8 
0x1d63285 call 0x187546460 
0x1d6328a mov rax, qword ptr [rbp + 8] 
0x1d6328e cmp rax, 0x10 
0x1d63292 jb 0x181d632c9 
0x1d63294 mov rcx, qword ptr [rbp - 0x10] 
0x1d63298 lea rdx, [rax + 1] 
0x1d6329c cmp rdx, 0x1000 
0x1d632a3 jb 0x181d632c4 
0x1d632a5 mov r8, qword ptr [rcx - 8] 
0x1d632a9 add rcx, -8 
0x1d632ad sub rcx, r8 
0x1d632b0 cmp rcx, 0x20 
0x1d632b4 jae 0x181d63374 
0x1d632ba add rax, 0x28 
0x1d632be mov rdx, rax 
0x1d632c1 mov rcx, r8 
0x1d632c4 call 0x187546460 
0x1d632c9 lea rdx, [rsi + 0xe8] 
0x1d632d0 movdqa xmm0, xmmword ptr [rip + 0x71ad8d8] ; 0x8f10bb0 
0x1d632d8 movdqa xmmword ptr [rbp - 0x20], xmm0 
0x1d632dd movdqa xmmword ptr [rbp - 0x30], xmm0 
0x1d632e2 lea rcx, [rbp - 0x30] 
0x1d632e6 call 0x180530090 
0x1d632eb mov rax, qword ptr [rsi + 0x28] 
0x1d632ef mov rcx, qword ptr [rsi + 0xd0] 
0x1d632f6 movups xmm8, xmmword ptr [rax + 0x14] 
0x1d632fb mov rax, qword ptr [rcx] 
0x1d632fe xor edx, edx 
0x1d63300 call qword ptr [rax + 0x58] 
0x1d63303 nop  
0x1d63304 mov dword ptr [rsi + 0x1a4], 0xa 
0x1d6330e mov rcx, rsi 
0x1d63311 call 0x181d6bb10 
0x1d63316 nop  
0x1d63317 paddd xmm7, xmm6 
0x1d6331b pcmpeqd xmm0, xmm0 
0x1d6331f paddd xmm0, xmm7 
0x1d63323 punpcklqdq xmm6, xmm0 
0x1d63327 movdqu xmmword ptr [rbp - 0x40], xmm6 
0x1d6332c movaps xmmword ptr [rbp + 0x40], xmm8 
0x1d63331 lea rcx, [rbp - 0x60] 
0x1d63335 lea rdx, [rbp - 0x30] 
0x1d63339 call 0x180530090 
0x1d6333e nop  
0x1d6333f lea rcx, [rbp - 0x60] 
0x1d63343 lea rdx, [rbp + 0x40] 
0x1d63347 lea r8, [rbp - 0x40] 
0x1d6334b call 0x181d42e00 
0x1d63350 nop  
0x1d63351 lea rcx, [rbp - 0x30] 
0x1d63355 call 0x180530300 
0x1d6335a movaps xmm6, xmmword ptr [rbp + 0x60] 
0x1d6335e movaps xmm7, xmmword ptr [rbp + 0x70] 
0x1d63362 movaps xmm8, xmmword ptr [rbp + 0x80] 
0x1d6336a add rsp, 0x118 
0x1d63371 pop rsi 
0x1d63372 pop rbp 
0x1d63373 ret  
0x1d63374 call 0x1876d88cc 
0x1d63379 int3  
FUNCTION 0x1d42e00 0x1d43129 size 809
0x1d42e00 push rbp 
0x1d42e01 push r14 
0x1d42e03 push rsi 
0x1d42e04 push rdi 
0x1d42e05 push rbx 
0x1d42e06 sub rsp, 0x190 
0x1d42e0d lea rbp, [rsp + 0x80] 
0x1d42e15 movaps xmmword ptr [rbp + 0x100], xmm6 
0x1d42e1c mov qword ptr [rbp + 0xf8], 0xfffffffffffffffe 
0x1d42e27 mov rsi, r8 
0x1d42e2a mov rdi, rdx 
0x1d42e2d mov qword ptr [rbp + 0xf0], rcx 
0x1d42e34 call 0x180045d10 
0x1d42e39 nop  
0x1d42e3a mov r8, qword ptr [rax] 
0x1d42e3d lea rdx, [rbp + 0x90] 
0x1d42e44 mov rcx, rax 
0x1d42e47 call qword ptr [r8 + 0x60] 
0x1d42e4b nop  
0x1d42e4c mov rcx, qword ptr [rbp + 0x90] 
0x1d42e53 mov rax, qword ptr [rcx] 
0x1d42e56 lea rdx, [rbp + 0xa0] 
0x1d42e5d call qword ptr [rax + 0x30] 
0x1d42e60 nop  
0x1d42e61 mov rcx, qword ptr [rbp + 0xa0] 
0x1d42e68 lea rax, [rip + 0x7223679] ; 0x8f664e8 
0x1d42e6f mov qword ptr [rbp + 0x88], rax 
0x1d42e76 movaps xmm6, xmmword ptr [rip + 0x71cdd33] ; 0x8f10bb0 
0x1d42e7d movaps xmmword ptr [rbp - 0x10], xmm6 
0x1d42e81 lea rdx, [rbp - 0x10] 
0x1d42e85 lea r8, [rbp + 0x88] 
0x1d42e8c call 0x1801a6000 
0x1d42e91 nop  
0x1d42e92 mov rax, qword ptr [rbp - 0x10] 
0x1d42e96 mov rcx, qword ptr [rbp - 8] 
0x1d42e9a test rcx, rcx 
0x1d42e9d je 0x181d42ed3 
0x1d42e9f lock inc dword ptr [rcx + 8] 
0x1d42ea3 mov rbx, qword ptr [rbp - 8] 
0x1d42ea7 mov qword ptr [rbp + 0x40], rax 
0x1d42eab mov qword ptr [rbp + 0x48], rbx 
0x1d42eaf test rbx, rbx 
0x1d42eb2 je 0x181d42edf 
0x1d42eb4 lock dec dword ptr [rbx + 8] 
0x1d42eb8 jne 0x181d42edf 
0x1d42eba mov rax, qword ptr [rbx] 
0x1d42ebd mov rcx, rbx 
0x1d42ec0 call qword ptr [rax] 
0x1d42ec2 lock dec dword ptr [rbx + 0xc] 
0x1d42ec6 jne 0x181d42edf 
0x1d42ec8 mov rax, qword ptr [rbx] 
0x1d42ecb mov rcx, rbx 
0x1d42ece call qword ptr [rax + 8] 
0x1d42ed1 jmp 0x181d42edf 
0x1d42ed3 mov qword ptr [rbp + 0x40], rax 
0x1d42ed7 mov qword ptr [rbp + 0x48], 0 
0x1d42edf mov rcx, qword ptr [rbp + 0x40] 
0x1d42ee3 call 0x180a11b50 
0x1d42ee8 nop  
0x1d42ee9 mov ebx, eax 
0x1d42eeb mov r14, qword ptr [rbp + 0x48] 
0x1d42eef test r14, r14 
0x1d42ef2 je 0x181d42f13 
0x1d42ef4 lock dec dword ptr [r14 + 8] 
0x1d42ef9 jne 0x181d42f13 
0x1d42efb mov rax, qword ptr [r14] 
0x1d42efe mov rcx, r14 
0x1d42f01 call qword ptr [rax] 
0x1d42f03 lock dec dword ptr [r14 + 0xc] 
0x1d42f08 jne 0x181d42f13 
0x1d42f0a mov rax, qword ptr [r14] 
0x1d42f0d mov rcx, r14 
0x1d42f10 call qword ptr [rax + 8] 
0x1d42f13 mov r14, qword ptr [rbp + 0xa8] 
0x1d42f1a test r14, r14 
0x1d42f1d je 0x181d42f3e 
0x1d42f1f lock dec dword ptr [r14 + 8] 
0x1d42f24 jne 0x181d42f3e 
0x1d42f26 mov rax, qword ptr [r14] 
0x1d42f29 mov rcx, r14 
0x1d42f2c call qword ptr [rax] 
0x1d42f2e lock dec dword ptr [r14 + 0xc] 
0x1d42f33 jne 0x181d42f3e 
0x1d42f35 mov rax, qword ptr [r14] 
0x1d42f38 mov rcx, r14 
0x1d42f3b call qword ptr [rax + 8] 
0x1d42f3e mov r14, qword ptr [rbp + 0x98] 
0x1d42f45 test r14, r14 
0x1d42f48 je 0x181d42f6a 
0x1d42f4a lock dec dword ptr [r14 + 8] 
0x1d42f4f jne 0x181d42f6a 
0x1d42f51 mov rax, qword ptr [r14] 
0x1d42f54 mov rcx, r14 
0x1d42f57 call qword ptr [rax] 
0x1d42f59 lock dec dword ptr [r14 + 0xc] 
0x1d42f5e jne 0x181d42f6a 
0x1d42f60 mov rax, qword ptr [r14] 
0x1d42f63 mov rcx, r14 
0x1d42f66 call qword ptr [rax + 8] 
0x1d42f69 nop  
0x1d42f6a call 0x180f956c0 
0x1d42f6f nop  
0x1d42f70 mov r14b, al 
0x1d42f73 movabs rax, 0xaaaaaaaaaaaaaaaa 
0x1d42f7d mov qword ptr [rbp + 0xe0], rax 
0x1d42f84 movaps xmmword ptr [rbp + 0xd0], xmm6 
0x1d42f8b movaps xmmword ptr [rbp + 0xc0], xmm6 
0x1d42f92 movaps xmmword ptr [rbp + 0xb0], xmm6 
0x1d42f99 movaps xmmword ptr [rbp + 0xa0], xmm6 
0x1d42fa0 lea rcx, [rbp + 0xa0] 
0x1d42fa7 mov rdx, qword ptr [rbp + 0xf0] 
0x1d42fae call 0x180530090 
0x1d42fb3 nop  
0x1d42fb4 xor r14b, 1 
0x1d42fb8 movups xmm0, xmmword ptr [rdi] 
0x1d42fbb movaps xmmword ptr [rbp + 0xc0], xmm0 
0x1d42fc2 movups xmm0, xmmword ptr [rsi] 
0x1d42fc5 movaps xmmword ptr [rbp + 0xd0], xmm0 
0x1d42fcc and r14b, bl 
0x1d42fcf mov byte ptr [rbp + 0xe0], r14b 
0x1d42fd6 mov byte ptr [rbp + 0xe1], bl 
0x1d42fdc je 0x181d430ef 
0x1d42fe2 call 0x18408f470 
0x1d42fe7 nop  
0x1d42fe8 lea rcx, [rbp - 0x58] 
0x1d42fec lea rdx, [rbp + 0xa0] 
0x1d42ff3 call 0x180530090 
0x1d42ff8 nop  
0x1d42ff9 lea rax, [rbp + 0xc0] 
0x1d43000 movzx ecx, word ptr [rax + 0x20] 
0x1d43004 mov word ptr [rbp - 0x18], cx 
0x1d43008 movups xmm0, xmmword ptr [rax] 
0x1d4300b movups xmm1, xmmword ptr [rax + 0x10] 
0x1d4300f movups xmmword ptr [rbp - 0x28], xmm1 
0x1d43013 movups xmmword ptr [rbp - 0x38], xmm0 
0x1d43017 lea rcx, [rbp + 0x40] 
0x1d4301b lea rdx, [rbp - 0x58] 
0x1d4301f call 0x180530090 
0x1d43024 nop  
0x1d43025 lea rax, [rbp - 0x38] 
0x1d43029 movzx ecx, word ptr [rax + 0x20] 
0x1d4302d mov word ptr [rbp + 0x80], cx 
0x1d43034 movups xmm0, xmmword ptr [rax] 
0x1d43037 movups xmm1, xmmword ptr [rax + 0x10] 
0x1d4303b movups xmmword ptr [rbp + 0x70], xmm1 
0x1d4303f movups xmmword ptr [rbp + 0x60], xmm0 
0x1d43043 mov ecx, 0x58 
0x1d43048 call 0x18754641c 
0x1d4304d mov qword ptr [rbp + 0xe8], rax 
0x1d43054 lea rcx, [rbp - 0x10] 
0x1d43058 lea rdx, [rbp + 0x40] 
0x1d4305c call 0x180530090 
0x1d43061 nop  
0x1d43062 lea rax, [rbp + 0x60] 
0x1d43066 movzx ecx, word ptr [rax + 0x20] 
0x1d4306a mov word ptr [rbp + 0x30], cx 
0x1d4306e movups xmm0, xmmword ptr [rax] 
0x1d43071 movups xmm1, xmmword ptr [rax + 0x10] 
0x1d43075 movups xmmword ptr [rbp + 0x20], xmm1 
0x1d43079 movups xmmword ptr [rbp + 0x10], xmm0 
0x1d4307d mov rsi, qword ptr [rbp + 0xe8] 
0x1d43084 mov dword ptr [rsi], 1 
0x1d4308a lea rax, [rip + 0x4b1f] ; 0x1d47bb0 
0x1d43091 mov qword ptr [rsi + 8], rax 
0x1d43095 mov rcx, rsi 
0x1d43098 add rcx, 0x10 
0x1d4309c lea rdx, [rbp - 0x10] 
0x1d430a0 call 0x180530090 
0x1d430a5 nop  
0x1d430a6 lea rax, [rbp + 0x10] 
0x1d430aa movzx ecx, word ptr [rax + 0x20] 
0x1d430ae mov word ptr [rsi + 0x50], cx 
0x1d430b2 movups xmm0, xmmword ptr [rax] 
0x1d430b5 movups xmm1, xmmword ptr [rax + 0x10] 
0x1d430b9 movups xmmword ptr [rsi + 0x40], xmm1 
0x1d430bd movups xmmword ptr [rsi + 0x30], xmm0 
0x1d430c1 lea rcx, [rbp - 0x10] 
0x1d430c5 call 0x180530300 
0x1d430ca nop  
0x1d430cb xor ecx, ecx 
0x1d430cd xor edx, edx 
0x1d430cf xor r8d, r8d 
0x1d430d2 mov r9, rsi 
0x1d430d5 call 0x1805b2290 
0x1d430da nop  
0x1d430db lea rcx, [rbp + 0x40] 
0x1d430df call 0x180530300 
0x1d430e4 lea rcx, [rbp - 0x58] 
0x1d430e8 call 0x180530300 
0x1d430ed jmp 0x181d430fc 
0x1d430ef lea rcx, [rbp + 0xa0] 
0x1d430f6 call 0x181d43370 
0x1d430fb nop  
0x1d430fc lea rcx, [rbp + 0xa0] 
0x1d43103 call 0x180530300 
0x1d43108 mov rcx, qword ptr [rbp + 0xf0] 
0x1d4310f call 0x180530300 
0x1d43114 movaps xmm6, xmmword ptr [rbp + 0x100] 
0x1d4311b add rsp, 0x190 
0x1d43122 pop rbx 
0x1d43123 pop rdi 
0x1d43124 pop rsi 
0x1d43125 pop r14 
0x1d43127 pop rbp 
0x1d43128 ret  
