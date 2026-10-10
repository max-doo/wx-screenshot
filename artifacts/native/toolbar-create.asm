FUNCTION 0x1d0adf0 0x1d0dc6e size 11902
0x1d0adf0 push rbp 
0x1d0adf1 push r15 
0x1d0adf3 push r14 
0x1d0adf5 push r13 
0x1d0adf7 push r12 
0x1d0adf9 push rsi 
0x1d0adfa push rdi 
0x1d0adfb push rbx 
0x1d0adfc sub rsp, 0x478 
0x1d0ae03 lea rbp, [rsp + 0x80] 
0x1d0ae0b mov qword ptr [rbp + 0x3f0], 0xfffffffffffffffe 
0x1d0ae16 mov rax, qword ptr [rcx + 8] 
0x1d0ae1a mov rbx, qword ptr [rax + 0x10] 
0x1d0ae1e mov rax, qword ptr [rip + 0x7273c0b] ; 0x8f7ea30 
0x1d0ae25 mov r12d, dword ptr [rax + 0x2c] 
0x1d0ae29 mov r15d, dword ptr [rax + 0x44] 
0x1d0ae2d mov qword ptr [rbp + 0x3c8], rcx 
0x1d0ae34 mov edi, dword ptr [rcx + 0x250] 
0x1d0ae3a xor r14d, r14d 
0x1d0ae3d cmp edi, 1 
0x1d0ae40 setne r14b 
0x1d0ae44 shl r14d, 3 
0x1d0ae48 mov rax, qword ptr [rip + 0x76826b9] ; 0x938d508 
0x1d0ae4f mov r13, qword ptr [rax] 
0x1d0ae52 lea rsi, [rax + 0xc] 
0x1d0ae56 mov ecx, dword ptr [rax + 0x1c] 
0x1d0ae59 mov dword ptr [rbp + 0x390], ecx 
0x1d0ae5f movups xmm0, xmmword ptr [rax + 0xc] 
0x1d0ae63 movaps xmmword ptr [rbp + 0x380], xmm0 
0x1d0ae6a mov ecx, 0x310 
0x1d0ae6f call 0x1871659ec 
0x1d0ae74 cmp edi, 2 
0x1d0ae77 mov qword ptr [rbp + 0x378], rbx 
0x1d0ae7e mov dword ptr [rbp + 0x3b8], r15d 
0x1d0ae85 mov dword ptr [rbp + 0x3d4], r12d 
0x1d0ae8c mov dword ptr [rbp + 0x3c4], r14d 
0x1d0ae93 mov qword ptr [rbp + 0x3a0], r13 
0x1d0ae9a mov qword ptr [rbp + 0x3d8], rax 
0x1d0aea1 jne 0x181d0af66 
0x1d0aea7 mov qword ptr [rbp - 0x20], r13 
0x1d0aeab mov dword ptr [rbp - 0x18], 4 
0x1d0aeb2 movups xmm0, xmmword ptr [rsi] 
0x1d0aeb5 movups xmmword ptr [rbp - 0x14], xmm0 
0x1d0aeb9 mov ecx, dword ptr [rsi + 0x10] 
0x1d0aebc mov dword ptr [rbp - 4], ecx 
0x1d0aebf movabs rcx, 0x2400000108 
0x1d0aec9 mov qword ptr [rbp], rcx 
0x1d0aecd mov dword ptr [rbp + 8], 0 
0x1d0aed4 mov dword ptr [rbp + 0xc], r12d 
0x1d0aed8 xorps xmm0, xmm0 
0x1d0aedb movups xmmword ptr [rbp + 0x10], xmm0 
0x1d0aedf mov dword ptr [rbp + 0x20], 8 
0x1d0aee6 mov dword ptr [rbp + 0x24], r15d 
0x1d0aeea mov byte ptr [rsp + 0x30], 0 
0x1d0aeef mov byte ptr [rsp + 0x28], 0 
0x1d0aef4 mov dword ptr [rsp + 0x20], 2 
0x1d0aefc lea rdx, [rbp - 0x20] 
0x1d0af00 mov rcx, rax 
0x1d0af03 mov r8d, 5 
0x1d0af09 mov r9, rbx 
0x1d0af0c call 0x184165710 
0x1d0af11 nop  
0x1d0af12 mov r14, r13 
0x1d0af15 mov r13, qword ptr [rbp + 0x3c8] 
0x1d0af1c mov rbx, qword ptr [r13 + 0x238] 
0x1d0af23 mov r15, qword ptr [rbx + 8] 
0x1d0af27 cmp byte ptr [r15 + 0x19], 0 
0x1d0af2c je 0x181d0b030 
0x1d0af32 movabs rsi, 0x555555555555555 
0x1d0af3c movabs r12, 0xaaaaaaaa00000000 
0x1d0af46 mov rax, rbx 
0x1d0af49 lea rdi, [r13 + 0x238] 
0x1d0af50 cmp byte ptr [rax + 0x19], 0 
0x1d0af54 mov rcx, qword ptr [rbp + 0x3d8] 
0x1d0af5b jne 0x181d0b096 
0x1d0af61 jmp 0x181d0b090 
0x1d0af66 mov qword ptr [rbp + 0x70], r13 
0x1d0af6a mov dword ptr [rbp + 0x78], 4 
0x1d0af71 movups xmm0, xmmword ptr [rsi] 
0x1d0af74 movups xmmword ptr [rbp + 0x7c], xmm0 
0x1d0af78 mov ecx, dword ptr [rsi + 0x10] 
0x1d0af7b mov dword ptr [rbp + 0x8c], ecx 
0x1d0af81 movabs rcx, 0x240000013a 
0x1d0af8b mov qword ptr [rbp + 0x90], rcx 
0x1d0af92 mov dword ptr [rbp + 0x98], 0 
0x1d0af9c mov dword ptr [rbp + 0x9c], r12d 
0x1d0afa3 xorps xmm0, xmm0 
0x1d0afa6 movups xmmword ptr [rbp + 0xa0], xmm0 
0x1d0afad mov dword ptr [rbp + 0xb0], r14d 
0x1d0afb4 mov dword ptr [rbp + 0xb4], r15d 
0x1d0afbb mov dword ptr [rsp + 0x20], edi 
0x1d0afbf mov byte ptr [rsp + 0x30], 0 
0x1d0afc4 mov byte ptr [rsp + 0x28], 0 
0x1d0afc9 lea rdx, [rbp + 0x70] 
0x1d0afcd mov rcx, rax 
0x1d0afd0 mov r8d, 0x14 
0x1d0afd6 mov r9, rbx 
0x1d0afd9 call 0x184165710 
0x1d0afde nop  
0x1d0afdf mov r13, qword ptr [rbp + 0x3c8] 
0x1d0afe6 mov rbx, qword ptr [r13 + 0x238] 
0x1d0afed mov r15, qword ptr [rbx + 8] 
0x1d0aff1 cmp byte ptr [r15 + 0x19], 0 
0x1d0aff6 je 0x181d0b1d9 
0x1d0affc movabs rsi, 0x555555555555555 
0x1d0b006 movabs r12, 0xaaaaaaaa00000000 
0x1d0b010 mov rax, rbx 
0x1d0b013 lea rdi, [r13 + 0x238] 
0x1d0b01a cmp byte ptr [rax + 0x19], 0 
0x1d0b01e mov rcx, qword ptr [rbp + 0x3d8] 
0x1d0b025 jne 0x181d0b246 
0x1d0b02b jmp 0x181d0b240 
0x1d0b030 movabs rsi, 0x555555555555555 
0x1d0b03a mov rax, rbx 
0x1d0b03d nop dword ptr [rax] 
0x1d0b040 mov rcx, r15 
0x1d0b043 mov edx, dword ptr [r15 + 0x20] 
0x1d0b047 xor r8d, r8d 
0x1d0b04a test edx, edx 
0x1d0b04c setle r8b 
0x1d0b050 cmovg rax, r15 
0x1d0b054 shl r8d, 4 
0x1d0b058 mov r15, qword ptr [r15 + r8] 
0x1d0b05c cmp byte ptr [r15 + 0x19], 0 
0x1d0b061 je 0x181d0b040 
0x1d0b063 xor r8d, r8d 
0x1d0b066 test edx, edx 
0x1d0b068 setg r8b 
0x1d0b06c movabs r12, 0xaaaaaaaa00000000 
0x1d0b076 or r12, r8 
0x1d0b079 mov r15, rcx 
0x1d0b07c lea rdi, [r13 + 0x238] 
0x1d0b083 cmp byte ptr [rax + 0x19], 0 
0x1d0b087 mov rcx, qword ptr [rbp + 0x3d8] 
0x1d0b08e jne 0x181d0b096 
0x1d0b090 cmp dword ptr [rax + 0x20], 2 
0x1d0b094 jl 0x181d0b0f4 
0x1d0b096 cmp qword ptr [r13 + 0x240], rsi 
0x1d0b09d je 0x181d0dc68 
0x1d0b0a3 mov ecx, 0x30 
0x1d0b0a8 call 0x1871659ec 
0x1d0b0ad mov dword ptr [rax + 0x20], 1 
0x1d0b0b4 mov qword ptr [rax + 0x28], 0 
0x1d0b0bc mov qword ptr [rax], rbx 
0x1d0b0bf mov qword ptr [rax + 8], rbx 
0x1d0b0c3 mov qword ptr [rax + 0x10], rbx 
0x1d0b0c7 mov word ptr [rax + 0x18], 0 
0x1d0b0cd mov qword ptr [rbp + 0x3e0], r15 
0x1d0b0d4 mov qword ptr [rbp + 0x3e8], r12 
0x1d0b0db lea rdx, [rbp + 0x3e0] 
0x1d0b0e2 mov rcx, rdi 
0x1d0b0e5 mov r8, rax 
0x1d0b0e8 call 0x18000d5f0 
0x1d0b0ed mov rcx, qword ptr [rbp + 0x3d8] 
0x1d0b0f4 mov qword ptr [rax + 0x28], rcx 
0x1d0b0f8 mov ecx, 0x310 
0x1d0b0fd call 0x1871659ec 
0x1d0b102 mov edx, dword ptr [r13 + 0x250] 
0x1d0b109 mov qword ptr [rbp + 0x28], r14 
0x1d0b10d mov dword ptr [rbp + 0x30], 4 
0x1d0b114 mov ecx, dword ptr [rbp + 0x390] 
0x1d0b11a mov dword ptr [rbp + 0x44], ecx 
0x1d0b11d movaps xmm0, xmmword ptr [rbp + 0x380] 
0x1d0b124 movups xmmword ptr [rbp + 0x34], xmm0 
0x1d0b128 movabs rcx, 0x2400000108 
0x1d0b132 mov qword ptr [rbp + 0x48], rcx 
0x1d0b136 mov dword ptr [rbp + 0x50], 0 
0x1d0b13d mov ecx, dword ptr [rbp + 0x3d4] 
0x1d0b143 mov dword ptr [rbp + 0x54], ecx 
0x1d0b146 xorps xmm0, xmm0 
0x1d0b149 movups xmmword ptr [rbp + 0x58], xmm0 
0x1d0b14d mov dword ptr [rbp + 0x68], 8 
0x1d0b154 mov ecx, dword ptr [rbp + 0x3b8] 
0x1d0b15a mov dword ptr [rbp + 0x6c], ecx 
0x1d0b15d mov dword ptr [rsp + 0x20], edx 
0x1d0b161 mov byte ptr [rsp + 0x30], 0 
0x1d0b166 mov byte ptr [rsp + 0x28], 0 
0x1d0b16b lea rdx, [rbp + 0x28] 
0x1d0b16f mov qword ptr [rbp + 0x3d8], rax 
0x1d0b176 mov rcx, rax 
0x1d0b179 mov r8d, 5 
0x1d0b17f mov r12, qword ptr [rbp + 0x378] 
0x1d0b186 mov r9, r12 
0x1d0b189 call 0x184165710 
0x1d0b18e nop  
0x1d0b18f mov rbx, qword ptr [rdi] 
0x1d0b192 mov r14, qword ptr [rbx + 8] 
0x1d0b196 cmp byte ptr [r14 + 0x19], 0 
0x1d0b19b jne 0x181d0b372 
0x1d0b1a1 mov rax, rbx 
0x1d0b1a4 nop word ptr cs:[rax + rax] 
0x1d0b1b0 mov rcx, r14 
0x1d0b1b3 mov edx, dword ptr [r14 + 0x20] 
0x1d0b1b7 xor r8d, r8d 
0x1d0b1ba cmp edx, 2 
0x1d0b1bd setl r8b 
0x1d0b1c1 cmovge rax, r14 
0x1d0b1c5 shl r8d, 4 
0x1d0b1c9 mov r14, qword ptr [r14 + r8] 
0x1d0b1cd cmp byte ptr [r14 + 0x19], 0 
0x1d0b1d2 je 0x181d0b1b0 
0x1d0b1d4 jmp 0x181d0b3b4 
0x1d0b1d9 movabs rsi, 0x555555555555555 
0x1d0b1e3 mov rax, rbx 
0x1d0b1e6 nop word ptr cs:[rax + rax] 
0x1d0b1f0 mov rcx, r15 
0x1d0b1f3 mov edx, dword ptr [r15 + 0x20] 
0x1d0b1f7 xor r8d, r8d 
0x1d0b1fa test edx, edx 
0x1d0b1fc setle r8b 
0x1d0b200 cmovg rax, r15 
0x1d0b204 shl r8d, 4 
0x1d0b208 mov r15, qword ptr [r15 + r8] 
0x1d0b20c cmp byte ptr [r15 + 0x19], 0 
0x1d0b211 je 0x181d0b1f0 
0x1d0b213 xor r8d, r8d 
0x1d0b216 test edx, edx 
0x1d0b218 setg r8b 
0x1d0b21c movabs r12, 0xaaaaaaaa00000000 
0x1d0b226 or r12, r8 
0x1d0b229 mov r15, rcx 
0x1d0b22c lea rdi, [r13 + 0x238] 
0x1d0b233 cmp byte ptr [rax + 0x19], 0 
0x1d0b237 mov rcx, qword ptr [rbp + 0x3d8] 
0x1d0b23e jne 0x181d0b246 
0x1d0b240 cmp dword ptr [rax + 0x20], 2 
0x1d0b244 jl 0x181d0b2a4 
0x1d0b246 cmp qword ptr [r13 + 0x240], rsi 
0x1d0b24d je 0x181d0dc68 
0x1d0b253 mov ecx, 0x30 
0x1d0b258 call 0x1871659ec 
0x1d0b25d mov dword ptr [rax + 0x20], 1 
0x1d0b264 mov qword ptr [rax + 0x28], 0 
0x1d0b26c mov qword ptr [rax], rbx 
0x1d0b26f mov qword ptr [rax + 8], rbx 
0x1d0b273 mov qword ptr [rax + 0x10], rbx 
0x1d0b277 mov word ptr [rax + 0x18], 0 
0x1d0b27d mov qword ptr [rbp + 0x3e0], r15 
0x1d0b284 mov qword ptr [rbp + 0x3e8], r12 
0x1d0b28b lea rdx, [rbp + 0x3e0] 
0x1d0b292 mov rcx, rdi 
0x1d0b295 mov r8, rax 
0x1d0b298 call 0x18000d5f0 
0x1d0b29d mov rcx, qword ptr [rbp + 0x3d8] 
0x1d0b2a4 mov qword ptr [rax + 0x28], rcx 
0x1d0b2a8 mov ecx, 0x310 
0x1d0b2ad call 0x1871659ec 
0x1d0b2b2 mov edx, dword ptr [r13 + 0x250] 
0x1d0b2b9 mov rcx, qword ptr [rbp + 0x3a0] 
0x1d0b2c0 mov qword ptr [rbp + 0xb8], rcx 
0x1d0b2c7 mov dword ptr [rbp + 0xc0], 4 
0x1d0b2d1 mov ecx, dword ptr [rbp + 0x390] 
0x1d0b2d7 mov dword ptr [rbp + 0xd4], ecx 
0x1d0b2dd movaps xmm0, xmmword ptr [rbp + 0x380] 
0x1d0b2e4 movups xmmword ptr [rbp + 0xc4], xmm0 
0x1d0b2eb movabs rcx, 0x240000013a 
0x1d0b2f5 mov qword ptr [rbp + 0xd8], rcx 
0x1d0b2fc mov dword ptr [rbp + 0xe0], 0 
0x1d0b306 mov ecx, dword ptr [rbp + 0x3d4] 
0x1d0b30c mov dword ptr [rbp + 0xe4], ecx 
0x1d0b312 xorps xmm0, xmm0 
0x1d0b315 movups xmmword ptr [rbp + 0xe8], xmm0 
0x1d0b31c mov dword ptr [rbp + 0xf8], r14d 
0x1d0b323 mov ecx, dword ptr [rbp + 0x3b8] 
0x1d0b329 mov dword ptr [rbp + 0xfc], ecx 
0x1d0b32f mov dword ptr [rsp + 0x20], edx 
0x1d0b333 mov byte ptr [rsp + 0x30], 0 
0x1d0b338 mov byte ptr [rsp + 0x28], 0 
0x1d0b33d lea rdx, [rbp + 0xb8] 
0x1d0b344 mov qword ptr [rbp + 0x3d8], rax 
0x1d0b34b mov rcx, rax 
0x1d0b34e mov r8d, 0x14 
0x1d0b354 mov r12, qword ptr [rbp + 0x378] 
0x1d0b35b mov r9, r12 
0x1d0b35e call 0x184165710 
0x1d0b363 nop  
0x1d0b364 mov rbx, qword ptr [rdi] 
0x1d0b367 mov r14, qword ptr [rbx + 8] 
0x1d0b36b cmp byte ptr [r14 + 0x19], 0 
0x1d0b370 je 0x181d0b387 
0x1d0b372 movabs r15, 0xaaaaaaaa00000000 
0x1d0b37c mov rax, rbx 
0x1d0b37f cmp byte ptr [rax + 0x19], 0 
0x1d0b383 jne 0x181d0b3da 
0x1d0b385 jmp 0x181d0b3d4 
0x1d0b387 mov rax, rbx 
0x1d0b38a nop word ptr [rax + rax] 
0x1d0b390 mov rcx, r14 
0x1d0b393 mov edx, dword ptr [r14 + 0x20] 
0x1d0b397 xor r8d, r8d 
0x1d0b39a cmp edx, 2 
0x1d0b39d setl r8b 
0x1d0b3a1 cmovge rax, r14 
0x1d0b3a5 shl r8d, 4 
0x1d0b3a9 mov r14, qword ptr [r14 + r8] 
0x1d0b3ad cmp byte ptr [r14 + 0x19], 0 
0x1d0b3b2 je 0x181d0b390 
0x1d0b3b4 xor r8d, r8d 
0x1d0b3b7 cmp edx, 2 
0x1d0b3ba setge r8b 
0x1d0b3be movabs r15, 0xaaaaaaaa00000000 
0x1d0b3c8 or r15, r8 
0x1d0b3cb mov r14, rcx 
0x1d0b3ce cmp byte ptr [rax + 0x19], 0 
0x1d0b3d2 jne 0x181d0b3da 
0x1d0b3d4 cmp dword ptr [rax + 0x20], 3 
0x1d0b3d8 jl 0x181d0b431 
0x1d0b3da cmp qword ptr [r13 + 0x240], rsi 
0x1d0b3e1 je 0x181d0dc68 
0x1d0b3e7 mov ecx, 0x30 
0x1d0b3ec call 0x1871659ec 
0x1d0b3f1 mov dword ptr [rax + 0x20], 2 
0x1d0b3f8 mov qword ptr [rax + 0x28], 0 
0x1d0b400 mov qword ptr [rax], rbx 
0x1d0b403 mov qword ptr [rax + 8], rbx 
0x1d0b407 mov qword ptr [rax + 0x10], rbx 
0x1d0b40b mov word ptr [rax + 0x18], 0 
0x1d0b411 mov qword ptr [rbp + 0x3e0], r14 
0x1d0b418 mov qword ptr [rbp + 0x3e8], r15 
0x1d0b41f lea rdx, [rbp + 0x3e0] 
0x1d0b426 mov rcx, rdi 
0x1d0b429 mov r8, rax 
0x1d0b42c call 0x18000d5f0 
0x1d0b431 mov rcx, qword ptr [rbp + 0x3d8] 
0x1d0b438 mov qword ptr [rax + 0x28], rcx 
0x1d0b43c mov ecx, 0x310 
0x1d0b441 call 0x1871659ec 
0x1d0b446 mov edx, dword ptr [r13 + 0x250] 
0x1d0b44d mov rcx, qword ptr [rbp + 0x3a0] 
0x1d0b454 mov qword ptr [rbp + 0x100], rcx 
0x1d0b45b mov dword ptr [rbp + 0x108], 4 
0x1d0b465 mov ecx, dword ptr [rbp + 0x390] 
0x1d0b46b mov dword ptr [rbp + 0x11c], ecx 
0x1d0b471 movaps xmm0, xmmword ptr [rbp + 0x380] 
0x1d0b478 movups xmmword ptr [rbp + 0x10c], xmm0 
0x1d0b47f movabs r14, 0x240000011a 
0x1d0b489 mov qword ptr [rbp + 0x120], r14 
0x1d0b490 mov dword ptr [rbp + 0x128], 0 
0x1d0b49a mov ecx, dword ptr [rbp + 0x3d4] 
0x1d0b4a0 mov dword ptr [rbp + 0x12c], ecx 
0x1d0b4a6 xorps xmm0, xmm0 
0x1d0b4a9 movups xmmword ptr [rbp + 0x130], xmm0 
0x1d0b4b0 mov ecx, dword ptr [rbp + 0x3c4] 
0x1d0b4b6 mov dword ptr [rbp + 0x140], ecx 
0x1d0b4bc mov ecx, dword ptr [rbp + 0x3b8] 
0x1d0b4c2 mov dword ptr [rbp + 0x144], ecx 
0x1d0b4c8 mov dword ptr [rsp + 0x20], edx 
0x1d0b4cc mov byte ptr [rsp + 0x30], 1 
0x1d0b4d1 mov byte ptr [rsp + 0x28], 0 
0x1d0b4d6 lea rdx, [rbp + 0x100] 
0x1d0b4dd mov qword ptr [rbp + 0x3c8], rax 
0x1d0b4e4 mov rcx, rax 
0x1d0b4e7 mov r8d, 5 
0x1d0b4ed mov r9, r12 
0x1d0b4f0 call 0x184165710 
0x1d0b4f5 nop  
0x1d0b4f6 mov rdi, qword ptr [r13 + 0x238] 
0x1d0b4fd mov rbx, qword ptr [rdi + 8] 
0x1d0b501 cmp byte ptr [rbx + 0x19], 0 
0x1d0b505 je 0x181d0b52a 
0x1d0b507 movabs r15, 0xaaaaaaaa00000000 
0x1d0b511 mov rax, rdi 
0x1d0b514 lea rcx, [r13 + 0x238] 
0x1d0b51b mov qword ptr [rbp + 0x3d8], rcx 
0x1d0b522 cmp byte ptr [rax + 0x19], 0 
0x1d0b526 jne 0x181d0b586 
0x1d0b528 jmp 0x181d0b580 
0x1d0b52a mov rax, rdi 
0x1d0b52d nop dword ptr [rax] 
0x1d0b530 mov rcx, rbx 
0x1d0b533 mov edx, dword ptr [rbx + 0x20] 
0x1d0b536 xor r8d, r8d 
0x1d0b539 cmp edx, 4 
0x1d0b53c setl r8b 
0x1d0b540 cmovge rax, rbx 
0x1d0b544 shl r8d, 4 
0x1d0b548 mov rbx, qword ptr [rbx + r8] 
0x1d0b54c cmp byte ptr [rbx + 0x19], 0 
0x1d0b550 je 0x181d0b530 
0x1d0b552 xor r8d, r8d 
0x1d0b555 cmp edx, 4 
0x1d0b558 setge r8b 
0x1d0b55c movabs r15, 0xaaaaaaaa00000000 
0x1d0b566 or r15, r8 
0x1d0b569 mov rbx, rcx 
0x1d0b56c lea rcx, [r13 + 0x238] 
0x1d0b573 mov qword ptr [rbp + 0x3d8], rcx 
0x1d0b57a cmp byte ptr [rax + 0x19], 0 
0x1d0b57e jne 0x181d0b586 
0x1d0b580 cmp dword ptr [rax + 0x20], 5 
0x1d0b584 jl 0x181d0b5e1 
0x1d0b586 cmp qword ptr [r13 + 0x240], rsi 
0x1d0b58d je 0x181d0dc68 
0x1d0b593 mov ecx, 0x30 
0x1d0b598 call 0x1871659ec 
0x1d0b59d mov dword ptr [rax + 0x20], 4 
0x1d0b5a4 mov qword ptr [rax + 0x28], 0 
0x1d0b5ac mov qword ptr [rax], rdi 
0x1d0b5af mov qword ptr [rax + 8], rdi 
0x1d0b5b3 mov qword ptr [rax + 0x10], rdi 
0x1d0b5b7 mov word ptr [rax + 0x18], 0 
0x1d0b5bd mov qword ptr [rbp + 0x3e0], rbx 
0x1d0b5c4 mov qword ptr [rbp + 0x3e8], r15 
0x1d0b5cb lea rdx, [rbp + 0x3e0] 
0x1d0b5d2 lea rcx, [r13 + 0x238] 
0x1d0b5d9 mov r8, rax 
0x1d0b5dc call 0x18000d5f0 
0x1d0b5e1 mov rcx, qword ptr [rbp + 0x3c8] 
0x1d0b5e8 mov qword ptr [rax + 0x28], rcx 
0x1d0b5ec mov ecx, 0x310 
0x1d0b5f1 call 0x1871659ec 
0x1d0b5f6 mov edx, dword ptr [r13 + 0x250] 
0x1d0b5fd mov rcx, qword ptr [rbp + 0x3a0] 
0x1d0b604 mov qword ptr [rbp + 0x148], rcx 
0x1d0b60b mov dword ptr [rbp + 0x150], 4 
0x1d0b615 mov ecx, dword ptr [rbp + 0x390] 
0x1d0b61b mov dword ptr [rbp + 0x164], ecx 
0x1d0b621 movaps xmm0, xmmword ptr [rbp + 0x380] 
0x1d0b628 movups xmmword ptr [rbp + 0x154], xmm0 
0x1d0b62f mov qword ptr [rbp + 0x168], r14 
0x1d0b636 mov dword ptr [rbp + 0x170], 0 
0x1d0b640 mov ecx, dword ptr [rbp + 0x3d4] 
0x1d0b646 mov dword ptr [rbp + 0x174], ecx 
0x1d0b64c xorps xmm0, xmm0 
0x1d0b64f movups xmmword ptr [rbp + 0x178], xmm0 
0x1d0b656 mov ecx, dword ptr [rbp + 0x3c4] 
0x1d0b65c mov dword ptr [rbp + 0x188], ecx 
0x1d0b662 mov ecx, dword ptr [rbp + 0x3b8] 
0x1d0b668 mov dword ptr [rbp + 0x18c], ecx 
0x1d0b66e mov dword ptr [rsp + 0x20], edx 
0x1d0b672 mov byte ptr [rsp + 0x30], 0 
0x1d0b677 mov byte ptr [rsp + 0x28], 0 
0x1d0b67c lea rdx, [rbp + 0x148] 
0x1d0b683 mov qword ptr [rbp + 0x3c8], rax 
0x1d0b68a mov rcx, rax 
0x1d0b68d mov r8d, 5 
0x1d0b693 mov r9, r12 
0x1d0b696 call 0x184165710 
0x1d0b69b nop  
0x1d0b69c lea r15, [r13 + 0x238] 
0x1d0b6a3 mov rdi, qword ptr [r15] 
0x1d0b6a6 mov rbx, qword ptr [rdi + 8] 
0x1d0b6aa cmp byte ptr [rbx + 0x19], 0 
0x1d0b6ae je 0x181d0b6c5 
0x1d0b6b0 movabs r14, 0xaaaaaaaa00000000 
0x1d0b6ba mov rax, rdi 
0x1d0b6bd cmp byte ptr [rax + 0x19], 0 
0x1d0b6c1 jne 0x181d0b718 
0x1d0b6c3 jmp 0x181d0b712 
0x1d0b6c5 mov rax, rdi 
0x1d0b6c8 nop dword ptr [rax + rax] 
0x1d0b6d0 mov rcx, rbx 
0x1d0b6d3 mov edx, dword ptr [rbx + 0x20] 
0x1d0b6d6 xor r8d, r8d 
0x1d0b6d9 cmp edx, 0x10 
0x1d0b6dc setl r8b 
0x1d0b6e0 cmovge rax, rbx 
0x1d0b6e4 shl r8d, 4 
0x1d0b6e8 mov rbx, qword ptr [rbx + r8] 
0x1d0b6ec cmp byte ptr [rbx + 0x19], 0 
0x1d0b6f0 je 0x181d0b6d0 
0x1d0b6f2 xor r8d, r8d 
0x1d0b6f5 cmp edx, 0x10 
0x1d0b6f8 setge r8b 
0x1d0b6fc movabs r14, 0xaaaaaaaa00000000 
0x1d0b706 or r14, r8 
0x1d0b709 mov rbx, rcx 
0x1d0b70c cmp byte ptr [rax + 0x19], 0 
0x1d0b710 jne 0x181d0b718 
0x1d0b712 cmp dword ptr [rax + 0x20], 0x11 
0x1d0b716 jl 0x181d0b76f 
0x1d0b718 cmp qword ptr [r13 + 0x240], rsi 
0x1d0b71f je 0x181d0dc68 
0x1d0b725 mov ecx, 0x30 
0x1d0b72a call 0x1871659ec 
0x1d0b72f mov dword ptr [rax + 0x20], 0x10 
0x1d0b736 mov qword ptr [rax + 0x28], 0 
0x1d0b73e mov qword ptr [rax], rdi 
0x1d0b741 mov qword ptr [rax + 8], rdi 
0x1d0b745 mov qword ptr [rax + 0x10], rdi 
0x1d0b749 mov word ptr [rax + 0x18], 0 
0x1d0b74f mov qword ptr [rbp + 0x3e0], rbx 
0x1d0b756 mov qword ptr [rbp + 0x3e8], r14 
0x1d0b75d lea rdx, [rbp + 0x3e0] 
0x1d0b764 mov rcx, r15 
0x1d0b767 mov r8, rax 
0x1d0b76a call 0x18000d5f0 
0x1d0b76f mov rcx, qword ptr [rbp + 0x3c8] 
0x1d0b776 mov qword ptr [rax + 0x28], rcx 
0x1d0b77a cmp dword ptr [r13 + 0x250], 2 
0x1d0b782 jne 0x181d0b88a 
0x1d0b788 mov ecx, 0x310 
0x1d0b78d call 0x1871659ec 
0x1d0b792 mov rcx, rax 
0x1d0b795 mov rax, qword ptr [rbp + 0x3a0] 
0x1d0b79c mov qword ptr [rbp + 0x190], rax 
0x1d0b7a3 mov dword ptr [rbp + 0x198], 4 
0x1d0b7ad movaps xmm0, xmmword ptr [rbp + 0x380] 
0x1d0b7b4 movups xmmword ptr [rbp + 0x19c], xmm0 
0x1d0b7bb mov eax, dword ptr [rbp + 0x390] 
0x1d0b7c1 mov dword ptr [rbp + 0x1ac], eax 
0x1d0b7c7 movabs rax, 0x2400000052 
0x1d0b7d1 mov qword ptr [rbp + 0x1b0], rax 
0x1d0b7d8 mov dword ptr [rbp + 0x1b8], 0 
0x1d0b7e2 mov eax, dword ptr [rbp + 0x3d4] 
0x1d0b7e8 mov dword ptr [rbp + 0x1bc], eax 
0x1d0b7ee xorps xmm0, xmm0 
0x1d0b7f1 movups xmmword ptr [rbp + 0x1c0], xmm0 
0x1d0b7f8 mov eax, dword ptr [rbp + 0x3c4] 
0x1d0b7fe mov dword ptr [rbp + 0x1d0], eax 
0x1d0b804 mov eax, dword ptr [rbp + 0x3b8] 
0x1d0b80a mov dword ptr [rbp + 0x1d4], eax 
0x1d0b810 mov byte ptr [rsp + 0x30], 0 
0x1d0b815 mov byte ptr [rsp + 0x28], 1 
0x1d0b81a mov dword ptr [rsp + 0x20], 2 
0x1d0b822 lea rdx, [rbp + 0x190] 
0x1d0b829 mov qword ptr [rbp + 0x3c8], rcx 
0x1d0b830 mov r8d, 1 
0x1d0b836 mov r9, r12 
0x1d0b839 call 0x184165710 
0x1d0b83e nop  
0x1d0b83f mov rdi, qword ptr [r15] 
0x1d0b842 mov rbx, qword ptr [rdi + 8] 
0x1d0b846 cmp byte ptr [rbx + 0x19], 0 
0x1d0b84a jne 0x181d0bba0 
0x1d0b850 mov rax, rdi 
0x1d0b853 nop word ptr cs:[rax + rax] 
0x1d0b860 mov rcx, rbx 
0x1d0b863 mov edx, dword ptr [rbx + 0x20] 
0x1d0b866 xor r8d, r8d 
0x1d0b869 cmp edx, 0x100 
0x1d0b86f setl r8b 
0x1d0b873 cmovge rax, rbx 
0x1d0b877 shl r8d, 4 
0x1d0b87b mov rbx, qword ptr [rbx + r8] 
0x1d0b87f cmp byte ptr [rbx + 0x19], 0 
0x1d0b883 je 0x181d0b860 
0x1d0b885 jmp 0x181d0bbe5 
0x1d0b88a call 0x1800425a0 
0x1d0b88f mov r8, qword ptr [rax] 
0x1d0b892 lea rdx, [rbp + 0x368] 
0x1d0b899 mov rcx, rax 
0x1d0b89c call qword ptr [r8 + 0x60] 
0x1d0b8a0 mov rcx, qword ptr [rbp + 0x368] 
0x1d0b8a7 mov rax, qword ptr [rcx] 
0x1d0b8aa lea rdx, [rbp + 0x358] 
0x1d0b8b1 call qword ptr [rax + 0x30] 
0x1d0b8b4 nop  
0x1d0b8b5 mov rcx, qword ptr [rbp + 0x358] 
0x1d0b8bc lea rax, [rip + 0x6eaba65] ; 0x8bb7328 
0x1d0b8c3 mov qword ptr [rbp + 0x350], rax 
0x1d0b8ca movaps xmm0, xmmword ptr [rip + 0x6dc6eef] ; 0x8ad27c0 
0x1d0b8d1 movaps xmmword ptr [rbp + 0x3e0], xmm0 
0x1d0b8d8 lea rdx, [rbp + 0x3e0] 
0x1d0b8df lea r8, [rbp + 0x350] 
0x1d0b8e6 call 0x18019ddb0 
0x1d0b8eb nop  
0x1d0b8ec mov rax, qword ptr [rbp + 0x3e0] 
0x1d0b8f3 mov rcx, qword ptr [rbp + 0x3e8] 
0x1d0b8fa test rcx, rcx 
0x1d0b8fd je 0x181d0b93e 
0x1d0b8ff lock inc dword ptr [rcx + 8] 
0x1d0b903 mov r14, qword ptr [rbp + 0x3e8] 
0x1d0b90a mov qword ptr [rbp + 0x3a8], rax 
0x1d0b911 mov qword ptr [rbp + 0x3b0], r14 
0x1d0b918 test r14, r14 
0x1d0b91b je 0x181d0b950 
0x1d0b91d lock dec dword ptr [r14 + 8] 
0x1d0b922 jne 0x181d0b950 
0x1d0b924 mov rax, qword ptr [r14] 
0x1d0b927 mov rcx, r14 
0x1d0b92a call qword ptr [rax] 
0x1d0b92c lock dec dword ptr [r14 + 0xc] 
0x1d0b931 jne 0x181d0b950 
0x1d0b933 mov rax, qword ptr [r14] 
0x1d0b936 mov rcx, r14 
0x1d0b939 call qword ptr [rax + 8] 
0x1d0b93c jmp 0x181d0b950 
0x1d0b93e mov qword ptr [rbp + 0x3a8], rax 
0x1d0b945 mov qword ptr [rbp + 0x3b0], 0 
0x1d0b950 mov rcx, qword ptr [rbp + 0x3a8] 
0x1d0b957 call 0x1813bfae0 
0x1d0b95c nop  
0x1d0b95d mov r14d, eax 
0x1d0b960 mov r15, qword ptr [rbp + 0x3b0] 
0x1d0b967 test r15, r15 
0x1d0b96a je 0x181d0b98b 
0x1d0b96c lock dec dword ptr [r15 + 8] 
0x1d0b971 jne 0x181d0b98b 
0x1d0b973 mov rax, qword ptr [r15] 
0x1d0b976 mov rcx, r15 
0x1d0b979 call qword ptr [rax] 
0x1d0b97b lock dec dword ptr [r15 + 0xc] 
0x1d0b980 jne 0x181d0b98b 
0x1d0b982 mov rax, qword ptr [r15] 
0x1d0b985 mov rcx, r15 
0x1d0b988 call qword ptr [rax + 8] 
0x1d0b98b mov r15, qword ptr [rbp + 0x360] 
0x1d0b992 test r15, r15 
0x1d0b995 je 0x181d0b9b6 
0x1d0b997 lock dec dword ptr [r15 + 8] 
0x1d0b99c jne 0x181d0b9b6 
0x1d0b99e mov rax, qword ptr [r15] 
0x1d0b9a1 mov rcx, r15 
0x1d0b9a4 call qword ptr [rax] 
0x1d0b9a6 lock dec dword ptr [r15 + 0xc] 
0x1d0b9ab jne 0x181d0b9b6 
0x1d0b9ad mov rax, qword ptr [r15] 
0x1d0b9b0 mov rcx, r15 
0x1d0b9b3 call qword ptr [rax + 8] 
0x1d0b9b6 mov r15, qword ptr [rbp + 0x370] 
0x1d0b9bd test r15, r15 
0x1d0b9c0 je 0x181d0b9e1 
0x1d0b9c2 lock dec dword ptr [r15 + 8] 
0x1d0b9c7 jne 0x181d0b9e1 
0x1d0b9c9 mov rax, qword ptr [r15] 
0x1d0b9cc mov rcx, r15 
0x1d0b9cf call qword ptr [rax] 
0x1d0b9d1 lock dec dword ptr [r15 + 0xc] 
0x1d0b9d6 jne 0x181d0b9e1 
0x1d0b9d8 mov rax, qword ptr [r15] 
0x1d0b9db mov rcx, r15 
0x1d0b9de call qword ptr [rax + 8] 
0x1d0b9e1 mov ecx, 0x310 
0x1d0b9e6 call 0x1871659ec 
0x1d0b9eb mov edx, dword ptr [r13 + 0x250] 
0x1d0b9f2 test r14b, r14b 
0x1d0b9f5 mov qword ptr [rbp + 0x3c8], rax 
0x1d0b9fc je 0x181d0baea 
0x1d0ba02 mov rcx, qword ptr [rbp + 0x3a0] 
0x1d0ba09 mov qword ptr [rbp + 0x1d8], rcx 
0x1d0ba10 mov dword ptr [rbp + 0x1e0], 4 
0x1d0ba1a movaps xmm0, xmmword ptr [rbp + 0x380] 
0x1d0ba21 movups xmmword ptr [rbp + 0x1e4], xmm0 
0x1d0ba28 mov ecx, dword ptr [rbp + 0x390] 
0x1d0ba2e mov dword ptr [rbp + 0x1f4], ecx 
0x1d0ba34 movabs rcx, 0x2400000052 
0x1d0ba3e mov qword ptr [rbp + 0x1f8], rcx 
0x1d0ba45 mov dword ptr [rbp + 0x200], 0 
0x1d0ba4f mov ecx, dword ptr [rbp + 0x3d4] 
0x1d0ba55 mov dword ptr [rbp + 0x204], ecx 
0x1d0ba5b xorps xmm0, xmm0 
0x1d0ba5e movups xmmword ptr [rbp + 0x208], xmm0 
0x1d0ba65 mov ecx, dword ptr [rbp + 0x3c4] 
0x1d0ba6b mov dword ptr [rbp + 0x218], ecx 
0x1d0ba71 mov ecx, dword ptr [rbp + 0x3b8] 
0x1d0ba77 mov dword ptr [rbp + 0x21c], ecx 
0x1d0ba7d mov dword ptr [rsp + 0x20], edx 
0x1d0ba81 mov byte ptr [rsp + 0x30], 0 
0x1d0ba86 mov byte ptr [rsp + 0x28], 1 
0x1d0ba8b lea rdx, [rbp + 0x1d8] 
0x1d0ba92 mov rcx, rax 
0x1d0ba95 mov r8d, 1 
0x1d0ba9b mov r9, r12 
0x1d0ba9e call 0x184165710 
0x1d0baa3 nop  
0x1d0baa4 lea r15, [r13 + 0x238] 
0x1d0baab mov rdi, qword ptr [r15] 
0x1d0baae mov rbx, qword ptr [rdi + 8] 
0x1d0bab2 cmp byte ptr [rbx + 0x19], 0 
0x1d0bab6 jne 0x181d0bba0 
0x1d0babc mov rax, rdi 
0x1d0babf nop  
0x1d0bac0 mov rcx, rbx 
0x1d0bac3 mov edx, dword ptr [rbx + 0x20] 
0x1d0bac6 xor r8d, r8d 
0x1d0bac9 cmp edx, 0x100 
0x1d0bacf setl r8b 
0x1d0bad3 cmovge rax, rbx 
0x1d0bad7 shl r8d, 4 
0x1d0badb mov rbx, qword ptr [rbx + r8] 
0x1d0badf cmp byte ptr [rbx + 0x19], 0 
0x1d0bae3 je 0x181d0bac0 
0x1d0bae5 jmp 0x181d0bbe5 
0x1d0baea mov rcx, qword ptr [rbp + 0x3a0] 
0x1d0baf1 mov qword ptr [rbp + 0x220], rcx 
0x1d0baf8 mov dword ptr [rbp + 0x228], 4 
0x1d0bb02 movaps xmm0, xmmword ptr [rbp + 0x380] 
0x1d0bb09 movups xmmword ptr [rbp + 0x22c], xmm0 
0x1d0bb10 mov ecx, dword ptr [rbp + 0x390] 
0x1d0bb16 mov dword ptr [rbp + 0x23c], ecx 
0x1d0bb1c movabs rcx, 0x24000000a4 
0x1d0bb26 mov qword ptr [rbp + 0x240], rcx 
0x1d0bb2d mov dword ptr [rbp + 0x248], 0 
0x1d0bb37 mov ecx, dword ptr [rbp + 0x3d4] 
0x1d0bb3d mov dword ptr [rbp + 0x24c], ecx 
0x1d0bb43 xorps xmm0, xmm0 
0x1d0bb46 movups xmmword ptr [rbp + 0x250], xmm0 
0x1d0bb4d mov ecx, dword ptr [rbp + 0x3c4] 
0x1d0bb53 mov dword ptr [rbp + 0x260], ecx 
0x1d0bb59 mov ecx, dword ptr [rbp + 0x3b8] 
0x1d0bb5f mov dword ptr [rbp + 0x264], ecx 
0x1d0bb65 mov dword ptr [rsp + 0x20], edx 
0x1d0bb69 mov byte ptr [rsp + 0x30], 0 
0x1d0bb6e mov byte ptr [rsp + 0x28], 1 
0x1d0bb73 lea rdx, [rbp + 0x220] 
0x1d0bb7a mov rcx, rax 
0x1d0bb7d mov r8d, 2 
0x1d0bb83 mov r9, r12 
0x1d0bb86 call 0x184165710 
0x1d0bb8b nop  
0x1d0bb8c lea r15, [r13 + 0x238] 
0x1d0bb93 mov rdi, qword ptr [r15] 
0x1d0bb96 mov rbx, qword ptr [rdi + 8] 
0x1d0bb9a cmp byte ptr [rbx + 0x19], 0 
0x1d0bb9e je 0x181d0bbb5 
0x1d0bba0 movabs r14, 0xaaaaaaaa00000000 
0x1d0bbaa mov rax, rdi 
0x1d0bbad cmp byte ptr [rax + 0x19], 0 
0x1d0bbb1 jne 0x181d0bc11 
0x1d0bbb3 jmp 0x181d0bc08 
0x1d0bbb5 mov rax, rdi 
0x1d0bbb8 nop dword ptr [rax + rax] 
0x1d0bbc0 mov rcx, rbx 
0x1d0bbc3 mov edx, dword ptr [rbx + 0x20] 
0x1d0bbc6 xor r8d, r8d 
0x1d0bbc9 cmp edx, 0x100 
0x1d0bbcf setl r8b 
0x1d0bbd3 cmovge rax, rbx 
0x1d0bbd7 shl r8d, 4 
0x1d0bbdb mov rbx, qword ptr [rbx + r8] 
0x1d0bbdf cmp byte ptr [rbx + 0x19], 0 
0x1d0bbe3 je 0x181d0bbc0 
0x1d0bbe5 xor r8d, r8d 
0x1d0bbe8 cmp edx, 0x100 
0x1d0bbee setge r8b 
0x1d0bbf2 movabs r14, 0xaaaaaaaa00000000 
0x1d0bbfc or r14, r8 
0x1d0bbff mov rbx, rcx 
0x1d0bc02 cmp byte ptr [rax + 0x19], 0 
0x1d0bc06 jne 0x181d0bc11 
0x1d0bc08 cmp dword ptr [rax + 0x20], 0x101 
0x1d0bc0f jl 0x181d0bc68 
0x1d0bc11 cmp qword ptr [r13 + 0x240], rsi 
0x1d0bc18 je 0x181d0dc68 
0x1d0bc1e mov ecx, 0x30 
0x1d0bc23 call 0x1871659ec 
0x1d0bc28 mov dword ptr [rax + 0x20], 0x100 
0x1d0bc2f mov qword ptr [rax + 0x28], 0 
0x1d0bc37 mov qword ptr [rax], rdi 
0x1d0bc3a mov qword ptr [rax + 8], rdi 
0x1d0bc3e mov qword ptr [rax + 0x10], rdi 
0x1d0bc42 mov word ptr [rax + 0x18], 0 
0x1d0bc48 mov qword ptr [rbp + 0x3e0], rbx 
0x1d0bc4f mov qword ptr [rbp + 0x3e8], r14 
0x1d0bc56 lea rdx, [rbp + 0x3e0] 
0x1d0bc5d mov rcx, r15 
0x1d0bc60 mov r8, rax 
0x1d0bc63 call 0x18000d5f0 
0x1d0bc68 mov rcx, qword ptr [rbp + 0x3c8] 
0x1d0bc6f mov qword ptr [rax + 0x28], rcx 
0x1d0bc73 mov rdi, qword ptr [r15] 
0x1d0bc76 mov rbx, qword ptr [rdi + 8] 
0x1d0bc7a cmp byte ptr [rbx + 0x19], 0 
0x1d0bc7e je 0x181d0bc95 
0x1d0bc80 movabs r14, 0xaaaaaaaa00000000 
0x1d0bc8a mov rax, rdi 
0x1d0bc8d cmp byte ptr [rax + 0x19], 0 
0x1d0bc91 jne 0x181d0bcf1 
0x1d0bc93 jmp 0x181d0bce8 
0x1d0bc95 mov rax, rdi 
0x1d0bc98 nop dword ptr [rax + rax] 
0x1d0bca0 mov rcx, rbx 
0x1d0bca3 mov edx, dword ptr [rbx + 0x20] 
0x1d0bca6 xor r8d, r8d 
0x1d0bca9 cmp edx, 0x100 
0x1d0bcaf setl r8b 
0x1d0bcb3 cmovge rax, rbx 
0x1d0bcb7 shl r8d, 4 
0x1d0bcbb mov rbx, qword ptr [rbx + r8] 
0x1d0bcbf cmp byte ptr [rbx + 0x19], 0 
0x1d0bcc3 je 0x181d0bca0 
0x1d0bcc5 xor r8d, r8d 
0x1d0bcc8 cmp edx, 0x100 
0x1d0bcce setge r8b 
0x1d0bcd2 movabs r14, 0xaaaaaaaa00000000 
0x1d0bcdc or r14, r8 
0x1d0bcdf mov rbx, rcx 
0x1d0bce2 cmp byte ptr [rax + 0x19], 0 
0x1d0bce6 jne 0x181d0bcf1 
0x1d0bce8 cmp dword ptr [rax + 0x20], 0x101 
0x1d0bcef jl 0x181d0bd48 
0x1d0bcf1 cmp qword ptr [r13 + 0x240], rsi 
0x1d0bcf8 je 0x181d0dc68 
0x1d0bcfe mov ecx, 0x30 
0x1d0bd03 call 0x1871659ec 
0x1d0bd08 mov dword ptr [rax + 0x20], 0x100 
0x1d0bd0f mov qword ptr [rax + 0x28], 0 
0x1d0bd17 mov qword ptr [rax], rdi 
0x1d0bd1a mov qword ptr [rax + 8], rdi 
0x1d0bd1e mov qword ptr [rax + 0x10], rdi 
0x1d0bd22 mov word ptr [rax + 0x18], 0 
0x1d0bd28 mov qword ptr [rbp + 0x3e0], rbx 
0x1d0bd2f mov qword ptr [rbp + 0x3e8], r14 
0x1d0bd36 lea rdx, [rbp + 0x3e0] 
0x1d0bd3d mov rcx, r15 
0x1d0bd40 mov r8, rax 
0x1d0bd43 call 0x18000d5f0 
0x1d0bd48 mov r12, rsi 
0x1d0bd4b mov r14, qword ptr [rax + 0x28] 
0x1d0bd4f lea rsi, [rip - 0x1464186] ; 0x8a7bd0 
0x1d0bd56 mov qword ptr [rbp + 0x3e0], rsi 
0x1d0bd5d mov dword ptr [rbp + 0x3e8], 0 
0x1d0bd67 lea rax, [rip - 0x1463a4e] ; 0x8a8320 
0x1d0bd6e mov qword ptr [rbp + 0x3a8], rax 
0x1d0bd75 mov dword ptr [rbp + 0x3b0], 0 
0x1d0bd7f mov ecx, 0x20 
0x1d0bd84 call 0x1871659ec 
0x1d0bd89 mov qword ptr [rax + 0x10], rsi 
0x1d0bd8d mov dword ptr [rax + 0x18], 0 
0x1d0bd94 mov dword ptr [rax], 1 
0x1d0bd9a lea rcx, [rip - 0x1b71371] ; 0x19aa30 
0x1d0bda1 mov qword ptr [rax + 8], rcx 
0x1d0bda5 lea rbx, [rip + 0x6f084ec] ; 0x8c14298 
0x1d0bdac mov qword ptr [rsp + 0x40], rbx 
0x1d0bdb1 mov qword ptr [rsp + 0x28], rax 
0x1d0bdb6 lea rdi, [rbp + 0x3e0] 
0x1d0bdbd mov qword ptr [rsp + 0x20], rdi 
0x1d0bdc2 mov qword ptr [rsp + 0x38], 0 
0x1d0bdcb mov dword ptr [rsp + 0x30], 0 
0x1d0bdd3 lea r15, [rbp - 0x30] 
0x1d0bdd7 lea r8, [rbp + 0x3a8] 
0x1d0bdde mov rcx, r15 
0x1d0bde1 mov rdx, r14 
0x1d0bde4 mov r9, r13 
0x1d0bde7 call 0x180279700 
0x1d0bdec mov rcx, r15 
0x1d0bdef call 0x1802740d0 
0x1d0bdf4 mov r14, qword ptr [r13 + 0x238] 
0x1d0bdfb mov r15, qword ptr [r14 + 8] 
0x1d0bdff cmp byte ptr [r15 + 0x19], 0 
0x1d0be04 je 0x181d0be1b 
0x1d0be06 movabs rsi, 0xaaaaaaaa00000000 
0x1d0be10 mov rax, r14 
0x1d0be13 cmp byte ptr [rax + 0x19], 0 
0x1d0be17 jne 0x181d0be73 
0x1d0be19 jmp 0x181d0be6a 
0x1d0be1b mov rax, r14 
0x1d0be1e nop  
0x1d0be20 mov rcx, r15 
0x1d0be23 mov edx, dword ptr [r15 + 0x20] 
0x1d0be27 xor r8d, r8d 
0x1d0be2a cmp edx, 0x100 
0x1d0be30 setl r8b 
0x1d0be34 cmovge rax, r15 
0x1d0be38 shl r8d, 4 
0x1d0be3c mov r15, qword ptr [r15 + r8] 
0x1d0be40 cmp byte ptr [r15 + 0x19], 0 
0x1d0be45 je 0x181d0be20 
0x1d0be47 xor r8d, r8d 
0x1d0be4a cmp edx, 0x100 
0x1d0be50 setge r8b 
0x1d0be54 movabs rsi, 0xaaaaaaaa00000000 
0x1d0be5e or rsi, r8 
0x1d0be61 mov r15, rcx 
0x1d0be64 cmp byte ptr [rax + 0x19], 0 
0x1d0be68 jne 0x181d0be73 
0x1d0be6a cmp dword ptr [rax + 0x20], 0x101 
0x1d0be71 jl 0x181d0bece 
0x1d0be73 cmp qword ptr [r13 + 0x240], r12 
0x1d0be7a je 0x181d0dc68 
0x1d0be80 mov ecx, 0x30 
0x1d0be85 call 0x1871659ec 
0x1d0be8a mov dword ptr [rax + 0x20], 0x100 
0x1d0be91 mov qword ptr [rax + 0x28], 0 
0x1d0be99 mov qword ptr [rax], r14 
0x1d0be9c mov qword ptr [rax + 8], r14 
0x1d0bea0 mov qword ptr [rax + 0x10], r14 
0x1d0bea4 mov word ptr [rax + 0x18], 0 
0x1d0beaa mov qword ptr [rbp + 0x3e0], r15 
0x1d0beb1 mov qword ptr [rbp + 0x3e8], rsi 
0x1d0beb8 lea rdx, [rbp + 0x3e0] 
0x1d0bebf mov rcx, qword ptr [rbp + 0x3d8] 
0x1d0bec6 mov r8, rax 
0x1d0bec9 call 0x18000d5f0 
0x1d0bece mov r14, qword ptr [rax + 0x28] 
0x1d0bed2 lea rsi, [rip - 0x14642e9] ; 0x8a7bf0 
0x1d0bed9 mov qword ptr [rbp + 0x3e0], rsi 
0x1d0bee0 mov dword ptr [rbp + 0x3e8], 0 
0x1d0beea lea rax, [rip - 0x1463bb1] ; 0x8a8340 
0x1d0bef1 mov qword ptr [rbp + 0x3a8], rax 
0x1d0bef8 mov dword ptr [rbp + 0x3b0], 0 
0x1d0bf02 mov ecx, 0x20 
0x1d0bf07 call 0x1871659ec 
0x1d0bf0c mov qword ptr [rax + 0x10], rsi 
0x1d0bf10 mov dword ptr [rax + 0x18], 0 
0x1d0bf17 mov dword ptr [rax], 1 
0x1d0bf1d lea rcx, [rip - 0x1b714f4] ; 0x19aa30 
0x1d0bf24 mov qword ptr [rax + 8], rcx 
0x1d0bf28 mov qword ptr [rsp + 0x40], rbx 
0x1d0bf2d mov qword ptr [rsp + 0x28], rax 
0x1d0bf32 mov qword ptr [rsp + 0x20], rdi 
0x1d0bf37 mov qword ptr [rsp + 0x38], 0 
0x1d0bf40 mov dword ptr [rsp + 0x30], 0 
0x1d0bf48 lea r15, [rbp - 0x28] 
0x1d0bf4c lea r8, [rbp + 0x3a8] 
0x1d0bf53 mov rcx, r15 
0x1d0bf56 mov rdx, r14 
0x1d0bf59 mov r9, r13 
0x1d0bf5c call 0x180279700 
0x1d0bf61 mov rcx, r15 
0x1d0bf64 call 0x1802740d0 
0x1d0bf69 call 0x1809cd800 
0x1d0bf6e mov rcx, rax 
0x1d0bf71 call 0x1809cdf00 
0x1d0bf76 mov ecx, 0x310 
0x1d0bf7b call 0x1871659ec 
0x1d0bf80 mov edx, dword ptr [r13 + 0x250] 
0x1d0bf87 mov rcx, qword ptr [rbp + 0x3a0] 
0x1d0bf8e mov qword ptr [rbp + 0x268], rcx 
0x1d0bf95 mov dword ptr [rbp + 0x270], 4 
0x1d0bf9f mov ecx, dword ptr [rbp + 0x390] 
0x1d0bfa5 mov dword ptr [rbp + 0x284], ecx 
0x1d0bfab movaps xmm0, xmmword ptr [rbp + 0x380] 
0x1d0bfb2 movups xmmword ptr [rbp + 0x274], xmm0 
0x1d0bfb9 movabs rcx, 0x2400000124 
0x1d0bfc3 mov qword ptr [rbp + 0x288], rcx 
0x1d0bfca mov dword ptr [rbp + 0x290], 0 
0x1d0bfd4 mov ecx, dword ptr [rbp + 0x3d4] 
0x1d0bfda mov dword ptr [rbp + 0x294], ecx 
0x1d0bfe0 xorps xmm0, xmm0 
0x1d0bfe3 movups xmmword ptr [rbp + 0x298], xmm0 
0x1d0bfea mov ecx, dword ptr [rbp + 0x3c4] 
0x1d0bff0 mov dword ptr [rbp + 0x2a8], ecx 
0x1d0bff6 mov ecx, dword ptr [rbp + 0x3b8] 
0x1d0bffc mov dword ptr [rbp + 0x2ac], ecx 
0x1d0c002 mov dword ptr [rsp + 0x20], edx 
0x1d0c006 mov byte ptr [rsp + 0x30], 0 
0x1d0c00b mov byte ptr [rsp + 0x28], 0 
0x1d0c010 lea rdx, [rbp + 0x268] 
0x1d0c017 mov qword ptr [rbp + 0x3b8], rax 
0x1d0c01e mov rcx, rax 
0x1d0c021 mov r8d, 0xc 
0x1d0c027 mov r9, qword ptr [rbp + 0x378] 
0x1d0c02e call 0x184165710 
0x1d0c033 nop  
0x1d0c034 mov r15, qword ptr [rbp + 0x3d8] 
0x1d0c03b mov rdi, qword ptr [r15] 
0x1d0c03e mov rbx, qword ptr [rdi + 8] 
0x1d0c042 cmp byte ptr [rbx + 0x19], 0 
0x1d0c046 je 0x181d0c05d 
0x1d0c048 movabs rsi, 0xaaaaaaaa00000000 
0x1d0c052 mov rax, rdi 
0x1d0c055 cmp byte ptr [rax + 0x19], 0 
0x1d0c059 jne 0x181d0c0ae 
0x1d0c05b jmp 0x181d0c0a5 
0x1d0c05d mov rax, rdi 
0x1d0c060 mov rcx, rbx 
0x1d0c063 mov edx, dword ptr [rbx + 0x20] 
0x1d0c066 xor r8d, r8d 
0x1d0c069 cmp edx, 0x80 
0x1d0c06f setl r8b 
0x1d0c073 cmovge rax, rbx 
0x1d0c077 shl r8d, 4 
0x1d0c07b mov rbx, qword ptr [rbx + r8] 
0x1d0c07f cmp byte ptr [rbx + 0x19], 0 
0x1d0c083 je 0x181d0c060 
0x1d0c085 xor r8d, r8d 
0x1d0c088 cmp edx, 0x7f 
0x1d0c08b setg r8b 
0x1d0c08f movabs rsi, 0xaaaaaaaa00000000 
0x1d0c099 or rsi, r8 
0x1d0c09c mov rbx, rcx 
0x1d0c09f cmp byte ptr [rax + 0x19], 0 
0x1d0c0a3 jne 0x181d0c0ae 
0x1d0c0a5 cmp dword ptr [rax + 0x20], 0x81 
0x1d0c0ac jl 0x181d0c105 
0x1d0c0ae cmp qword ptr [r13 + 0x240], r12 
0x1d0c0b5 je 0x181d0dc68 
0x1d0c0bb mov ecx, 0x30 
0x1d0c0c0 call 0x1871659ec 
0x1d0c0c5 mov dword ptr [rax + 0x20], 0x80 
0x1d0c0cc mov qword ptr [rax + 0x28], 0 
0x1d0c0d4 mov qword ptr [rax], rdi 
0x1d0c0d7 mov qword ptr [rax + 8], rdi 
0x1d0c0db mov qword ptr [rax + 0x10], rdi 
0x1d0c0df mov word ptr [rax + 0x18], 0 
0x1d0c0e5 mov qword ptr [rbp + 0x3e0], rbx 
0x1d0c0ec mov qword ptr [rbp + 0x3e8], rsi 
0x1d0c0f3 lea rdx, [rbp + 0x3e0] 
0x1d0c0fa mov rcx, r15 
0x1d0c0fd mov r8, rax 
0x1d0c100 call 0x18000d5f0 
0x1d0c105 mov rcx, qword ptr [rbp + 0x3b8] 
0x1d0c10c mov qword ptr [rax + 0x28], rcx 
0x1d0c110 mov rax, qword ptr [rip + 0x98e7649] ; 0xb5f3760 
0x1d0c117 mov rcx, qword ptr [rax + 8] 
0x1d0c11b movzx edx, byte ptr [rcx + 0x19] 
0x1d0c11f mov r8, rax 
0x1d0c122 test dl, dl 
0x1d0c124 jne 0x181d0c14f 
0x1d0c126 mov r8, rax 
0x1d0c129 mov r9, rcx 
0x1d0c12c nop dword ptr [rax] 
0x1d0c130 xor r10d, r10d 
0x1d0c133 cmp dword ptr [r9 + 0x20], 0 
0x1d0c138 setle r10b 
0x1d0c13c cmovg r8, r9 
0x1d0c140 shl r10d, 4 
0x1d0c144 mov r9, qword ptr [r9 + r10] 
0x1d0c148 cmp byte ptr [r9 + 0x19], 0 
0x1d0c14d je 0x181d0c130 
0x1d0c14f cmp byte ptr [r8 + 0x19], 0 
0x1d0c154 jne 0x181d0c27a 
0x1d0c15a cmp dword ptr [r8 + 0x20], 1 
0x1d0c15f jg 0x181d0c27a 
0x1d0c165 mov rdi, qword ptr [r15] 
0x1d0c168 mov rbx, qword ptr [rdi + 8] 
0x1d0c16c cmp byte ptr [rbx + 0x19], 0 
0x1d0c170 je 0x181d0c187 
0x1d0c172 movabs rsi, 0xaaaaaaaa00000000 
0x1d0c17c mov rax, rdi 
0x1d0c17f cmp byte ptr [rax + 0x19], 0 
0x1d0c183 jne 0x181d0c1d6 
0x1d0c185 jmp 0x181d0c1d0 
0x1d0c187 mov rax, rdi 
0x1d0c18a nop word ptr [rax + rax] 
0x1d0c190 mov rcx, rbx 
0x1d0c193 mov edx, dword ptr [rbx + 0x20] 
0x1d0c196 xor r8d, r8d 
0x1d0c199 test edx, edx 
0x1d0c19b setle r8b 
0x1d0c19f cmovg rax, rbx 
0x1d0c1a3 shl r8d, 4 
0x1d0c1a7 mov rbx, qword ptr [rbx + r8] 
0x1d0c1ab cmp byte ptr [rbx + 0x19], 0 
0x1d0c1af je 0x181d0c190 
0x1d0c1b1 xor r8d, r8d 
0x1d0c1b4 test edx, edx 
0x1d0c1b6 setg r8b 
0x1d0c1ba movabs rsi, 0xaaaaaaaa00000000 
0x1d0c1c4 or rsi, r8 
0x1d0c1c7 mov rbx, rcx 
0x1d0c1ca cmp byte ptr [rax + 0x19], 0 
0x1d0c1ce jne 0x181d0c1d6 
0x1d0c1d0 cmp dword ptr [rax + 0x20], 2 
0x1d0c1d4 jl 0x181d0c22d 
0x1d0c1d6 cmp qword ptr [r13 + 0x240], r12 
0x1d0c1dd je 0x181d0dc68 
0x1d0c1e3 mov ecx, 0x30 
0x1d0c1e8 call 0x1871659ec 
0x1d0c1ed mov dword ptr [rax + 0x20], 1 
0x1d0c1f4 mov qword ptr [rax + 0x28], 0 
0x1d0c1fc mov qword ptr [rax], rdi 
0x1d0c1ff mov qword ptr [rax + 8], rdi 
0x1d0c203 mov qword ptr [rax + 0x10], rdi 
0x1d0c207 mov word ptr [rax + 0x18], 0 
0x1d0c20d mov qword ptr [rbp + 0x3e0], rbx 
0x1d0c214 mov qword ptr [rbp + 0x3e8], rsi 
0x1d0c21b lea rdx, [rbp + 0x3e0] 
0x1d0c222 mov rcx, r15 
0x1d0c225 mov r8, rax 
0x1d0c228 call 0x18000d5f0 
0x1d0c22d mov rbx, qword ptr [rax + 0x28] 
0x1d0c231 mov dword ptr [rbp + 0x3a8], 1 
0x1d0c23b lea rcx, [rip + 0x98e751e] ; 0xb5f3760 
0x1d0c242 lea rdx, [rbp + 0x3e0] 
0x1d0c249 lea r8, [rbp + 0x3a8] 
0x1d0c250 call 0x181d10700 
0x1d0c255 mov rdx, qword ptr [rbp + 0x3e0] 
0x1d0c25c add rdx, 0x28 
0x1d0c260 mov rcx, rbx 
0x1d0c263 mov r8b, 1 
0x1d0c266 call 0x184166150 
0x1d0c26b mov rax, qword ptr [rip + 0x98e74ee] ; 0xb5f3760 
0x1d0c272 mov rcx, qword ptr [rax + 8] 
0x1d0c276 movzx edx, byte ptr [rcx + 0x19] 
0x1d0c27a mov r8, rax 
0x1d0c27d test dl, dl 
0x1d0c27f jne 0x181d0c2af 
0x1d0c281 mov r8, rax 
0x1d0c284 mov r9, rcx 
0x1d0c287 nop word ptr [rax + rax] 
0x1d0c290 xor r10d, r10d 
0x1d0c293 cmp dword ptr [r9 + 0x20], 2 
0x1d0c298 setl r10b 
0x1d0c29c cmovge r8, r9 
0x1d0c2a0 shl r10d, 4 
0x1d0c2a4 mov r9, qword ptr [r9 + r10] 
0x1d0c2a8 cmp byte ptr [r9 + 0x19], 0 
0x1d0c2ad je 0x181d0c290 
0x1d0c2af cmp byte ptr [r8 + 0x19], 0 
0x1d0c2b4 jne 0x181d0c3dc 
0x1d0c2ba cmp dword ptr [r8 + 0x20], 2 
0x1d0c2bf jg 0x181d0c3dc 
0x1d0c2c5 mov rdi, qword ptr [r15] 
0x1d0c2c8 mov rbx, qword ptr [rdi + 8] 
0x1d0c2cc cmp byte ptr [rbx + 0x19], 0 
0x1d0c2d0 je 0x181d0c2e7 
0x1d0c2d2 movabs rsi, 0xaaaaaaaa00000000 
0x1d0c2dc mov rax, rdi 
0x1d0c2df cmp byte ptr [rax + 0x19], 0 
0x1d0c2e3 jne 0x181d0c338 
0x1d0c2e5 jmp 0x181d0c332 
0x1d0c2e7 mov rax, rdi 
0x1d0c2ea nop word ptr [rax + rax] 
0x1d0c2f0 mov rcx, rbx 
0x1d0c2f3 mov edx, dword ptr [rbx + 0x20] 
0x1d0c2f6 xor r8d, r8d 
0x1d0c2f9 cmp edx, 2 
0x1d0c2fc setl r8b 
0x1d0c300 cmovge rax, rbx 
0x1d0c304 shl r8d, 4 
0x1d0c308 mov rbx, qword ptr [rbx + r8] 
0x1d0c30c cmp byte ptr [rbx + 0x19], 0 
0x1d0c310 je 0x181d0c2f0 
0x1d0c312 xor r8d, r8d 
0x1d0c315 cmp edx, 2 
0x1d0c318 setge r8b 
0x1d0c31c movabs rsi, 0xaaaaaaaa00000000 
0x1d0c326 or rsi, r8 
0x1d0c329 mov rbx, rcx 
0x1d0c32c cmp byte ptr [rax + 0x19], 0 
0x1d0c330 jne 0x181d0c338 
0x1d0c332 cmp dword ptr [rax + 0x20], 3 
0x1d0c336 jl 0x181d0c38f 
0x1d0c338 cmp qword ptr [r13 + 0x240], r12 
0x1d0c33f je 0x181d0dc68 
0x1d0c345 mov ecx, 0x30 
0x1d0c34a call 0x1871659ec 
0x1d0c34f mov dword ptr [rax + 0x20], 2 
0x1d0c356 mov qword ptr [rax + 0x28], 0 
0x1d0c35e mov qword ptr [rax], rdi 
0x1d0c361 mov qword ptr [rax + 8], rdi 
0x1d0c365 mov qword ptr [rax + 0x10], rdi 
0x1d0c369 mov word ptr [rax + 0x18], 0 
0x1d0c36f mov qword ptr [rbp + 0x3e0], rbx 
0x1d0c376 mov qword ptr [rbp + 0x3e8], rsi 
0x1d0c37d lea rdx, [rbp + 0x3e0] 
0x1d0c384 mov rcx, r15 
0x1d0c387 mov r8, rax 
0x1d0c38a call 0x18000d5f0 
0x1d0c38f mov rbx, qword ptr [rax + 0x28] 
0x1d0c393 mov dword ptr [rbp + 0x3a8], 2 
0x1d0c39d lea rcx, [rip + 0x98e73bc] ; 0xb5f3760 
0x1d0c3a4 lea rdx, [rbp + 0x3e0] 
0x1d0c3ab lea r8, [rbp + 0x3a8] 
0x1d0c3b2 call 0x181d10700 
0x1d0c3b7 mov rdx, qword ptr [rbp + 0x3e0] 
0x1d0c3be add rdx, 0x28 
0x1d0c3c2 mov rcx, rbx 
0x1d0c3c5 mov r8b, 1 
0x1d0c3c8 call 0x184166150 
0x1d0c3cd mov rax, qword ptr [rip + 0x98e738c] ; 0xb5f3760 
0x1d0c3d4 mov rcx, qword ptr [rax + 8] 
0x1d0c3d8 movzx edx, byte ptr [rcx + 0x19] 
0x1d0c3dc mov r8, rax 
0x1d0c3df test dl, dl 
0x1d0c3e1 jne 0x181d0c40f 
0x1d0c3e3 mov r8, rax 
0x1d0c3e6 mov r9, rcx 
0x1d0c3e9 nop dword ptr [rax] 
0x1d0c3f0 xor r10d, r10d 
0x1d0c3f3 cmp dword ptr [r9 + 0x20], 4 
0x1d0c3f8 setl r10b 
0x1d0c3fc cmovge r8, r9 
0x1d0c400 shl r10d, 4 
0x1d0c404 mov r9, qword ptr [r9 + r10] 
0x1d0c408 cmp byte ptr [r9 + 0x19], 0 
0x1d0c40d je 0x181d0c3f0 
0x1d0c40f cmp byte ptr [r8 + 0x19], 0 
0x1d0c414 jne 0x181d0c53c 
0x1d0c41a cmp dword ptr [r8 + 0x20], 4 
0x1d0c41f jg 0x181d0c53c 
0x1d0c425 mov rdi, qword ptr [r15] 
0x1d0c428 mov rbx, qword ptr [rdi + 8] 
0x1d0c42c cmp byte ptr [rbx + 0x19], 0 
0x1d0c430 je 0x181d0c447 
0x1d0c432 movabs rsi, 0xaaaaaaaa00000000 
0x1d0c43c mov rax, rdi 
0x1d0c43f cmp byte ptr [rax + 0x19], 0 
0x1d0c443 jne 0x181d0c498 
0x1d0c445 jmp 0x181d0c492 
0x1d0c447 mov rax, rdi 
0x1d0c44a nop word ptr [rax + rax] 
0x1d0c450 mov rcx, rbx 
0x1d0c453 mov edx, dword ptr [rbx + 0x20] 
0x1d0c456 xor r8d, r8d 
0x1d0c459 cmp edx, 4 
0x1d0c45c setl r8b 
0x1d0c460 cmovge rax, rbx 
0x1d0c464 shl r8d, 4 
0x1d0c468 mov rbx, qword ptr [rbx + r8] 
0x1d0c46c cmp byte ptr [rbx + 0x19], 0 
0x1d0c470 je 0x181d0c450 
0x1d0c472 xor r8d, r8d 
0x1d0c475 cmp edx, 4 
0x1d0c478 setge r8b 
0x1d0c47c movabs rsi, 0xaaaaaaaa00000000 
0x1d0c486 or rsi, r8 
0x1d0c489 mov rbx, rcx 
0x1d0c48c cmp byte ptr [rax + 0x19], 0 
0x1d0c490 jne 0x181d0c498 
0x1d0c492 cmp dword ptr [rax + 0x20], 5 
0x1d0c496 jl 0x181d0c4ef 
0x1d0c498 cmp qword ptr [r13 + 0x240], r12 
0x1d0c49f je 0x181d0dc68 
0x1d0c4a5 mov ecx, 0x30 
0x1d0c4aa call 0x1871659ec 
0x1d0c4af mov dword ptr [rax + 0x20], 4 
0x1d0c4b6 mov qword ptr [rax + 0x28], 0 
0x1d0c4be mov qword ptr [rax], rdi 
0x1d0c4c1 mov qword ptr [rax + 8], rdi 
0x1d0c4c5 mov qword ptr [rax + 0x10], rdi 
0x1d0c4c9 mov word ptr [rax + 0x18], 0 
0x1d0c4cf mov qword ptr [rbp + 0x3e0], rbx 
0x1d0c4d6 mov qword ptr [rbp + 0x3e8], rsi 
0x1d0c4dd lea rdx, [rbp + 0x3e0] 
0x1d0c4e4 mov rcx, r15 
0x1d0c4e7 mov r8, rax 
0x1d0c4ea call 0x18000d5f0 
0x1d0c4ef mov rbx, qword ptr [rax + 0x28] 
0x1d0c4f3 mov dword ptr [rbp + 0x3a8], 4 
0x1d0c4fd lea rcx, [rip + 0x98e725c] ; 0xb5f3760 
0x1d0c504 lea rdx, [rbp + 0x3e0] 
0x1d0c50b lea r8, [rbp + 0x3a8] 
0x1d0c512 call 0x181d10700 
0x1d0c517 mov rdx, qword ptr [rbp + 0x3e0] 
0x1d0c51e add rdx, 0x28 
0x1d0c522 mov rcx, rbx 
0x1d0c525 mov r8b, 1 
0x1d0c528 call 0x184166150 
0x1d0c52d mov rax, qword ptr [rip + 0x98e722c] ; 0xb5f3760 
0x1d0c534 mov rcx, qword ptr [rax + 8] 
0x1d0c538 movzx edx, byte ptr [rcx + 0x19] 
0x1d0c53c mov r8, rax 
0x1d0c53f test dl, dl 
0x1d0c541 jne 0x181d0c56f 
0x1d0c543 mov r8, rax 
0x1d0c546 mov r9, rcx 
0x1d0c549 nop dword ptr [rax] 
0x1d0c550 xor r10d, r10d 
0x1d0c553 cmp dword ptr [r9 + 0x20], 0x10 
0x1d0c558 setl r10b 
0x1d0c55c cmovge r8, r9 
0x1d0c560 shl r10d, 4 
0x1d0c564 mov r9, qword ptr [r9 + r10] 
0x1d0c568 cmp byte ptr [r9 + 0x19], 0 
0x1d0c56d je 0x181d0c550 
0x1d0c56f cmp byte ptr [r8 + 0x19], 0 
0x1d0c574 jne 0x181d0c69c 
0x1d0c57a cmp dword ptr [r8 + 0x20], 0x10 
0x1d0c57f jg 0x181d0c69c 
0x1d0c585 mov rdi, qword ptr [r15] 
0x1d0c588 mov rbx, qword ptr [rdi + 8] 
0x1d0c58c cmp byte ptr [rbx + 0x19], 0 
0x1d0c590 je 0x181d0c5a7 
0x1d0c592 movabs rsi, 0xaaaaaaaa00000000 
0x1d0c59c mov rax, rdi 
0x1d0c59f cmp byte ptr [rax + 0x19], 0 
0x1d0c5a3 jne 0x181d0c5f8 
0x1d0c5a5 jmp 0x181d0c5f2 
0x1d0c5a7 mov rax, rdi 
0x1d0c5aa nop word ptr [rax + rax] 
0x1d0c5b0 mov rcx, rbx 
0x1d0c5b3 mov edx, dword ptr [rbx + 0x20] 
0x1d0c5b6 xor r8d, r8d 
0x1d0c5b9 cmp edx, 0x10 
0x1d0c5bc setl r8b 
0x1d0c5c0 cmovge rax, rbx 
0x1d0c5c4 shl r8d, 4 
0x1d0c5c8 mov rbx, qword ptr [rbx + r8] 
0x1d0c5cc cmp byte ptr [rbx + 0x19], 0 
0x1d0c5d0 je 0x181d0c5b0 
0x1d0c5d2 xor r8d, r8d 
0x1d0c5d5 cmp edx, 0x10 
0x1d0c5d8 setge r8b 
0x1d0c5dc movabs rsi, 0xaaaaaaaa00000000 
0x1d0c5e6 or rsi, r8 
0x1d0c5e9 mov rbx, rcx 
0x1d0c5ec cmp byte ptr [rax + 0x19], 0 
0x1d0c5f0 jne 0x181d0c5f8 
0x1d0c5f2 cmp dword ptr [rax + 0x20], 0x11 
0x1d0c5f6 jl 0x181d0c64f 
0x1d0c5f8 cmp qword ptr [r13 + 0x240], r12 
0x1d0c5ff je 0x181d0dc68 
0x1d0c605 mov ecx, 0x30 
0x1d0c60a call 0x1871659ec 
0x1d0c60f mov dword ptr [rax + 0x20], 0x10 
0x1d0c616 mov qword ptr [rax + 0x28], 0 
0x1d0c61e mov qword ptr [rax], rdi 
0x1d0c621 mov qword ptr [rax + 8], rdi 
0x1d0c625 mov qword ptr [rax + 0x10], rdi 
0x1d0c629 mov word ptr [rax + 0x18], 0 
0x1d0c62f mov qword ptr [rbp + 0x3e0], rbx 
0x1d0c636 mov qword ptr [rbp + 0x3e8], rsi 
0x1d0c63d lea rdx, [rbp + 0x3e0] 
0x1d0c644 mov rcx, r15 
0x1d0c647 mov r8, rax 
0x1d0c64a call 0x18000d5f0 
0x1d0c64f mov rbx, qword ptr [rax + 0x28] 
0x1d0c653 mov dword ptr [rbp + 0x3a8], 0x10 
0x1d0c65d lea rcx, [rip + 0x98e70fc] ; 0xb5f3760 
0x1d0c664 lea rdx, [rbp + 0x3e0] 
0x1d0c66b lea r8, [rbp + 0x3a8] 
0x1d0c672 call 0x181d10700 
0x1d0c677 mov rdx, qword ptr [rbp + 0x3e0] 
0x1d0c67e add rdx, 0x28 
0x1d0c682 mov rcx, rbx 
0x1d0c685 mov r8b, 1 
0x1d0c688 call 0x184166150 
0x1d0c68d mov rax, qword ptr [rip + 0x98e70cc] ; 0xb5f3760 
0x1d0c694 mov rcx, qword ptr [rax + 8] 
0x1d0c698 movzx edx, byte ptr [rcx + 0x19] 
0x1d0c69c test dl, dl 
0x1d0c69e jne 0x181d0c6bd 
0x1d0c6a0 xor edx, edx 
0x1d0c6a2 cmp dword ptr [rcx + 0x20], 0x100 
0x1d0c6a9 setl dl 
0x1d0c6ac cmovge rax, rcx 
0x1d0c6b0 shl edx, 4 
0x1d0c6b3 mov rcx, qword ptr [rcx + rdx] 
0x1d0c6b7 cmp byte ptr [rcx + 0x19], 0 
0x1d0c6bb je 0x181d0c6a0 
0x1d0c6bd cmp byte ptr [rax + 0x19], 0 
0x1d0c6c1 jne 0x181d0c7e6 
0x1d0c6c7 cmp dword ptr [rax + 0x20], 0x100 
0x1d0c6ce jg 0x181d0c7e6 
0x1d0c6d4 mov rdi, qword ptr [r15] 
0x1d0c6d7 mov rbx, qword ptr [rdi + 8] 
0x1d0c6db cmp byte ptr [rbx + 0x19], 0 
0x1d0c6df je 0x181d0c6f6 
0x1d0c6e1 movabs rsi, 0xaaaaaaaa00000000 
0x1d0c6eb mov rax, rdi 
0x1d0c6ee cmp byte ptr [rax + 0x19], 0 
0x1d0c6f2 jne 0x181d0c751 
0x1d0c6f4 jmp 0x181d0c748 
0x1d0c6f6 mov rax, rdi 
0x1d0c6f9 nop dword ptr [rax] 
0x1d0c700 mov rcx, rbx 
0x1d0c703 mov edx, dword ptr [rbx + 0x20] 
0x1d0c706 xor r8d, r8d 
0x1d0c709 cmp edx, 0x100 
0x1d0c70f setl r8b 
0x1d0c713 cmovge rax, rbx 
0x1d0c717 shl r8d, 4 
0x1d0c71b mov rbx, qword ptr [rbx + r8] 
0x1d0c71f cmp byte ptr [rbx + 0x19], 0 
0x1d0c723 je 0x181d0c700 
0x1d0c725 xor r8d, r8d 
0x1d0c728 cmp edx, 0x100 
0x1d0c72e setge r8b 
0x1d0c732 movabs rsi, 0xaaaaaaaa00000000 
0x1d0c73c or rsi, r8 
0x1d0c73f mov rbx, rcx 
0x1d0c742 cmp byte ptr [rax + 0x19], 0 
0x1d0c746 jne 0x181d0c751 
0x1d0c748 cmp dword ptr [rax + 0x20], 0x101 
0x1d0c74f jl 0x181d0c7a8 
0x1d0c751 cmp qword ptr [r13 + 0x240], r12 
0x1d0c758 je 0x181d0dc68 
0x1d0c75e mov ecx, 0x30 
0x1d0c763 call 0x1871659ec 
0x1d0c768 mov dword ptr [rax + 0x20], 0x100 
0x1d0c76f mov qword ptr [rax + 0x28], 0 
0x1d0c777 mov qword ptr [rax], rdi 
0x1d0c77a mov qword ptr [rax + 8], rdi 
0x1d0c77e mov qword ptr [rax + 0x10], rdi 
0x1d0c782 mov word ptr [rax + 0x18], 0 
0x1d0c788 mov qword ptr [rbp + 0x3e0], rbx 
0x1d0c78f mov qword ptr [rbp + 0x3e8], rsi 
0x1d0c796 lea rdx, [rbp + 0x3e0] 
0x1d0c79d mov rcx, r15 
0x1d0c7a0 mov r8, rax 
0x1d0c7a3 call 0x18000d5f0 
0x1d0c7a8 mov rbx, qword ptr [rax + 0x28] 
0x1d0c7ac mov dword ptr [rbp + 0x3a8], 0x100 
0x1d0c7b6 lea rcx, [rip + 0x98e6fa3] ; 0xb5f3760 
0x1d0c7bd lea rdx, [rbp + 0x3e0] 
0x1d0c7c4 lea r8, [rbp + 0x3a8] 
0x1d0c7cb call 0x181d10700 
0x1d0c7d0 mov rdx, qword ptr [rbp + 0x3e0] 
0x1d0c7d7 add rdx, 0x28 
0x1d0c7db mov rcx, rbx 
0x1d0c7de mov r8b, 1 
0x1d0c7e1 call 0x184166150 
0x1d0c7e6 mov r14, qword ptr [rip + 0x98e6f93] ; 0xb5f3780 
0x1d0c7ed mov rax, qword ptr [r14 + 8] 
0x1d0c7f1 movzx ecx, byte ptr [rax + 0x19] 
0x1d0c7f5 mov rdx, r14 
0x1d0c7f8 test cl, cl 
0x1d0c7fa jne 0x181d0c82f 
0x1d0c7fc mov rdx, r14 
0x1d0c7ff mov r8, rax 
0x1d0c802 nop word ptr cs:[rax + rax] 
0x1d0c810 xor r9d, r9d 
0x1d0c813 cmp dword ptr [r8 + 0x1c], 0 
0x1d0c818 setle r9b 
0x1d0c81c cmovg rdx, r8 
0x1d0c820 shl r9d, 4 
0x1d0c824 mov r8, qword ptr [r8 + r9] 
0x1d0c828 cmp byte ptr [r8 + 0x19], 0 
0x1d0c82d je 0x181d0c810 
0x1d0c82f cmp byte ptr [rdx + 0x19], 0 
0x1d0c833 jne 0x181d0ca13 
0x1d0c839 cmp dword ptr [rdx + 0x1c], 1 
0x1d0c83d jg 0x181d0ca13 
0x1d0c843 mov rdi, qword ptr [r15] 
0x1d0c846 mov rbx, qword ptr [rdi + 8] 
0x1d0c84a cmp byte ptr [rbx + 0x19], 0 
0x1d0c84e je 0x181d0c865 
0x1d0c850 movabs r15, 0xaaaaaaaa00000000 
0x1d0c85a mov rax, rdi 
0x1d0c85d cmp byte ptr [rax + 0x19], 0 
0x1d0c861 jne 0x181d0c8b6 
0x1d0c863 jmp 0x181d0c8b0 
0x1d0c865 mov rax, rdi 
0x1d0c868 nop dword ptr [rax + rax] 
0x1d0c870 mov rcx, rbx 
0x1d0c873 mov edx, dword ptr [rbx + 0x20] 
0x1d0c876 xor r8d, r8d 
0x1d0c879 test edx, edx 
0x1d0c87b setle r8b 
0x1d0c87f cmovg rax, rbx 
0x1d0c883 shl r8d, 4 
0x1d0c887 mov rbx, qword ptr [rbx + r8] 
0x1d0c88b cmp byte ptr [rbx + 0x19], 0 
0x1d0c88f je 0x181d0c870 
0x1d0c891 xor r8d, r8d 
0x1d0c894 test edx, edx 
0x1d0c896 setg r8b 
0x1d0c89a movabs r15, 0xaaaaaaaa00000000 
0x1d0c8a4 or r15, r8 
0x1d0c8a7 mov rbx, rcx 
0x1d0c8aa cmp byte ptr [rax + 0x19], 0 
0x1d0c8ae jne 0x181d0c8b6 
0x1d0c8b0 cmp dword ptr [rax + 0x20], 2 
0x1d0c8b4 jl 0x181d0c918 
0x1d0c8b6 cmp qword ptr [r13 + 0x240], r12 
0x1d0c8bd je 0x181d0dc68 
0x1d0c8c3 mov ecx, 0x30 
0x1d0c8c8 call 0x1871659ec 
0x1d0c8cd mov dword ptr [rax + 0x20], 1 
0x1d0c8d4 mov qword ptr [rax + 0x28], 0 
0x1d0c8dc mov qword ptr [rax], rdi 
0x1d0c8df mov qword ptr [rax + 8], rdi 
0x1d0c8e3 mov qword ptr [rax + 0x10], rdi 
0x1d0c8e7 mov word ptr [rax + 0x18], 0 
0x1d0c8ed mov qword ptr [rbp + 0x3e0], rbx 
0x1d0c8f4 mov qword ptr [rbp + 0x3e8], r15 
0x1d0c8fb lea rdx, [rbp + 0x3e0] 
0x1d0c902 mov rcx, qword ptr [rbp + 0x3d8] 
0x1d0c909 mov r8, rax 
0x1d0c90c call 0x18000d5f0 
0x1d0c911 mov r14, qword ptr [rip + 0x98e6e68] ; 0xb5f3780 
0x1d0c918 mov rdi, qword ptr [r14 + 8] 
0x1d0c91c cmp byte ptr [rdi + 0x19], 0 
0x1d0c920 je 0x181d0c93b 
0x1d0c922 movabs r15, 0xaaaaaaaa00000000 
0x1d0c92c mov rcx, r14 
0x1d0c92f mov rbx, qword ptr [rax + 0x28] 
0x1d0c933 cmp byte ptr [rcx + 0x19], 0 
0x1d0c937 jne 0x181d0c98d 
0x1d0c939 jmp 0x181d0c987 
0x1d0c93b mov rcx, r14 
0x1d0c93e nop  
0x1d0c940 mov rdx, rdi 
0x1d0c943 mov r8d, dword ptr [rdi + 0x1c] 
0x1d0c947 xor r9d, r9d 
0x1d0c94a test r8d, r8d 
0x1d0c94d setle r9b 
0x1d0c951 cmovg rcx, rdi 
0x1d0c955 shl r9d, 4 
0x1d0c959 mov rdi, qword ptr [rdi + r9] 
0x1d0c95d cmp byte ptr [rdi + 0x19], 0 
0x1d0c961 je 0x181d0c940 
0x1d0c963 xor r9d, r9d 
0x1d0c966 test r8d, r8d 
0x1d0c969 setg r9b 
0x1d0c96d movabs r15, 0xaaaaaaaa00000000 
0x1d0c977 or r15, r9 
0x1d0c97a mov rdi, rdx 
0x1d0c97d mov rbx, qword ptr [rax + 0x28] 
0x1d0c981 cmp byte ptr [rcx + 0x19], 0 
0x1d0c985 jne 0x181d0c98d 
0x1d0c987 cmp dword ptr [rcx + 0x1c], 2 
0x1d0c98b jl 0x181d0c9f1 
0x1d0c98d movabs rax, 0x666666666666666 
0x1d0c997 cmp qword ptr [rip + 0x98e6dea], rax ; 0xb5f3788 
0x1d0c99e je 0x181d0dc68 
0x1d0c9a4 mov ecx, 0x28 
0x1d0c9a9 call 0x1871659ec 
0x1d0c9ae mov dword ptr [rax + 0x1c], 1 
0x1d0c9b5 mov byte ptr [rax + 0x20], 0 
0x1d0c9b9 mov qword ptr [rax], r14 
0x1d0c9bc mov qword ptr [rax + 8], r14 
0x1d0c9c0 mov qword ptr [rax + 0x10], r14 
0x1d0c9c4 mov word ptr [rax + 0x18], 0 
0x1d0c9ca mov qword ptr [rbp + 0x3e0], rdi 
0x1d0c9d1 mov qword ptr [rbp + 0x3e8], r15 
0x1d0c9d8 lea rcx, [rip + 0x98e6da1] ; 0xb5f3780 
0x1d0c9df lea rdx, [rbp + 0x3e0] 
0x1d0c9e6 mov r8, rax 
0x1d0c9e9 call 0x18000d5f0 
0x1d0c9ee mov rcx, rax 
0x1d0c9f1 movzx edx, byte ptr [rcx + 0x20] 
0x1d0c9f5 mov rcx, rbx 
0x1d0c9f8 call 0x184166470 
0x1d0c9fd mov r14, qword ptr [rip + 0x98e6d7c] ; 0xb5f3780 
0x1d0ca04 mov rax, qword ptr [r14 + 8] 
0x1d0ca08 movzx ecx, byte ptr [rax + 0x19] 
0x1d0ca0c mov r15, qword ptr [rbp + 0x3d8] 
0x1d0ca13 mov rdx, r14 
0x1d0ca16 test cl, cl 
0x1d0ca18 jne 0x181d0ca3a 
0x1d0ca1a mov rdx, r14 
0x1d0ca1d nop dword ptr [rax] 
0x1d0ca20 xor ecx, ecx 
0x1d0ca22 cmp dword ptr [rax + 0x1c], 2 
0x1d0ca26 setl cl 
0x1d0ca29 cmovge rdx, rax 
0x1d0ca2d shl ecx, 4 
0x1d0ca30 mov rax, qword ptr [rax + rcx] 
0x1d0ca34 cmp byte ptr [rax + 0x19], 0 
0x1d0ca38 je 0x181d0ca20 
0x1d0ca3a cmp byte ptr [rdx + 0x19], 0 
0x1d0ca3e jne 0x181d0cc16 
0x1d0ca44 cmp dword ptr [rdx + 0x1c], 2 
0x1d0ca48 jg 0x181d0cc16 
0x1d0ca4e mov rdi, qword ptr [r15] 
0x1d0ca51 mov rbx, qword ptr [rdi + 8] 
0x1d0ca55 cmp byte ptr [rbx + 0x19], 0 
0x1d0ca59 je 0x181d0ca70 
0x1d0ca5b movabs r15, 0xaaaaaaaa00000000 
0x1d0ca65 mov rax, rdi 
0x1d0ca68 cmp byte ptr [rax + 0x19], 0 
0x1d0ca6c jne 0x181d0cac8 
0x1d0ca6e jmp 0x181d0cac2 
0x1d0ca70 mov rax, rdi 
0x1d0ca73 nop word ptr cs:[rax + rax] 
0x1d0ca80 mov rcx, rbx 
0x1d0ca83 mov edx, dword ptr [rbx + 0x20] 
0x1d0ca86 xor r8d, r8d 
0x1d0ca89 cmp edx, 2 
0x1d0ca8c setl r8b 
0x1d0ca90 cmovge rax, rbx 
0x1d0ca94 shl r8d, 4 
0x1d0ca98 mov rbx, qword ptr [rbx + r8] 
0x1d0ca9c cmp byte ptr [rbx + 0x19], 0 
0x1d0caa0 je 0x181d0ca80 
0x1d0caa2 xor r8d, r8d 
0x1d0caa5 cmp edx, 2 
0x1d0caa8 setge r8b 
0x1d0caac movabs r15, 0xaaaaaaaa00000000 
0x1d0cab6 or r15, r8 
0x1d0cab9 mov rbx, rcx 
0x1d0cabc cmp byte ptr [rax + 0x19], 0 
0x1d0cac0 jne 0x181d0cac8 
0x1d0cac2 cmp dword ptr [rax + 0x20], 3 
0x1d0cac6 jl 0x181d0cb2a 
0x1d0cac8 cmp qword ptr [r13 + 0x240], r12 
0x1d0cacf je 0x181d0dc68 
0x1d0cad5 mov ecx, 0x30 
0x1d0cada call 0x1871659ec 
0x1d0cadf mov dword ptr [rax + 0x20], 2 
0x1d0cae6 mov qword ptr [rax + 0x28], 0 
0x1d0caee mov qword ptr [rax], rdi 
0x1d0caf1 mov qword ptr [rax + 8], rdi 
0x1d0caf5 mov qword ptr [rax + 0x10], rdi 
0x1d0caf9 mov word ptr [rax + 0x18], 0 
0x1d0caff mov qword ptr [rbp + 0x3e0], rbx 
0x1d0cb06 mov qword ptr [rbp + 0x3e8], r15 
0x1d0cb0d lea rdx, [rbp + 0x3e0] 
0x1d0cb14 mov rcx, qword ptr [rbp + 0x3d8] 
0x1d0cb1b mov r8, rax 
0x1d0cb1e call 0x18000d5f0 
0x1d0cb23 mov r14, qword ptr [rip + 0x98e6c56] ; 0xb5f3780 
0x1d0cb2a mov rdi, qword ptr [r14 + 8] 
0x1d0cb2e cmp byte ptr [rdi + 0x19], 0 
0x1d0cb32 je 0x181d0cb4d 
0x1d0cb34 movabs r15, 0xaaaaaaaa00000000 
0x1d0cb3e mov rcx, r14 
0x1d0cb41 mov rbx, qword ptr [rax + 0x28] 
0x1d0cb45 cmp byte ptr [rcx + 0x19], 0 
0x1d0cb49 jne 0x181d0cb9f 
0x1d0cb4b jmp 0x181d0cb99 
0x1d0cb4d mov rcx, r14 
0x1d0cb50 mov rdx, rdi 
0x1d0cb53 mov r8d, dword ptr [rdi + 0x1c] 
0x1d0cb57 xor r9d, r9d 
0x1d0cb5a cmp r8d, 2 
0x1d0cb5e setl r9b 
0x1d0cb62 cmovge rcx, rdi 
0x1d0cb66 shl r9d, 4 
0x1d0cb6a mov rdi, qword ptr [rdi + r9] 
0x1d0cb6e cmp byte ptr [rdi + 0x19], 0 
0x1d0cb72 je 0x181d0cb50 
0x1d0cb74 xor r9d, r9d 
0x1d0cb77 cmp r8d, 2 
0x1d0cb7b setge r9b 
0x1d0cb7f movabs r15, 0xaaaaaaaa00000000 
0x1d0cb89 or r15, r9 
0x1d0cb8c mov rdi, rdx 
0x1d0cb8f mov rbx, qword ptr [rax + 0x28] 
0x1d0cb93 cmp byte ptr [rcx + 0x19], 0 
0x1d0cb97 jne 0x181d0cb9f 
0x1d0cb99 cmp dword ptr [rcx + 0x1c], 3 
0x1d0cb9d jl 0x181d0cc03 
0x1d0cb9f movabs rax, 0x666666666666666 
0x1d0cba9 cmp qword ptr [rip + 0x98e6bd8], rax ; 0xb5f3788 
0x1d0cbb0 je 0x181d0dc68 
0x1d0cbb6 mov ecx, 0x28 
0x1d0cbbb call 0x1871659ec 
0x1d0cbc0 mov dword ptr [rax + 0x1c], 2 
0x1d0cbc7 mov byte ptr [rax + 0x20], 0 
0x1d0cbcb mov qword ptr [rax], r14 
0x1d0cbce mov qword ptr [rax + 8], r14 
0x1d0cbd2 mov qword ptr [rax + 0x10], r14 
0x1d0cbd6 mov word ptr [rax + 0x18], 0 
0x1d0cbdc mov qword ptr [rbp + 0x3e0], rdi 
0x1d0cbe3 mov qword ptr [rbp + 0x3e8], r15 
0x1d0cbea lea rcx, [rip + 0x98e6b8f] ; 0xb5f3780 
0x1d0cbf1 lea rdx, [rbp + 0x3e0] 
0x1d0cbf8 mov r8, rax 
0x1d0cbfb call 0x18000d5f0 
0x1d0cc00 mov rcx, rax 
0x1d0cc03 movzx edx, byte ptr [rcx + 0x20] 
0x1d0cc07 mov rcx, rbx 
0x1d0cc0a call 0x184166470 
0x1d0cc0f mov r15, qword ptr [rbp + 0x3d8] 
0x1d0cc16 mov r14, qword ptr [rip + 0x98e6b53] ; 0xb5f3770 
0x1d0cc1d mov rcx, qword ptr [r14 + 8] 
0x1d0cc21 cmp byte ptr [rcx + 0x19], 0 
0x1d0cc25 mov rax, r14 
0x1d0cc28 jne 0x181d0cc4a 
0x1d0cc2a mov rax, r14 
0x1d0cc2d nop dword ptr [rax] 
0x1d0cc30 xor edx, edx 
0x1d0cc32 cmp dword ptr [rcx + 0x1c], 0 
0x1d0cc36 setle dl 
0x1d0cc39 cmovg rax, rcx 
0x1d0cc3d shl edx, 4 
0x1d0cc40 mov rcx, qword ptr [rcx + rdx] 
0x1d0cc44 cmp byte ptr [rcx + 0x19], 0 
0x1d0cc48 je 0x181d0cc30 
0x1d0cc4a cmp byte ptr [rax + 0x19], 0 
0x1d0cc4e jne 0x181d0cc5a 
0x1d0cc50 cmp dword ptr [rax + 0x1c], 1 
0x1d0cc54 jle 0x181d0d282 
0x1d0cc5a mov rdi, qword ptr [r15] 
0x1d0cc5d mov rbx, qword ptr [rdi + 8] 
0x1d0cc61 cmp byte ptr [rbx + 0x19], 0 
0x1d0cc65 je 0x181d0cc7c 
0x1d0cc67 movabs rsi, 0xaaaaaaaa00000000 
0x1d0cc71 mov rax, rdi 
0x1d0cc74 cmp byte ptr [rax + 0x19], 0 
0x1d0cc78 jne 0x181d0ccc6 
0x1d0cc7a jmp 0x181d0ccc0 
0x1d0cc7c mov rax, rdi 
0x1d0cc7f nop  
0x1d0cc80 mov rcx, rbx 
0x1d0cc83 mov edx, dword ptr [rbx + 0x20] 
0x1d0cc86 xor r8d, r8d 
0x1d0cc89 test edx, edx 
0x1d0cc8b setle r8b 
0x1d0cc8f cmovg rax, rbx 
0x1d0cc93 shl r8d, 4 
0x1d0cc97 mov rbx, qword ptr [rbx + r8] 
0x1d0cc9b cmp byte ptr [rbx + 0x19], 0 
0x1d0cc9f je 0x181d0cc80 
0x1d0cca1 xor r8d, r8d 
0x1d0cca4 test edx, edx 
0x1d0cca6 setg r8b 
0x1d0ccaa movabs rsi, 0xaaaaaaaa00000000 
0x1d0ccb4 or rsi, r8 
0x1d0ccb7 mov rbx, rcx 
0x1d0ccba cmp byte ptr [rax + 0x19], 0 
0x1d0ccbe jne 0x181d0ccc6 
0x1d0ccc0 cmp dword ptr [rax + 0x20], 2 
0x1d0ccc4 jl 0x181d0cd1d 
0x1d0ccc6 cmp qword ptr [r13 + 0x240], r12 
0x1d0cccd je 0x181d0dc68 
0x1d0ccd3 mov ecx, 0x30 
0x1d0ccd8 call 0x1871659ec 
0x1d0ccdd mov dword ptr [rax + 0x20], 1 
0x1d0cce4 mov qword ptr [rax + 0x28], 0 
0x1d0ccec mov qword ptr [rax], rdi 
0x1d0ccef mov qword ptr [rax + 8], rdi 
0x1d0ccf3 mov qword ptr [rax + 0x10], rdi 
0x1d0ccf7 mov word ptr [rax + 0x18], 0 
0x1d0ccfd mov qword ptr [rbp + 0x3e0], rbx 
0x1d0cd04 mov qword ptr [rbp + 0x3e8], rsi 
0x1d0cd0b lea rdx, [rbp + 0x3e0] 
0x1d0cd12 mov rcx, r15 
0x1d0cd15 mov r8, rax 
0x1d0cd18 call 0x18000d5f0 
0x1d0cd1d mov rcx, qword ptr [rax + 0x28] 
0x1d0cd21 mov eax, dword ptr [rip + 0x95c9751] ; 0xb2d6478 
0x1d0cd27 mov dword ptr [rbp + 0x2c0], eax 
0x1d0cd2d mov rax, qword ptr [rip + 0x95c9748] ; 0xb2d647c 
0x1d0cd34 mov qword ptr [rbp + 0x2c4], rax 
0x1d0cd3b movzx eax, word ptr [rip + 0x95c9742] ; 0xb2d6484 
0x1d0cd42 mov word ptr [rbp + 0x2cc], ax 
0x1d0cd49 lea rdx, [rbp + 0x2c0] 
0x1d0cd50 call 0x184166370 
0x1d0cd55 mov r14, qword ptr [rip + 0x98e6a14] ; 0xb5f3770 
0x1d0cd5c mov rcx, qword ptr [r14 + 8] 
0x1d0cd60 cmp byte ptr [rcx + 0x19], 0 
0x1d0cd64 mov rax, r14 
0x1d0cd67 jne 0x181d0cd8a 
0x1d0cd69 mov rax, r14 
0x1d0cd6c nop dword ptr [rax] 
0x1d0cd70 xor edx, edx 
0x1d0cd72 cmp dword ptr [rcx + 0x1c], 2 
0x1d0cd76 setl dl 
0x1d0cd79 cmovge rax, rcx 
0x1d0cd7d shl edx, 4 
0x1d0cd80 mov rcx, qword ptr [rcx + rdx] 
0x1d0cd84 cmp byte ptr [rcx + 0x19], 0 
0x1d0cd88 je 0x181d0cd70 
0x1d0cd8a cmp byte ptr [rax + 0x19], 0 
0x1d0cd8e jne 0x181d0cd9a 
0x1d0cd90 cmp dword ptr [rax + 0x1c], 2 
0x1d0cd94 jle 0x181d0d2af 
0x1d0cd9a mov rdi, qword ptr [r15] 
0x1d0cd9d mov rbx, qword ptr [rdi + 8] 
0x1d0cda1 cmp byte ptr [rbx + 0x19], 0 
0x1d0cda5 je 0x181d0cdbc 
0x1d0cda7 movabs rsi, 0xaaaaaaaa00000000 
0x1d0cdb1 mov rax, rdi 
0x1d0cdb4 cmp byte ptr [rax + 0x19], 0 
0x1d0cdb8 jne 0x181d0ce08 
0x1d0cdba jmp 0x181d0ce02 
0x1d0cdbc mov rax, rdi 
0x1d0cdbf nop  
0x1d0cdc0 mov rcx, rbx 
0x1d0cdc3 mov edx, dword ptr [rbx + 0x20] 
0x1d0cdc6 xor r8d, r8d 
0x1d0cdc9 cmp edx, 2 
0x1d0cdcc setl r8b 
0x1d0cdd0 cmovge rax, rbx 
0x1d0cdd4 shl r8d, 4 
0x1d0cdd8 mov rbx, qword ptr [rbx + r8] 
0x1d0cddc cmp byte ptr [rbx + 0x19], 0 
0x1d0cde0 je 0x181d0cdc0 
0x1d0cde2 xor r8d, r8d 
0x1d0cde5 cmp edx, 2 
0x1d0cde8 setge r8b 
0x1d0cdec movabs rsi, 0xaaaaaaaa00000000 
0x1d0cdf6 or rsi, r8 
0x1d0cdf9 mov rbx, rcx 
0x1d0cdfc cmp byte ptr [rax + 0x19], 0 
0x1d0ce00 jne 0x181d0ce08 
0x1d0ce02 cmp dword ptr [rax + 0x20], 3 
0x1d0ce06 jl 0x181d0ce5f 
0x1d0ce08 cmp qword ptr [r13 + 0x240], r12 
0x1d0ce0f je 0x181d0dc68 
0x1d0ce15 mov ecx, 0x30 
0x1d0ce1a call 0x1871659ec 
0x1d0ce1f mov dword ptr [rax + 0x20], 2 
0x1d0ce26 mov qword ptr [rax + 0x28], 0 
0x1d0ce2e mov qword ptr [rax], rdi 
0x1d0ce31 mov qword ptr [rax + 8], rdi 
0x1d0ce35 mov qword ptr [rax + 0x10], rdi 
0x1d0ce39 mov word ptr [rax + 0x18], 0 
0x1d0ce3f mov qword ptr [rbp + 0x3e0], rbx 
0x1d0ce46 mov qword ptr [rbp + 0x3e8], rsi 
0x1d0ce4d lea rdx, [rbp + 0x3e0] 
0x1d0ce54 mov rcx, r15 
0x1d0ce57 mov r8, rax 
0x1d0ce5a call 0x18000d5f0 
0x1d0ce5f mov rcx, qword ptr [rax + 0x28] 
0x1d0ce63 mov eax, dword ptr [rip + 0x95c960f] ; 0xb2d6478 
0x1d0ce69 mov dword ptr [rbp + 0x2e0], eax 
0x1d0ce6f mov rax, qword ptr [rip + 0x95c9606] ; 0xb2d647c 
0x1d0ce76 mov qword ptr [rbp + 0x2e4], rax 
0x1d0ce7d movzx eax, word ptr [rip + 0x95c9600] ; 0xb2d6484 
0x1d0ce84 mov word ptr [rbp + 0x2ec], ax 
0x1d0ce8b lea rdx, [rbp + 0x2e0] 
0x1d0ce92 call 0x184166370 
0x1d0ce97 mov r14, qword ptr [rip + 0x98e68d2] ; 0xb5f3770 
0x1d0ce9e mov rcx, qword ptr [r14 + 8] 
0x1d0cea2 cmp byte ptr [rcx + 0x19], 0 
0x1d0cea6 mov rax, r14 
0x1d0cea9 jne 0x181d0ceca 
0x1d0ceab mov rax, r14 
0x1d0ceae nop  
0x1d0ceb0 xor edx, edx 
0x1d0ceb2 cmp dword ptr [rcx + 0x1c], 4 
0x1d0ceb6 setl dl 
0x1d0ceb9 cmovge rax, rcx 
0x1d0cebd shl edx, 4 
0x1d0cec0 mov rcx, qword ptr [rcx + rdx] 
0x1d0cec4 cmp byte ptr [rcx + 0x19], 0 
0x1d0cec8 je 0x181d0ceb0 
0x1d0ceca cmp byte ptr [rax + 0x19], 0 
0x1d0cece jne 0x181d0ceda 
0x1d0ced0 cmp dword ptr [rax + 0x1c], 4 
0x1d0ced4 jle 0x181d0d2dc 
0x1d0ceda mov rdi, qword ptr [r15] 
0x1d0cedd mov rbx, qword ptr [rdi + 8] 
0x1d0cee1 cmp byte ptr [rbx + 0x19], 0 
0x1d0cee5 je 0x181d0cefc 
0x1d0cee7 movabs rsi, 0xaaaaaaaa00000000 
0x1d0cef1 mov rax, rdi 
0x1d0cef4 cmp byte ptr [rax + 0x19], 0 
0x1d0cef8 jne 0x181d0cf48 
0x1d0cefa jmp 0x181d0cf42 
0x1d0cefc mov rax, rdi 
0x1d0ceff nop  
0x1d0cf00 mov rcx, rbx 
0x1d0cf03 mov edx, dword ptr [rbx + 0x20] 
0x1d0cf06 xor r8d, r8d 
0x1d0cf09 cmp edx, 4 
0x1d0cf0c setl r8b 
0x1d0cf10 cmovge rax, rbx 
0x1d0cf14 shl r8d, 4 
0x1d0cf18 mov rbx, qword ptr [rbx + r8] 
0x1d0cf1c cmp byte ptr [rbx + 0x19], 0 
0x1d0cf20 je 0x181d0cf00 
0x1d0cf22 xor r8d, r8d 
0x1d0cf25 cmp edx, 4 
0x1d0cf28 setge r8b 
0x1d0cf2c movabs rsi, 0xaaaaaaaa00000000 
0x1d0cf36 or rsi, r8 
0x1d0cf39 mov rbx, rcx 
0x1d0cf3c cmp byte ptr [rax + 0x19], 0 
0x1d0cf40 jne 0x181d0cf48 
0x1d0cf42 cmp dword ptr [rax + 0x20], 5 
0x1d0cf46 jl 0x181d0cf9f 
0x1d0cf48 cmp qword ptr [r13 + 0x240], r12 
0x1d0cf4f je 0x181d0dc68 
0x1d0cf55 mov ecx, 0x30 
0x1d0cf5a call 0x1871659ec 
0x1d0cf5f mov dword ptr [rax + 0x20], 4 
0x1d0cf66 mov qword ptr [rax + 0x28], 0 
0x1d0cf6e mov qword ptr [rax], rdi 
0x1d0cf71 mov qword ptr [rax + 8], rdi 
0x1d0cf75 mov qword ptr [rax + 0x10], rdi 
0x1d0cf79 mov word ptr [rax + 0x18], 0 
0x1d0cf7f mov qword ptr [rbp + 0x3e0], rbx 
0x1d0cf86 mov qword ptr [rbp + 0x3e8], rsi 
0x1d0cf8d lea rdx, [rbp + 0x3e0] 
0x1d0cf94 mov rcx, r15 
0x1d0cf97 mov r8, rax 
0x1d0cf9a call 0x18000d5f0 
0x1d0cf9f mov rcx, qword ptr [rax + 0x28] 
0x1d0cfa3 mov eax, dword ptr [rip + 0x95c94cf] ; 0xb2d6478 
0x1d0cfa9 mov dword ptr [rbp + 0x300], eax 
0x1d0cfaf mov rax, qword ptr [rip + 0x95c94c6] ; 0xb2d647c 
0x1d0cfb6 mov qword ptr [rbp + 0x304], rax 
0x1d0cfbd movzx eax, word ptr [rip + 0x95c94c0] ; 0xb2d6484 
0x1d0cfc4 mov word ptr [rbp + 0x30c], ax 
0x1d0cfcb lea rdx, [rbp + 0x300] 
0x1d0cfd2 call 0x184166370 
0x1d0cfd7 mov r14, qword ptr [rip + 0x98e6792] ; 0xb5f3770 
0x1d0cfde mov rcx, qword ptr [r14 + 8] 
0x1d0cfe2 cmp byte ptr [rcx + 0x19], 0 
0x1d0cfe6 mov rax, r14 
0x1d0cfe9 jne 0x181d0d00a 
0x1d0cfeb mov rax, r14 
0x1d0cfee nop  
0x1d0cff0 xor edx, edx 
0x1d0cff2 cmp dword ptr [rcx + 0x1c], 0x10 
0x1d0cff6 setl dl 
0x1d0cff9 cmovge rax, rcx 
0x1d0cffd shl edx, 4 
0x1d0d000 mov rcx, qword ptr [rcx + rdx] 
0x1d0d004 cmp byte ptr [rcx + 0x19], 0 
0x1d0d008 je 0x181d0cff0 
0x1d0d00a cmp byte ptr [rax + 0x19], 0 
0x1d0d00e jne 0x181d0d01a 
0x1d0d010 cmp dword ptr [rax + 0x1c], 0x10 
0x1d0d014 jle 0x181d0d309 
0x1d0d01a mov rdi, qword ptr [r15] 
0x1d0d01d mov rbx, qword ptr [rdi + 8] 
0x1d0d021 cmp byte ptr [rbx + 0x19], 0 
0x1d0d025 je 0x181d0d03c 
0x1d0d027 movabs rsi, 0xaaaaaaaa00000000 
0x1d0d031 mov rax, rdi 
0x1d0d034 cmp byte ptr [rax + 0x19], 0 
0x1d0d038 jne 0x181d0d088 
0x1d0d03a jmp 0x181d0d082 
0x1d0d03c mov rax, rdi 
0x1d0d03f nop  
0x1d0d040 mov rcx, rbx 
0x1d0d043 mov edx, dword ptr [rbx + 0x20] 
0x1d0d046 xor r8d, r8d 
0x1d0d049 cmp edx, 0x10 
0x1d0d04c setl r8b 
0x1d0d050 cmovge rax, rbx 
0x1d0d054 shl r8d, 4 
0x1d0d058 mov rbx, qword ptr [rbx + r8] 
0x1d0d05c cmp byte ptr [rbx + 0x19], 0 
0x1d0d060 je 0x181d0d040 
0x1d0d062 xor r8d, r8d 
0x1d0d065 cmp edx, 0x10 
0x1d0d068 setge r8b 
0x1d0d06c movabs rsi, 0xaaaaaaaa00000000 
0x1d0d076 or rsi, r8 
0x1d0d079 mov rbx, rcx 
0x1d0d07c cmp byte ptr [rax + 0x19], 0 
0x1d0d080 jne 0x181d0d088 
0x1d0d082 cmp dword ptr [rax + 0x20], 0x11 
0x1d0d086 jl 0x181d0d0df 
0x1d0d088 cmp qword ptr [r13 + 0x240], r12 
0x1d0d08f je 0x181d0dc68 
0x1d0d095 mov ecx, 0x30 
0x1d0d09a call 0x1871659ec 
0x1d0d09f mov dword ptr [rax + 0x20], 0x10 
0x1d0d0a6 mov qword ptr [rax + 0x28], 0 
0x1d0d0ae mov qword ptr [rax], rdi 
0x1d0d0b1 mov qword ptr [rax + 8], rdi 
0x1d0d0b5 mov qword ptr [rax + 0x10], rdi 
0x1d0d0b9 mov word ptr [rax + 0x18], 0 
0x1d0d0bf mov qword ptr [rbp + 0x3e0], rbx 
0x1d0d0c6 mov qword ptr [rbp + 0x3e8], rsi 
0x1d0d0cd lea rdx, [rbp + 0x3e0] 
0x1d0d0d4 mov rcx, r15 
0x1d0d0d7 mov r8, rax 
0x1d0d0da call 0x18000d5f0 
0x1d0d0df mov rcx, qword ptr [rax + 0x28] 
0x1d0d0e3 mov eax, dword ptr [rip + 0x95c938f] ; 0xb2d6478 
0x1d0d0e9 mov dword ptr [rbp + 0x320], eax 
0x1d0d0ef mov rax, qword ptr [rip + 0x95c9386] ; 0xb2d647c 
0x1d0d0f6 mov qword ptr [rbp + 0x324], rax 
0x1d0d0fd movzx eax, word ptr [rip + 0x95c9380] ; 0xb2d6484 
0x1d0d104 mov word ptr [rbp + 0x32c], ax 
0x1d0d10b lea rdx, [rbp + 0x320] 
0x1d0d112 call 0x184166370 
0x1d0d117 mov rbx, qword ptr [rip + 0x98e6652] ; 0xb5f3770 
0x1d0d11e mov rcx, qword ptr [rbx + 8] 
0x1d0d122 cmp byte ptr [rcx + 0x19], 0 
0x1d0d126 mov rax, rbx 
0x1d0d129 jne 0x181d0d14d 
0x1d0d12b mov rax, rbx 
0x1d0d12e nop  
0x1d0d130 xor edx, edx 
0x1d0d132 cmp dword ptr [rcx + 0x1c], 0x80 
0x1d0d139 setl dl 
0x1d0d13c cmovge rax, rcx 
0x1d0d140 shl edx, 4 
0x1d0d143 mov rcx, qword ptr [rcx + rdx] 
0x1d0d147 cmp byte ptr [rcx + 0x19], 0 
0x1d0d14b je 0x181d0d130 
0x1d0d14d cmp byte ptr [rax + 0x19], 0 
0x1d0d151 jne 0x181d0d160 
0x1d0d153 cmp dword ptr [rax + 0x1c], 0x80 
0x1d0d15a jle 0x181d0d336 
0x1d0d160 mov rdi, qword ptr [r15] 
0x1d0d163 mov rbx, qword ptr [rdi + 8] 
0x1d0d167 cmp byte ptr [rbx + 0x19], 0 
0x1d0d16b je 0x181d0d182 
0x1d0d16d movabs rsi, 0xaaaaaaaa00000000 
0x1d0d177 mov rax, rdi 
0x1d0d17a cmp byte ptr [rax + 0x19], 0 
0x1d0d17e jne 0x181d0d1de 
0x1d0d180 jmp 0x181d0d1d5 
0x1d0d182 mov rax, rdi 
0x1d0d185 nop word ptr cs:[rax + rax] 
0x1d0d190 mov rcx, rbx 
0x1d0d193 mov edx, dword ptr [rbx + 0x20] 
0x1d0d196 xor r8d, r8d 
0x1d0d199 cmp edx, 0x80 
0x1d0d19f setl r8b 
0x1d0d1a3 cmovge rax, rbx 
0x1d0d1a7 shl r8d, 4 
0x1d0d1ab mov rbx, qword ptr [rbx + r8] 
0x1d0d1af cmp byte ptr [rbx + 0x19], 0 
0x1d0d1b3 je 0x181d0d190 
0x1d0d1b5 xor r8d, r8d 
0x1d0d1b8 cmp edx, 0x7f 
0x1d0d1bb setg r8b 
0x1d0d1bf movabs rsi, 0xaaaaaaaa00000000 
0x1d0d1c9 or rsi, r8 
0x1d0d1cc mov rbx, rcx 
0x1d0d1cf cmp byte ptr [rax + 0x19], 0 
0x1d0d1d3 jne 0x181d0d1de 
0x1d0d1d5 cmp dword ptr [rax + 0x20], 0x81 
0x1d0d1dc jl 0x181d0d235 
0x1d0d1de cmp qword ptr [r13 + 0x240], r12 
0x1d0d1e5 je 0x181d0dc68 
0x1d0d1eb mov ecx, 0x30 
0x1d0d1f0 call 0x1871659ec 
0x1d0d1f5 mov dword ptr [rax + 0x20], 0x80 
0x1d0d1fc mov qword ptr [rax + 0x28], 0 
0x1d0d204 mov qword ptr [rax], rdi 
0x1d0d207 mov qword ptr [rax + 8], rdi 
0x1d0d20b mov qword ptr [rax + 0x10], rdi 
0x1d0d20f mov word ptr [rax + 0x18], 0 
0x1d0d215 mov qword ptr [rbp + 0x3e0], rbx 
0x1d0d21c mov qword ptr [rbp + 0x3e8], rsi 
0x1d0d223 lea rdx, [rbp + 0x3e0] 
0x1d0d22a mov rcx, r15 
0x1d0d22d mov r8, rax 
0x1d0d230 call 0x18000d5f0 
0x1d0d235 mov rcx, qword ptr [rax + 0x28] 
0x1d0d239 mov eax, dword ptr [rip + 0x95c9239] ; 0xb2d6478 
0x1d0d23f mov dword ptr [rbp + 0x340], eax 
0x1d0d245 mov rax, qword ptr [rip + 0x95c9230] ; 0xb2d647c 
0x1d0d24c mov qword ptr [rbp + 0x344], rax 
0x1d0d253 movzx eax, word ptr [rip + 0x95c922a] ; 0xb2d6484 
0x1d0d25a mov word ptr [rbp + 0x34c], ax 
0x1d0d261 lea rdx, [rbp + 0x340] 
0x1d0d268 call 0x184166370 
0x1d0d26d nop  
0x1d0d26e add rsp, 0x478 
0x1d0d275 pop rbx 
0x1d0d276 pop rdi 
0x1d0d277 pop rsi 
0x1d0d278 pop r12 
0x1d0d27a pop r13 
0x1d0d27c pop r14 
0x1d0d27e pop r15 
0x1d0d280 pop rbp 
0x1d0d281 ret  
0x1d0d282 mov rdi, qword ptr [r15] 
0x1d0d285 mov rbx, qword ptr [rdi + 8] 
0x1d0d289 cmp byte ptr [rbx + 0x19], 0 
0x1d0d28d je 0x181d0d364 
0x1d0d293 movabs r15, 0xaaaaaaaa00000000 
0x1d0d29d mov rax, rdi 
0x1d0d2a0 cmp byte ptr [rax + 0x19], 0 
0x1d0d2a4 jne 0x181d0d3b6 
0x1d0d2aa jmp 0x181d0d3b0 
0x1d0d2af mov rdi, qword ptr [r15] 
0x1d0d2b2 mov rbx, qword ptr [rdi + 8] 
0x1d0d2b6 cmp byte ptr [rbx + 0x19], 0 
0x1d0d2ba je 0x181d0d52c 
0x1d0d2c0 movabs r15, 0xaaaaaaaa00000000 
0x1d0d2ca mov rax, rdi 
0x1d0d2cd cmp byte ptr [rax + 0x19], 0 
0x1d0d2d1 jne 0x181d0d578 
0x1d0d2d7 jmp 0x181d0d572 
0x1d0d2dc mov rdi, qword ptr [r15] 
0x1d0d2df mov rbx, qword ptr [rdi + 8] 
0x1d0d2e3 cmp byte ptr [rbx + 0x19], 0 
0x1d0d2e7 je 0x181d0d6ee 
0x1d0d2ed movabs r15, 0xaaaaaaaa00000000 
0x1d0d2f7 mov rax, rdi 
0x1d0d2fa cmp byte ptr [rax + 0x19], 0 
0x1d0d2fe jne 0x181d0d748 
0x1d0d304 jmp 0x181d0d742 
0x1d0d309 mov rdi, qword ptr [r15] 
0x1d0d30c mov rbx, qword ptr [rdi + 8] 
0x1d0d310 cmp byte ptr [rbx + 0x19], 0 
0x1d0d314 je 0x181d0d8be 
0x1d0d31a movabs r15, 0xaaaaaaaa00000000 
0x1d0d324 mov rax, rdi 
0x1d0d327 cmp byte ptr [rax + 0x19], 0 
0x1d0d32b jne 0x181d0d918 
0x1d0d331 jmp 0x181d0d912 
0x1d0d336 mov rdi, qword ptr [r15] 
0x1d0d339 mov r14, qword ptr [rdi + 8] 
0x1d0d33d cmp byte ptr [r14 + 0x19], 0 
0x1d0d342 je 0x181d0da8e 
0x1d0d348 movabs r15, 0xaaaaaaaa00000000 
0x1d0d352 mov rax, rdi 
0x1d0d355 cmp byte ptr [rax + 0x19], 0 
0x1d0d359 jne 0x181d0daf0 
0x1d0d35f jmp 0x181d0dae7 
0x1d0d364 mov rax, rdi 
0x1d0d367 nop word ptr [rax + rax] 
0x1d0d370 mov rcx, rbx 
0x1d0d373 mov edx, dword ptr [rbx + 0x20] 
0x1d0d376 xor r8d, r8d 
0x1d0d379 test edx, edx 
0x1d0d37b setle r8b 
0x1d0d37f cmovg rax, rbx 
0x1d0d383 shl r8d, 4 
0x1d0d387 mov rbx, qword ptr [rbx + r8] 
0x1d0d38b cmp byte ptr [rbx + 0x19], 0 
0x1d0d38f je 0x181d0d370 
0x1d0d391 xor r8d, r8d 
0x1d0d394 test edx, edx 
0x1d0d396 setg r8b 
0x1d0d39a movabs r15, 0xaaaaaaaa00000000 
0x1d0d3a4 or r15, r8 
0x1d0d3a7 mov rbx, rcx 
0x1d0d3aa cmp byte ptr [rax + 0x19], 0 
0x1d0d3ae jne 0x181d0d3b6 
0x1d0d3b0 cmp dword ptr [rax + 0x20], 2 
0x1d0d3b4 jl 0x181d0d418 
0x1d0d3b6 cmp qword ptr [r13 + 0x240], r12 
0x1d0d3bd je 0x181d0dc68 
0x1d0d3c3 mov ecx, 0x30 
0x1d0d3c8 call 0x1871659ec 
0x1d0d3cd mov dword ptr [rax + 0x20], 1 
0x1d0d3d4 mov qword ptr [rax + 0x28], 0 
0x1d0d3dc mov qword ptr [rax], rdi 
0x1d0d3df mov qword ptr [rax + 8], rdi 
0x1d0d3e3 mov qword ptr [rax + 0x10], rdi 
0x1d0d3e7 mov word ptr [rax + 0x18], 0 
0x1d0d3ed mov qword ptr [rbp + 0x3e0], rbx 
0x1d0d3f4 mov qword ptr [rbp + 0x3e8], r15 
0x1d0d3fb lea rdx, [rbp + 0x3e0] 
0x1d0d402 mov rcx, qword ptr [rbp + 0x3d8] 
0x1d0d409 mov r8, rax 
0x1d0d40c call 0x18000d5f0 
0x1d0d411 mov r14, qword ptr [rip + 0x98e6358] ; 0xb5f3770 
0x1d0d418 mov rdi, qword ptr [r14 + 8] 
0x1d0d41c cmp byte ptr [rdi + 0x19], 0 
0x1d0d420 je 0x181d0d43b 
0x1d0d422 movabs r15, 0xaaaaaaaa00000000 
0x1d0d42c mov rcx, r14 
0x1d0d42f mov rbx, qword ptr [rax + 0x28] 
0x1d0d433 cmp byte ptr [rcx + 0x19], 0 
0x1d0d437 jne 0x181d0d48d 
0x1d0d439 jmp 0x181d0d487 
0x1d0d43b mov rcx, r14 
0x1d0d43e nop  
0x1d0d440 mov rdx, rdi 
0x1d0d443 mov r8d, dword ptr [rdi + 0x1c] 
0x1d0d447 xor r9d, r9d 
0x1d0d44a test r8d, r8d 
0x1d0d44d setle r9b 
0x1d0d451 cmovg rcx, rdi 
0x1d0d455 shl r9d, 4 
0x1d0d459 mov rdi, qword ptr [rdi + r9] 
0x1d0d45d cmp byte ptr [rdi + 0x19], 0 
0x1d0d461 je 0x181d0d440 
0x1d0d463 xor r9d, r9d 
0x1d0d466 test r8d, r8d 
0x1d0d469 setg r9b 
0x1d0d46d movabs r15, 0xaaaaaaaa00000000 
0x1d0d477 or r15, r9 
0x1d0d47a mov rdi, rdx 
0x1d0d47d mov rbx, qword ptr [rax + 0x28] 
0x1d0d481 cmp byte ptr [rcx + 0x19], 0 
0x1d0d485 jne 0x181d0d48d 
0x1d0d487 cmp dword ptr [rcx + 0x1c], 2 
0x1d0d48b jl 0x181d0d4f2 
0x1d0d48d cmp qword ptr [rip + 0x98e62e4], r12 ; 0xb5f3778 
0x1d0d494 je 0x181d0dc68 
0x1d0d49a mov ecx, 0x30 
0x1d0d49f call 0x1871659ec 
0x1d0d4a4 mov qword ptr [rax + 0x1c], 1 
0x1d0d4ac mov word ptr [rax + 0x24], 0xffff 
0x1d0d4b2 mov qword ptr [rax + 0x26], 0 
0x1d0d4ba mov qword ptr [rax], r14 
0x1d0d4bd mov qword ptr [rax + 8], r14 
0x1d0d4c1 mov qword ptr [rax + 0x10], r14 
0x1d0d4c5 mov word ptr [rax + 0x18], 0 
0x1d0d4cb mov qword ptr [rbp + 0x3e0], rdi 
0x1d0d4d2 mov qword ptr [rbp + 0x3e8], r15 
0x1d0d4d9 lea rcx, [rip + 0x98e6290] ; 0xb5f3770 
0x1d0d4e0 lea rdx, [rbp + 0x3e0] 
0x1d0d4e7 mov r8, rax 
0x1d0d4ea call 0x18000d5f0 
0x1d0d4ef mov rcx, rax 
0x1d0d4f2 mov eax, dword ptr [rcx + 0x20] 
0x1d0d4f5 mov dword ptr [rbp + 0x2b0], eax 
0x1d0d4fb mov rax, qword ptr [rcx + 0x24] 
0x1d0d4ff mov qword ptr [rbp + 0x2b4], rax 
0x1d0d506 movzx eax, word ptr [rcx + 0x2c] 
0x1d0d50a mov word ptr [rbp + 0x2bc], ax 
0x1d0d511 lea rdx, [rbp + 0x2b0] 
0x1d0d518 mov rcx, rbx 
0x1d0d51b call 0x184166370 
0x1d0d520 mov r15, qword ptr [rbp + 0x3d8] 
0x1d0d527 jmp 0x181d0cd55 
0x1d0d52c mov rax, rdi 
0x1d0d52f nop  
0x1d0d530 mov rcx, rbx 
0x1d0d533 mov edx, dword ptr [rbx + 0x20] 
0x1d0d536 xor r8d, r8d 
0x1d0d539 cmp edx, 2 
0x1d0d53c setl r8b 
0x1d0d540 cmovge rax, rbx 
0x1d0d544 shl r8d, 4 
0x1d0d548 mov rbx, qword ptr [rbx + r8] 
0x1d0d54c cmp byte ptr [rbx + 0x19], 0 
0x1d0d550 je 0x181d0d530 
0x1d0d552 xor r8d, r8d 
0x1d0d555 cmp edx, 2 
0x1d0d558 setge r8b 
0x1d0d55c movabs r15, 0xaaaaaaaa00000000 
0x1d0d566 or r15, r8 
0x1d0d569 mov rbx, rcx 
0x1d0d56c cmp byte ptr [rax + 0x19], 0 
0x1d0d570 jne 0x181d0d578 
0x1d0d572 cmp dword ptr [rax + 0x20], 3 
0x1d0d576 jl 0x181d0d5da 
0x1d0d578 cmp qword ptr [r13 + 0x240], r12 
0x1d0d57f je 0x181d0dc68 
0x1d0d585 mov ecx, 0x30 
0x1d0d58a call 0x1871659ec 
0x1d0d58f mov dword ptr [rax + 0x20], 2 
0x1d0d596 mov qword ptr [rax + 0x28], 0 
0x1d0d59e mov qword ptr [rax], rdi 
0x1d0d5a1 mov qword ptr [rax + 8], rdi 
0x1d0d5a5 mov qword ptr [rax + 0x10], rdi 
0x1d0d5a9 mov word ptr [rax + 0x18], 0 
0x1d0d5af mov qword ptr [rbp + 0x3e0], rbx 
0x1d0d5b6 mov qword ptr [rbp + 0x3e8], r15 
0x1d0d5bd lea rdx, [rbp + 0x3e0] 
0x1d0d5c4 mov rcx, qword ptr [rbp + 0x3d8] 
0x1d0d5cb mov r8, rax 
0x1d0d5ce call 0x18000d5f0 
0x1d0d5d3 mov r14, qword ptr [rip + 0x98e6196] ; 0xb5f3770 
0x1d0d5da mov rdi, qword ptr [r14 + 8] 
0x1d0d5de cmp byte ptr [rdi + 0x19], 0 
0x1d0d5e2 je 0x181d0d5fd 
0x1d0d5e4 movabs r15, 0xaaaaaaaa00000000 
0x1d0d5ee mov rcx, r14 
0x1d0d5f1 mov rbx, qword ptr [rax + 0x28] 
0x1d0d5f5 cmp byte ptr [rcx + 0x19], 0 
0x1d0d5f9 jne 0x181d0d64f 
0x1d0d5fb jmp 0x181d0d649 
0x1d0d5fd mov rcx, r14 
0x1d0d600 mov rdx, rdi 
0x1d0d603 mov r8d, dword ptr [rdi + 0x1c] 
0x1d0d607 xor r9d, r9d 
0x1d0d60a cmp r8d, 2 
0x1d0d60e setl r9b 
0x1d0d612 cmovge rcx, rdi 
0x1d0d616 shl r9d, 4 
0x1d0d61a mov rdi, qword ptr [rdi + r9] 
0x1d0d61e cmp byte ptr [rdi + 0x19], 0 
0x1d0d622 je 0x181d0d600 
0x1d0d624 xor r9d, r9d 
0x1d0d627 cmp r8d, 2 
0x1d0d62b setge r9b 
0x1d0d62f movabs r15, 0xaaaaaaaa00000000 
0x1d0d639 or r15, r9 
0x1d0d63c mov rdi, rdx 
0x1d0d63f mov rbx, qword ptr [rax + 0x28] 
0x1d0d643 cmp byte ptr [rcx + 0x19], 0 
0x1d0d647 jne 0x181d0d64f 
0x1d0d649 cmp dword ptr [rcx + 0x1c], 3 
0x1d0d64d jl 0x181d0d6b4 
0x1d0d64f cmp qword ptr [rip + 0x98e6122], r12 ; 0xb5f3778 
0x1d0d656 je 0x181d0dc68 
0x1d0d65c mov ecx, 0x30 
0x1d0d661 call 0x1871659ec 
0x1d0d666 mov qword ptr [rax + 0x1c], 2 
0x1d0d66e mov word ptr [rax + 0x24], 0xffff 
0x1d0d674 mov qword ptr [rax + 0x26], 0 
0x1d0d67c mov qword ptr [rax], r14 
0x1d0d67f mov qword ptr [rax + 8], r14 
0x1d0d683 mov qword ptr [rax + 0x10], r14 
0x1d0d687 mov word ptr [rax + 0x18], 0 
0x1d0d68d mov qword ptr [rbp + 0x3e0], rdi 
0x1d0d694 mov qword ptr [rbp + 0x3e8], r15 
0x1d0d69b lea rcx, [rip + 0x98e60ce] ; 0xb5f3770 
0x1d0d6a2 lea rdx, [rbp + 0x3e0] 
0x1d0d6a9 mov r8, rax 
0x1d0d6ac call 0x18000d5f0 
0x1d0d6b1 mov rcx, rax 
0x1d0d6b4 mov eax, dword ptr [rcx + 0x20] 
0x1d0d6b7 mov dword ptr [rbp + 0x2d0], eax 
0x1d0d6bd mov rax, qword ptr [rcx + 0x24] 
0x1d0d6c1 mov qword ptr [rbp + 0x2d4], rax 
0x1d0d6c8 movzx eax, word ptr [rcx + 0x2c] 
0x1d0d6cc mov word ptr [rbp + 0x2dc], ax 
0x1d0d6d3 lea rdx, [rbp + 0x2d0] 
0x1d0d6da mov rcx, rbx 
0x1d0d6dd call 0x184166370 
0x1d0d6e2 mov r15, qword ptr [rbp + 0x3d8] 
0x1d0d6e9 jmp 0x181d0ce97 
0x1d0d6ee mov rax, rdi 
0x1d0d6f1 nop word ptr cs:[rax + rax] 
0x1d0d700 mov rcx, rbx 
0x1d0d703 mov edx, dword ptr [rbx + 0x20] 
0x1d0d706 xor r8d, r8d 
0x1d0d709 cmp edx, 4 
0x1d0d70c setl r8b 
0x1d0d710 cmovge rax, rbx 
0x1d0d714 shl r8d, 4 
0x1d0d718 mov rbx, qword ptr [rbx + r8] 
0x1d0d71c cmp byte ptr [rbx + 0x19], 0 
0x1d0d720 je 0x181d0d700 
0x1d0d722 xor r8d, r8d 
0x1d0d725 cmp edx, 4 
0x1d0d728 setge r8b 
0x1d0d72c movabs r15, 0xaaaaaaaa00000000 
0x1d0d736 or r15, r8 
0x1d0d739 mov rbx, rcx 
0x1d0d73c cmp byte ptr [rax + 0x19], 0 
0x1d0d740 jne 0x181d0d748 
0x1d0d742 cmp dword ptr [rax + 0x20], 5 
0x1d0d746 jl 0x181d0d7aa 
0x1d0d748 cmp qword ptr [r13 + 0x240], r12 
0x1d0d74f je 0x181d0dc68 
0x1d0d755 mov ecx, 0x30 
0x1d0d75a call 0x1871659ec 
0x1d0d75f mov dword ptr [rax + 0x20], 4 
0x1d0d766 mov qword ptr [rax + 0x28], 0 
0x1d0d76e mov qword ptr [rax], rdi 
0x1d0d771 mov qword ptr [rax + 8], rdi 
0x1d0d775 mov qword ptr [rax + 0x10], rdi 
0x1d0d779 mov word ptr [rax + 0x18], 0 
0x1d0d77f mov qword ptr [rbp + 0x3e0], rbx 
0x1d0d786 mov qword ptr [rbp + 0x3e8], r15 
0x1d0d78d lea rdx, [rbp + 0x3e0] 
0x1d0d794 mov rcx, qword ptr [rbp + 0x3d8] 
0x1d0d79b mov r8, rax 
0x1d0d79e call 0x18000d5f0 
0x1d0d7a3 mov r14, qword ptr [rip + 0x98e5fc6] ; 0xb5f3770 
0x1d0d7aa mov rdi, qword ptr [r14 + 8] 
0x1d0d7ae cmp byte ptr [rdi + 0x19], 0 
0x1d0d7b2 je 0x181d0d7cd 
0x1d0d7b4 movabs r15, 0xaaaaaaaa00000000 
0x1d0d7be mov rcx, r14 
0x1d0d7c1 mov rbx, qword ptr [rax + 0x28] 
0x1d0d7c5 cmp byte ptr [rcx + 0x19], 0 
0x1d0d7c9 jne 0x181d0d81f 
0x1d0d7cb jmp 0x181d0d819 
0x1d0d7cd mov rcx, r14 
0x1d0d7d0 mov rdx, rdi 
0x1d0d7d3 mov r8d, dword ptr [rdi + 0x1c] 
0x1d0d7d7 xor r9d, r9d 
0x1d0d7da cmp r8d, 4 
0x1d0d7de setl r9b 
0x1d0d7e2 cmovge rcx, rdi 
0x1d0d7e6 shl r9d, 4 
0x1d0d7ea mov rdi, qword ptr [rdi + r9] 
0x1d0d7ee cmp byte ptr [rdi + 0x19], 0 
0x1d0d7f2 je 0x181d0d7d0 
0x1d0d7f4 xor r9d, r9d 
0x1d0d7f7 cmp r8d, 4 
0x1d0d7fb setge r9b 
0x1d0d7ff movabs r15, 0xaaaaaaaa00000000 
0x1d0d809 or r15, r9 
0x1d0d80c mov rdi, rdx 
0x1d0d80f mov rbx, qword ptr [rax + 0x28] 
0x1d0d813 cmp byte ptr [rcx + 0x19], 0 
0x1d0d817 jne 0x181d0d81f 
0x1d0d819 cmp dword ptr [rcx + 0x1c], 5 
0x1d0d81d jl 0x181d0d884 
0x1d0d81f cmp qword ptr [rip + 0x98e5f52], r12 ; 0xb5f3778 
0x1d0d826 je 0x181d0dc68 
0x1d0d82c mov ecx, 0x30 
0x1d0d831 call 0x1871659ec 
0x1d0d836 mov qword ptr [rax + 0x1c], 4 
0x1d0d83e mov word ptr [rax + 0x24], 0xffff 
0x1d0d844 mov qword ptr [rax + 0x26], 0 
0x1d0d84c mov qword ptr [rax], r14 
0x1d0d84f mov qword ptr [rax + 8], r14 
0x1d0d853 mov qword ptr [rax + 0x10], r14 
0x1d0d857 mov word ptr [rax + 0x18], 0 
0x1d0d85d mov qword ptr [rbp + 0x3e0], rdi 
0x1d0d864 mov qword ptr [rbp + 0x3e8], r15 
0x1d0d86b lea rcx, [rip + 0x98e5efe] ; 0xb5f3770 
0x1d0d872 lea rdx, [rbp + 0x3e0] 
0x1d0d879 mov r8, rax 
0x1d0d87c call 0x18000d5f0 
0x1d0d881 mov rcx, rax 
0x1d0d884 mov eax, dword ptr [rcx + 0x20] 
0x1d0d887 mov dword ptr [rbp + 0x2f0], eax 
0x1d0d88d mov rax, qword ptr [rcx + 0x24] 
0x1d0d891 mov qword ptr [rbp + 0x2f4], rax 
0x1d0d898 movzx eax, word ptr [rcx + 0x2c] 
0x1d0d89c mov word ptr [rbp + 0x2fc], ax 
0x1d0d8a3 lea rdx, [rbp + 0x2f0] 
0x1d0d8aa mov rcx, rbx 
0x1d0d8ad call 0x184166370 
0x1d0d8b2 mov r15, qword ptr [rbp + 0x3d8] 
0x1d0d8b9 jmp 0x181d0cfd7 
0x1d0d8be mov rax, rdi 
0x1d0d8c1 nop word ptr cs:[rax + rax] 
0x1d0d8d0 mov rcx, rbx 
0x1d0d8d3 mov edx, dword ptr [rbx + 0x20] 
0x1d0d8d6 xor r8d, r8d 
0x1d0d8d9 cmp edx, 0x10 
0x1d0d8dc setl r8b 
0x1d0d8e0 cmovge rax, rbx 
0x1d0d8e4 shl r8d, 4 
0x1d0d8e8 mov rbx, qword ptr [rbx + r8] 
0x1d0d8ec cmp byte ptr [rbx + 0x19], 0 
0x1d0d8f0 je 0x181d0d8d0 
0x1d0d8f2 xor r8d, r8d 
0x1d0d8f5 cmp edx, 0x10 
0x1d0d8f8 setge r8b 
0x1d0d8fc movabs r15, 0xaaaaaaaa00000000 
0x1d0d906 or r15, r8 
0x1d0d909 mov rbx, rcx 
0x1d0d90c cmp byte ptr [rax + 0x19], 0 
0x1d0d910 jne 0x181d0d918 
0x1d0d912 cmp dword ptr [rax + 0x20], 0x11 
0x1d0d916 jl 0x181d0d97a 
0x1d0d918 cmp qword ptr [r13 + 0x240], r12 
0x1d0d91f je 0x181d0dc68 
0x1d0d925 mov ecx, 0x30 
0x1d0d92a call 0x1871659ec 
0x1d0d92f mov dword ptr [rax + 0x20], 0x10 
0x1d0d936 mov qword ptr [rax + 0x28], 0 
0x1d0d93e mov qword ptr [rax], rdi 
0x1d0d941 mov qword ptr [rax + 8], rdi 
0x1d0d945 mov qword ptr [rax + 0x10], rdi 
0x1d0d949 mov word ptr [rax + 0x18], 0 
0x1d0d94f mov qword ptr [rbp + 0x3e0], rbx 
0x1d0d956 mov qword ptr [rbp + 0x3e8], r15 
0x1d0d95d lea rdx, [rbp + 0x3e0] 
0x1d0d964 mov rcx, qword ptr [rbp + 0x3d8] 
0x1d0d96b mov r8, rax 
0x1d0d96e call 0x18000d5f0 
0x1d0d973 mov r14, qword ptr [rip + 0x98e5df6] ; 0xb5f3770 
0x1d0d97a mov rdi, qword ptr [r14 + 8] 
0x1d0d97e cmp byte ptr [rdi + 0x19], 0 
0x1d0d982 je 0x181d0d99d 
0x1d0d984 movabs r15, 0xaaaaaaaa00000000 
0x1d0d98e mov rcx, r14 
0x1d0d991 mov rbx, qword ptr [rax + 0x28] 
0x1d0d995 cmp byte ptr [rcx + 0x19], 0 
0x1d0d999 jne 0x181d0d9ef 
0x1d0d99b jmp 0x181d0d9e9 
0x1d0d99d mov rcx, r14 
0x1d0d9a0 mov rdx, rdi 
0x1d0d9a3 mov r8d, dword ptr [rdi + 0x1c] 
0x1d0d9a7 xor r9d, r9d 
0x1d0d9aa cmp r8d, 0x10 
0x1d0d9ae setl r9b 
0x1d0d9b2 cmovge rcx, rdi 
0x1d0d9b6 shl r9d, 4 
0x1d0d9ba mov rdi, qword ptr [rdi + r9] 
0x1d0d9be cmp byte ptr [rdi + 0x19], 0 
0x1d0d9c2 je 0x181d0d9a0 
0x1d0d9c4 xor r9d, r9d 
0x1d0d9c7 cmp r8d, 0x10 
0x1d0d9cb setge r9b 
0x1d0d9cf movabs r15, 0xaaaaaaaa00000000 
0x1d0d9d9 or r15, r9 
0x1d0d9dc mov rdi, rdx 
0x1d0d9df mov rbx, qword ptr [rax + 0x28] 
0x1d0d9e3 cmp byte ptr [rcx + 0x19], 0 
0x1d0d9e7 jne 0x181d0d9ef 
0x1d0d9e9 cmp dword ptr [rcx + 0x1c], 0x11 
0x1d0d9ed jl 0x181d0da54 
0x1d0d9ef cmp qword ptr [rip + 0x98e5d82], r12 ; 0xb5f3778 
0x1d0d9f6 je 0x181d0dc68 
0x1d0d9fc mov ecx, 0x30 
0x1d0da01 call 0x1871659ec 
0x1d0da06 mov qword ptr [rax + 0x1c], 0x10 
0x1d0da0e mov word ptr [rax + 0x24], 0xffff 
0x1d0da14 mov qword ptr [rax + 0x26], 0 
0x1d0da1c mov qword ptr [rax], r14 
0x1d0da1f mov qword ptr [rax + 8], r14 
0x1d0da23 mov qword ptr [rax + 0x10], r14 
0x1d0da27 mov word ptr [rax + 0x18], 0 
0x1d0da2d mov qword ptr [rbp + 0x3e0], rdi 
0x1d0da34 mov qword ptr [rbp + 0x3e8], r15 
0x1d0da3b lea rcx, [rip + 0x98e5d2e] ; 0xb5f3770 
0x1d0da42 lea rdx, [rbp + 0x3e0] 
0x1d0da49 mov r8, rax 
0x1d0da4c call 0x18000d5f0 
0x1d0da51 mov rcx, rax 
0x1d0da54 mov eax, dword ptr [rcx + 0x20] 
0x1d0da57 mov dword ptr [rbp + 0x310], eax 
0x1d0da5d mov rax, qword ptr [rcx + 0x24] 
0x1d0da61 mov qword ptr [rbp + 0x314], rax 
0x1d0da68 movzx eax, word ptr [rcx + 0x2c] 
0x1d0da6c mov word ptr [rbp + 0x31c], ax 
0x1d0da73 lea rdx, [rbp + 0x310] 
0x1d0da7a mov rcx, rbx 
0x1d0da7d call 0x184166370 
0x1d0da82 mov r15, qword ptr [rbp + 0x3d8] 
0x1d0da89 jmp 0x181d0d117 
0x1d0da8e mov rax, rdi 
0x1d0da91 nop word ptr cs:[rax + rax] 
0x1d0daa0 mov rcx, r14 
0x1d0daa3 mov edx, dword ptr [r14 + 0x20] 
0x1d0daa7 xor r8d, r8d 
0x1d0daaa cmp edx, 0x80 
0x1d0dab0 setl r8b 
0x1d0dab4 cmovge rax, r14 
0x1d0dab8 shl r8d, 4 
0x1d0dabc mov r14, qword ptr [r14 + r8] 
0x1d0dac0 cmp byte ptr [r14 + 0x19], 0 
0x1d0dac5 je 0x181d0daa0 
0x1d0dac7 xor r8d, r8d 
0x1d0daca cmp edx, 0x7f 
0x1d0dacd setg r8b 
0x1d0dad1 movabs r15, 0xaaaaaaaa00000000 
0x1d0dadb or r15, r8 
0x1d0dade mov r14, rcx 
0x1d0dae1 cmp byte ptr [rax + 0x19], 0 
0x1d0dae5 jne 0x181d0daf0 
0x1d0dae7 cmp dword ptr [rax + 0x20], 0x81 
0x1d0daee jl 0x181d0db52 
0x1d0daf0 cmp qword ptr [r13 + 0x240], r12 
0x1d0daf7 je 0x181d0dc68 
0x1d0dafd mov ecx, 0x30 
0x1d0db02 call 0x1871659ec 
0x1d0db07 mov dword ptr [rax + 0x20], 0x80 
0x1d0db0e mov qword ptr [rax + 0x28], 0 
0x1d0db16 mov qword ptr [rax], rdi 
0x1d0db19 mov qword ptr [rax + 8], rdi 
0x1d0db1d mov qword ptr [rax + 0x10], rdi 
0x1d0db21 mov word ptr [rax + 0x18], 0 
0x1d0db27 mov qword ptr [rbp + 0x3e0], r14 
0x1d0db2e mov qword ptr [rbp + 0x3e8], r15 
0x1d0db35 lea rdx, [rbp + 0x3e0] 
0x1d0db3c mov rcx, qword ptr [rbp + 0x3d8] 
0x1d0db43 mov r8, rax 
0x1d0db46 call 0x18000d5f0 
0x1d0db4b mov rbx, qword ptr [rip + 0x98e5c1e] ; 0xb5f3770 
0x1d0db52 mov rdi, qword ptr [rbx + 8] 
0x1d0db56 cmp byte ptr [rdi + 0x19], 0 
0x1d0db5a je 0x181d0db75 
0x1d0db5c movabs r14, 0xaaaaaaaa00000000 
0x1d0db66 mov rcx, rbx 
0x1d0db69 mov rsi, qword ptr [rax + 0x28] 
0x1d0db6d cmp byte ptr [rcx + 0x19], 0 
0x1d0db71 jne 0x181d0dbd5 
0x1d0db73 jmp 0x181d0dbcc 
0x1d0db75 mov rcx, rbx 
0x1d0db78 nop dword ptr [rax + rax] 
0x1d0db80 mov rdx, rdi 
0x1d0db83 mov r8d, dword ptr [rdi + 0x1c] 
0x1d0db87 xor r9d, r9d 
0x1d0db8a cmp r8d, 0x80 
0x1d0db91 setl r9b 
0x1d0db95 cmovge rcx, rdi 
0x1d0db99 shl r9d, 4 
0x1d0db9d mov rdi, qword ptr [rdi + r9] 
0x1d0dba1 cmp byte ptr [rdi + 0x19], 0 
0x1d0dba5 je 0x181d0db80 
0x1d0dba7 xor r9d, r9d 
0x1d0dbaa cmp r8d, 0x7f 
0x1d0dbae setg r9b 
0x1d0dbb2 movabs r14, 0xaaaaaaaa00000000 
0x1d0dbbc or r14, r9 
0x1d0dbbf mov rdi, rdx 
0x1d0dbc2 mov rsi, qword ptr [rax + 0x28] 
0x1d0dbc6 cmp byte ptr [rcx + 0x19], 0 
0x1d0dbca jne 0x181d0dbd5 
0x1d0dbcc cmp dword ptr [rcx + 0x1c], 0x81 
0x1d0dbd3 jl 0x181d0dc3a 
0x1d0dbd5 cmp qword ptr [rip + 0x98e5b9c], r12 ; 0xb5f3778 
0x1d0dbdc je 0x181d0dc68 
0x1d0dbe2 mov ecx, 0x30 
0x1d0dbe7 call 0x1871659ec 
0x1d0dbec mov qword ptr [rax + 0x1c], 0x80 
0x1d0dbf4 mov word ptr [rax + 0x24], 0xffff 
0x1d0dbfa mov qword ptr [rax + 0x26], 0 
0x1d0dc02 mov qword ptr [rax], rbx 
0x1d0dc05 mov qword ptr [rax + 8], rbx 
0x1d0dc09 mov qword ptr [rax + 0x10], rbx 
0x1d0dc0d mov word ptr [rax + 0x18], 0 
0x1d0dc13 mov qword ptr [rbp + 0x3e0], rdi 
0x1d0dc1a mov qword ptr [rbp + 0x3e8], r14 
0x1d0dc21 lea rcx, [rip + 0x98e5b48] ; 0xb5f3770 
0x1d0dc28 lea rdx, [rbp + 0x3e0] 
0x1d0dc2f mov r8, rax 
0x1d0dc32 call 0x18000d5f0 
0x1d0dc37 mov rcx, rax 
0x1d0dc3a mov eax, dword ptr [rcx + 0x20] 
0x1d0dc3d mov dword ptr [rbp + 0x330], eax 
0x1d0dc43 mov rax, qword ptr [rcx + 0x24] 
0x1d0dc47 mov qword ptr [rbp + 0x334], rax 
0x1d0dc4e movzx eax, word ptr [rcx + 0x2c] 
0x1d0dc52 mov word ptr [rbp + 0x33c], ax 
0x1d0dc59 lea rdx, [rbp + 0x330] 
0x1d0dc60 mov rcx, rsi 
0x1d0dc63 jmp 0x181d0d268 
0x1d0dc68 call 0x18000d880 
0x1d0dc6d int3  
