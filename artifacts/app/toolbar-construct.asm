FUNCTION 0x1d52d80 0x1d55c1e size 11934
0x1d52d80 push rbp 
0x1d52d81 push r15 
0x1d52d83 push r14 
0x1d52d85 push r13 
0x1d52d87 push r12 
0x1d52d89 push rsi 
0x1d52d8a push rdi 
0x1d52d8b push rbx 
0x1d52d8c sub rsp, 0x468 
0x1d52d93 lea rbp, [rsp + 0x80] 
0x1d52d9b mov qword ptr [rbp + 0x3e0], 0xfffffffffffffffe 
0x1d52da6 mov r15, rcx 
0x1d52da9 mov rax, qword ptr [rcx + 8] 
0x1d52dad mov rax, qword ptr [rax + 0x10] 
0x1d52db1 mov qword ptr [rbp + 0x398], rax 
0x1d52db8 mov rax, qword ptr [rip + 0x767b351] ; 0x93ce110 
0x1d52dbf mov ebx, dword ptr [rax + 0x28] 
0x1d52dc2 mov r14d, dword ptr [rax + 0x44] 
0x1d52dc6 mov edi, dword ptr [rcx + 0x288] 
0x1d52dcc xor r12d, r12d 
0x1d52dcf cmp edi, 1 
0x1d52dd2 setne r12b 
0x1d52dd6 shl r12d, 3 
0x1d52dda mov rax, qword ptr [rip + 0x7a96f17] ; 0x97e9cf8 
0x1d52de1 mov r13, qword ptr [rax] 
0x1d52de4 lea rsi, [rax + 0xc] 
0x1d52de8 mov ecx, dword ptr [rax + 0x1c] 
0x1d52deb mov dword ptr [rbp + 0x380], ecx 
0x1d52df1 movups xmm0, xmmword ptr [rax + 0xc] 
0x1d52df5 movaps xmmword ptr [rbp + 0x370], xmm0 
0x1d52dfc mov ecx, 0x310 
0x1d52e01 call 0x18754641c 
0x1d52e06 cmp edi, 2 
0x1d52e09 mov qword ptr [rbp + 0x390], r15 
0x1d52e10 mov qword ptr [rbp + 0x388], r13 
0x1d52e17 mov dword ptr [rbp + 0x3bc], r14d 
0x1d52e1e mov dword ptr [rbp + 0x3a0], ebx 
0x1d52e24 mov qword ptr [rbp + 0x3c8], rax 
0x1d52e2b jne 0x181d52eef 
0x1d52e31 mov qword ptr [rbp - 0x28], r13 
0x1d52e35 mov dword ptr [rbp - 0x20], 4 
0x1d52e3c movups xmm0, xmmword ptr [rsi] 
0x1d52e3f movups xmmword ptr [rbp - 0x1c], xmm0 
0x1d52e43 mov ecx, dword ptr [rsi + 0x10] 
0x1d52e46 mov dword ptr [rbp - 0xc], ecx 
0x1d52e49 movabs rdi, 0x2400000108 
0x1d52e53 mov qword ptr [rbp - 8], rdi 
0x1d52e57 mov dword ptr [rbp], ebx 
0x1d52e5a xorps xmm0, xmm0 
0x1d52e5d movups xmmword ptr [rbp + 4], xmm0 
0x1d52e61 movabs rbx, 0x800000000 
0x1d52e6b mov qword ptr [rbp + 0x14], rbx 
0x1d52e6f mov dword ptr [rbp + 0x1c], r14d 
0x1d52e73 mov byte ptr [rsp + 0x30], 0 
0x1d52e78 mov byte ptr [rsp + 0x28], 0 
0x1d52e7d mov dword ptr [rsp + 0x20], 2 
0x1d52e85 lea rdx, [rbp - 0x28] 
0x1d52e89 mov rcx, rax 
0x1d52e8c mov r8d, 5 
0x1d52e92 mov r9, qword ptr [rbp + 0x398] 
0x1d52e99 call 0x18427d6f0 
0x1d52e9e nop  
0x1d52e9f mov esi, r14d 
0x1d52ea2 mov r15, qword ptr [r15 + 0x270] 
0x1d52ea9 mov r13, qword ptr [r15 + 8] 
0x1d52ead cmp byte ptr [r13 + 0x19], 0 
0x1d52eb2 mov dword ptr [rbp + 0x3c0], r12d 
0x1d52eb9 mov r12, rbx 
0x1d52ebc je 0x181d52fb1 
0x1d52ec2 mov rbx, rdi 
0x1d52ec5 movabs r14, 0xaaaaaaaa00000000 
0x1d52ecf mov rax, r15 
0x1d52ed2 mov rcx, qword ptr [rbp + 0x390] 
0x1d52ed9 lea rdi, [rcx + 0x270] 
0x1d52ee0 cmp byte ptr [rax + 0x19], 0 
0x1d52ee4 jne 0x181d5301a 
0x1d52eea jmp 0x181d53014 
0x1d52eef mov qword ptr [rbp + 0x68], r13 
0x1d52ef3 mov dword ptr [rbp + 0x70], 4 
0x1d52efa movups xmm0, xmmword ptr [rsi] 
0x1d52efd movups xmmword ptr [rbp + 0x74], xmm0 
0x1d52f01 mov ecx, dword ptr [rsi + 0x10] 
0x1d52f04 mov dword ptr [rbp + 0x84], ecx 
0x1d52f0a movabs r13, 0x240000013a 
0x1d52f14 mov qword ptr [rbp + 0x88], r13 
0x1d52f1b mov dword ptr [rbp + 0x90], ebx 
0x1d52f21 xorps xmm0, xmm0 
0x1d52f24 movups xmmword ptr [rbp + 0x94], xmm0 
0x1d52f2b mov dword ptr [rbp + 0xa4], 0 
0x1d52f35 mov dword ptr [rbp + 0xa8], r12d 
0x1d52f3c mov dword ptr [rbp + 0xac], r14d 
0x1d52f43 mov dword ptr [rsp + 0x20], edi 
0x1d52f47 mov byte ptr [rsp + 0x30], 0 
0x1d52f4c mov byte ptr [rsp + 0x28], 0 
0x1d52f51 lea rdx, [rbp + 0x68] 
0x1d52f55 mov rcx, rax 
0x1d52f58 mov r8d, 0x14 
0x1d52f5e mov r9, qword ptr [rbp + 0x398] 
0x1d52f65 call 0x18427d6f0 
0x1d52f6a nop  
0x1d52f6b mov esi, r14d 
0x1d52f6e mov rbx, qword ptr [r15 + 0x270] 
0x1d52f75 mov r15, qword ptr [rbx + 8] 
0x1d52f79 cmp byte ptr [r15 + 0x19], 0 
0x1d52f7e je 0x181d53169 
0x1d52f84 mov r14, r13 
0x1d52f87 movabs r13, 0xaaaaaaaa00000000 
0x1d52f91 mov rax, rbx 
0x1d52f94 mov rcx, qword ptr [rbp + 0x390] 
0x1d52f9b lea rdi, [rcx + 0x270] 
0x1d52fa2 cmp byte ptr [rax + 0x19], 0 
0x1d52fa6 jne 0x181d531c6 
0x1d52fac jmp 0x181d531c0 
0x1d52fb1 mov rax, r15 
0x1d52fb4 nop word ptr cs:[rax + rax] 
0x1d52fc0 mov rcx, r13 
0x1d52fc3 mov edx, dword ptr [r13 + 0x20] 
0x1d52fc7 xor r8d, r8d 
0x1d52fca test edx, edx 
0x1d52fcc setle r8b 
0x1d52fd0 cmovg rax, r13 
0x1d52fd4 shl r8d, 4 
0x1d52fd8 mov r13, qword ptr [r13 + r8] 
0x1d52fdd cmp byte ptr [r13 + 0x19], 0 
0x1d52fe2 je 0x181d52fc0 
0x1d52fe4 mov rbx, rdi 
0x1d52fe7 xor r8d, r8d 
0x1d52fea test edx, edx 
0x1d52fec setg r8b 
0x1d52ff0 movabs r14, 0xaaaaaaaa00000000 
0x1d52ffa or r14, r8 
0x1d52ffd mov r13, rcx 
0x1d53000 mov rcx, qword ptr [rbp + 0x390] 
0x1d53007 lea rdi, [rcx + 0x270] 
0x1d5300e cmp byte ptr [rax + 0x19], 0 
0x1d53012 jne 0x181d5301a 
0x1d53014 cmp dword ptr [rax + 0x20], 2 
0x1d53018 jl 0x181d53082 
0x1d5301a movabs rax, 0x555555555555555 
0x1d53024 mov rcx, qword ptr [rbp + 0x390] 
0x1d5302b cmp qword ptr [rcx + 0x278], rax 
0x1d53032 je 0x181d55c18 
0x1d53038 mov ecx, 0x30 
0x1d5303d call 0x18754641c 
0x1d53042 mov dword ptr [rax + 0x20], 1 
0x1d53049 mov qword ptr [rax + 0x28], 0 
0x1d53051 mov qword ptr [rax], r15 
0x1d53054 mov qword ptr [rax + 8], r15 
0x1d53058 mov qword ptr [rax + 0x10], r15 
0x1d5305c mov word ptr [rax + 0x18], 0 
0x1d53062 mov qword ptr [rbp + 0x3d0], r13 
0x1d53069 mov qword ptr [rbp + 0x3d8], r14 
0x1d53070 lea rdx, [rbp + 0x3d0] 
0x1d53077 mov rcx, rdi 
0x1d5307a mov r8, rax 
0x1d5307d call 0x18000d560 
0x1d53082 mov rcx, qword ptr [rbp + 0x3c8] 
0x1d53089 mov qword ptr [rax + 0x28], rcx 
0x1d5308d mov ecx, 0x310 
0x1d53092 call 0x18754641c 
0x1d53097 mov r13, qword ptr [rbp + 0x390] 
0x1d5309e mov edx, dword ptr [r13 + 0x288] 
0x1d530a5 mov rcx, qword ptr [rbp + 0x388] 
0x1d530ac mov qword ptr [rbp + 0x20], rcx 
0x1d530b0 mov dword ptr [rbp + 0x28], 4 
0x1d530b7 mov ecx, dword ptr [rbp + 0x380] 
0x1d530bd mov dword ptr [rbp + 0x3c], ecx 
0x1d530c0 movaps xmm0, xmmword ptr [rbp + 0x370] 
0x1d530c7 movups xmmword ptr [rbp + 0x2c], xmm0 
0x1d530cb mov qword ptr [rbp + 0x40], rbx 
0x1d530cf mov ecx, dword ptr [rbp + 0x3a0] 
0x1d530d5 mov dword ptr [rbp + 0x48], ecx 
0x1d530d8 mov qword ptr [rbp + 0x5c], r12 
0x1d530dc xorps xmm0, xmm0 
0x1d530df movups xmmword ptr [rbp + 0x4c], xmm0 
0x1d530e3 mov dword ptr [rbp + 0x64], esi 
0x1d530e6 mov dword ptr [rsp + 0x20], edx 
0x1d530ea mov byte ptr [rsp + 0x30], 0 
0x1d530ef mov byte ptr [rsp + 0x28], 0 
0x1d530f4 lea rdx, [rbp + 0x20] 
0x1d530f8 mov qword ptr [rbp + 0x3c8], rax 
0x1d530ff mov rcx, rax 
0x1d53102 mov r8d, 5 
0x1d53108 mov r9, qword ptr [rbp + 0x398] 
0x1d5310f call 0x18427d6f0 
0x1d53114 nop  
0x1d53115 mov rbx, qword ptr [rdi] 
0x1d53118 mov r14, qword ptr [rbx + 8] 
0x1d5311c cmp byte ptr [r14 + 0x19], 0 
0x1d53121 movabs rsi, 0x555555555555555 
0x1d5312b mov r12d, dword ptr [rbp + 0x3c0] 
0x1d53132 jne 0x181d53301 
0x1d53138 mov rax, rbx 
0x1d5313b nop dword ptr [rax + rax] 
0x1d53140 mov rcx, r14 
0x1d53143 mov edx, dword ptr [r14 + 0x20] 
0x1d53147 xor r8d, r8d 
0x1d5314a cmp edx, 2 
0x1d5314d setl r8b 
0x1d53151 cmovge rax, r14 
0x1d53155 shl r8d, 4 
0x1d53159 mov r14, qword ptr [r14 + r8] 
0x1d5315d cmp byte ptr [r14 + 0x19], 0 
0x1d53162 je 0x181d53140 
0x1d53164 jmp 0x181d53344 
0x1d53169 mov r14, r13 
0x1d5316c mov rax, rbx 
0x1d5316f nop  
0x1d53170 mov rcx, r15 
0x1d53173 mov edx, dword ptr [r15 + 0x20] 
0x1d53177 xor r8d, r8d 
0x1d5317a test edx, edx 
0x1d5317c setle r8b 
0x1d53180 cmovg rax, r15 
0x1d53184 shl r8d, 4 
0x1d53188 mov r15, qword ptr [r15 + r8] 
0x1d5318c cmp byte ptr [r15 + 0x19], 0 
0x1d53191 je 0x181d53170 
0x1d53193 xor r8d, r8d 
0x1d53196 test edx, edx 
0x1d53198 setg r8b 
0x1d5319c movabs r13, 0xaaaaaaaa00000000 
0x1d531a6 or r13, r8 
0x1d531a9 mov r15, rcx 
0x1d531ac mov rcx, qword ptr [rbp + 0x390] 
0x1d531b3 lea rdi, [rcx + 0x270] 
0x1d531ba cmp byte ptr [rax + 0x19], 0 
0x1d531be jne 0x181d531c6 
0x1d531c0 cmp dword ptr [rax + 0x20], 2 
0x1d531c4 jl 0x181d5322e 
0x1d531c6 movabs rax, 0x555555555555555 
0x1d531d0 mov rcx, qword ptr [rbp + 0x390] 
0x1d531d7 cmp qword ptr [rcx + 0x278], rax 
0x1d531de je 0x181d55c18 
0x1d531e4 mov ecx, 0x30 
0x1d531e9 call 0x18754641c 
0x1d531ee mov dword ptr [rax + 0x20], 1 
0x1d531f5 mov qword ptr [rax + 0x28], 0 
0x1d531fd mov qword ptr [rax], rbx 
0x1d53200 mov qword ptr [rax + 8], rbx 
0x1d53204 mov qword ptr [rax + 0x10], rbx 
0x1d53208 mov word ptr [rax + 0x18], 0 
0x1d5320e mov qword ptr [rbp + 0x3d0], r15 
0x1d53215 mov qword ptr [rbp + 0x3d8], r13 
0x1d5321c lea rdx, [rbp + 0x3d0] 
0x1d53223 mov rcx, rdi 
0x1d53226 mov r8, rax 
0x1d53229 call 0x18000d560 
0x1d5322e mov rcx, qword ptr [rbp + 0x3c8] 
0x1d53235 mov qword ptr [rax + 0x28], rcx 
0x1d53239 mov ecx, 0x310 
0x1d5323e call 0x18754641c 
0x1d53243 mov r13, qword ptr [rbp + 0x390] 
0x1d5324a mov edx, dword ptr [r13 + 0x288] 
0x1d53251 mov rcx, qword ptr [rbp + 0x388] 
0x1d53258 mov qword ptr [rbp + 0xb0], rcx 
0x1d5325f mov dword ptr [rbp + 0xb8], 4 
0x1d53269 mov ecx, dword ptr [rbp + 0x380] 
0x1d5326f mov dword ptr [rbp + 0xcc], ecx 
0x1d53275 movaps xmm0, xmmword ptr [rbp + 0x370] 
0x1d5327c movups xmmword ptr [rbp + 0xbc], xmm0 
0x1d53283 mov qword ptr [rbp + 0xd0], r14 
0x1d5328a mov ecx, dword ptr [rbp + 0x3a0] 
0x1d53290 mov dword ptr [rbp + 0xd8], ecx 
0x1d53296 xorps xmm0, xmm0 
0x1d53299 movups xmmword ptr [rbp + 0xdc], xmm0 
0x1d532a0 mov dword ptr [rbp + 0xec], 0 
0x1d532aa mov dword ptr [rbp + 0xf0], r12d 
0x1d532b1 mov dword ptr [rbp + 0xf4], esi 
0x1d532b7 mov dword ptr [rsp + 0x20], edx 
0x1d532bb mov byte ptr [rsp + 0x30], 0 
0x1d532c0 mov byte ptr [rsp + 0x28], 0 
0x1d532c5 lea rdx, [rbp + 0xb0] 
0x1d532cc mov qword ptr [rbp + 0x3c8], rax 
0x1d532d3 mov rcx, rax 
0x1d532d6 mov r8d, 0x14 
0x1d532dc mov r9, qword ptr [rbp + 0x398] 
0x1d532e3 call 0x18427d6f0 
0x1d532e8 nop  
0x1d532e9 mov rbx, qword ptr [rdi] 
0x1d532ec mov r14, qword ptr [rbx + 8] 
0x1d532f0 cmp byte ptr [r14 + 0x19], 0 
0x1d532f5 movabs rsi, 0x555555555555555 
0x1d532ff je 0x181d53316 
0x1d53301 movabs r15, 0xaaaaaaaa00000000 
0x1d5330b mov rax, rbx 
0x1d5330e cmp byte ptr [rax + 0x19], 0 
0x1d53312 jne 0x181d5336a 
0x1d53314 jmp 0x181d53364 
0x1d53316 mov rax, rbx 
0x1d53319 nop dword ptr [rax] 
0x1d53320 mov rcx, r14 
0x1d53323 mov edx, dword ptr [r14 + 0x20] 
0x1d53327 xor r8d, r8d 
0x1d5332a cmp edx, 2 
0x1d5332d setl r8b 
0x1d53331 cmovge rax, r14 
0x1d53335 shl r8d, 4 
0x1d53339 mov r14, qword ptr [r14 + r8] 
0x1d5333d cmp byte ptr [r14 + 0x19], 0 
0x1d53342 je 0x181d53320 
0x1d53344 xor r8d, r8d 
0x1d53347 cmp edx, 2 
0x1d5334a setge r8b 
0x1d5334e movabs r15, 0xaaaaaaaa00000000 
0x1d53358 or r15, r8 
0x1d5335b mov r14, rcx 
0x1d5335e cmp byte ptr [rax + 0x19], 0 
0x1d53362 jne 0x181d5336a 
0x1d53364 cmp dword ptr [rax + 0x20], 3 
0x1d53368 jl 0x181d533c1 
0x1d5336a cmp qword ptr [r13 + 0x278], rsi 
0x1d53371 je 0x181d55c18 
0x1d53377 mov ecx, 0x30 
0x1d5337c call 0x18754641c 
0x1d53381 mov dword ptr [rax + 0x20], 2 
0x1d53388 mov qword ptr [rax + 0x28], 0 
0x1d53390 mov qword ptr [rax], rbx 
0x1d53393 mov qword ptr [rax + 8], rbx 
0x1d53397 mov qword ptr [rax + 0x10], rbx 
0x1d5339b mov word ptr [rax + 0x18], 0 
0x1d533a1 mov qword ptr [rbp + 0x3d0], r14 
0x1d533a8 mov qword ptr [rbp + 0x3d8], r15 
0x1d533af lea rdx, [rbp + 0x3d0] 
0x1d533b6 mov rcx, rdi 
0x1d533b9 mov r8, rax 
0x1d533bc call 0x18000d560 
0x1d533c1 mov rcx, qword ptr [rbp + 0x3c8] 
0x1d533c8 mov qword ptr [rax + 0x28], rcx 
0x1d533cc mov ecx, 0x310 
0x1d533d1 call 0x18754641c 
0x1d533d6 mov edx, dword ptr [r13 + 0x288] 
0x1d533dd mov rcx, qword ptr [rbp + 0x388] 
0x1d533e4 mov qword ptr [rbp + 0xf8], rcx 
0x1d533eb mov dword ptr [rbp + 0x100], 4 
0x1d533f5 mov ecx, dword ptr [rbp + 0x380] 
0x1d533fb mov dword ptr [rbp + 0x114], ecx 
0x1d53401 movaps xmm0, xmmword ptr [rbp + 0x370] 
0x1d53408 movups xmmword ptr [rbp + 0x104], xmm0 
0x1d5340f movabs r14, 0x240000011a 
0x1d53419 mov qword ptr [rbp + 0x118], r14 
0x1d53420 mov ecx, dword ptr [rbp + 0x3a0] 
0x1d53426 mov dword ptr [rbp + 0x120], ecx 
0x1d5342c xorps xmm0, xmm0 
0x1d5342f movups xmmword ptr [rbp + 0x124], xmm0 
0x1d53436 mov dword ptr [rbp + 0x134], 0 
0x1d53440 mov dword ptr [rbp + 0x138], r12d 
0x1d53447 mov ecx, dword ptr [rbp + 0x3bc] 
0x1d5344d mov dword ptr [rbp + 0x13c], ecx 
0x1d53453 mov dword ptr [rsp + 0x20], edx 
0x1d53457 mov byte ptr [rsp + 0x30], 1 
0x1d5345c mov byte ptr [rsp + 0x28], 0 
0x1d53461 lea rdx, [rbp + 0xf8] 
0x1d53468 mov qword ptr [rbp + 0x3c0], rax 
0x1d5346f mov rcx, rax 
0x1d53472 mov r8d, 5 
0x1d53478 mov r9, qword ptr [rbp + 0x398] 
0x1d5347f call 0x18427d6f0 
0x1d53484 nop  
0x1d53485 mov rdi, qword ptr [r13 + 0x270] 
0x1d5348c mov rbx, qword ptr [rdi + 8] 
0x1d53490 cmp byte ptr [rbx + 0x19], 0 
0x1d53494 je 0x181d534b9 
0x1d53496 movabs r15, 0xaaaaaaaa00000000 
0x1d534a0 mov rax, rdi 
0x1d534a3 lea rcx, [r13 + 0x270] 
0x1d534aa mov qword ptr [rbp + 0x3c8], rcx 
0x1d534b1 cmp byte ptr [rax + 0x19], 0 
0x1d534b5 jne 0x181d53516 
0x1d534b7 jmp 0x181d53510 
0x1d534b9 mov rax, rdi 
0x1d534bc nop dword ptr [rax] 
0x1d534c0 mov rcx, rbx 
0x1d534c3 mov edx, dword ptr [rbx + 0x20] 
0x1d534c6 xor r8d, r8d 
0x1d534c9 cmp edx, 4 
0x1d534cc setl r8b 
0x1d534d0 cmovge rax, rbx 
0x1d534d4 shl r8d, 4 
0x1d534d8 mov rbx, qword ptr [rbx + r8] 
0x1d534dc cmp byte ptr [rbx + 0x19], 0 
0x1d534e0 je 0x181d534c0 
0x1d534e2 xor r8d, r8d 
0x1d534e5 cmp edx, 4 
0x1d534e8 setge r8b 
0x1d534ec movabs r15, 0xaaaaaaaa00000000 
0x1d534f6 or r15, r8 
0x1d534f9 mov rbx, rcx 
0x1d534fc lea rcx, [r13 + 0x270] 
0x1d53503 mov qword ptr [rbp + 0x3c8], rcx 
0x1d5350a cmp byte ptr [rax + 0x19], 0 
0x1d5350e jne 0x181d53516 
0x1d53510 cmp dword ptr [rax + 0x20], 5 
0x1d53514 jl 0x181d53571 
0x1d53516 cmp qword ptr [r13 + 0x278], rsi 
0x1d5351d je 0x181d55c18 
0x1d53523 mov ecx, 0x30 
0x1d53528 call 0x18754641c 
0x1d5352d mov dword ptr [rax + 0x20], 4 
0x1d53534 mov qword ptr [rax + 0x28], 0 
0x1d5353c mov qword ptr [rax], rdi 
0x1d5353f mov qword ptr [rax + 8], rdi 
0x1d53543 mov qword ptr [rax + 0x10], rdi 
0x1d53547 mov word ptr [rax + 0x18], 0 
0x1d5354d mov qword ptr [rbp + 0x3d0], rbx 
0x1d53554 mov qword ptr [rbp + 0x3d8], r15 
0x1d5355b lea rdx, [rbp + 0x3d0] 
0x1d53562 lea rcx, [r13 + 0x270] 
0x1d53569 mov r8, rax 
0x1d5356c call 0x18000d560 
0x1d53571 mov rcx, qword ptr [rbp + 0x3c0] 
0x1d53578 mov qword ptr [rax + 0x28], rcx 
0x1d5357c mov ecx, 0x310 
0x1d53581 call 0x18754641c 
0x1d53586 mov edx, dword ptr [r13 + 0x288] 
0x1d5358d mov rcx, qword ptr [rbp + 0x388] 
0x1d53594 mov qword ptr [rbp + 0x140], rcx 
0x1d5359b mov dword ptr [rbp + 0x148], 4 
0x1d535a5 mov ecx, dword ptr [rbp + 0x380] 
0x1d535ab mov dword ptr [rbp + 0x15c], ecx 
0x1d535b1 movaps xmm0, xmmword ptr [rbp + 0x370] 
0x1d535b8 movups xmmword ptr [rbp + 0x14c], xmm0 
0x1d535bf mov qword ptr [rbp + 0x160], r14 
0x1d535c6 mov ecx, dword ptr [rbp + 0x3a0] 
0x1d535cc mov dword ptr [rbp + 0x168], ecx 
0x1d535d2 xorps xmm0, xmm0 
0x1d535d5 movups xmmword ptr [rbp + 0x16c], xmm0 
0x1d535dc mov dword ptr [rbp + 0x17c], 0 
0x1d535e6 mov dword ptr [rbp + 0x180], r12d 
0x1d535ed mov ecx, dword ptr [rbp + 0x3bc] 
0x1d535f3 mov dword ptr [rbp + 0x184], ecx 
0x1d535f9 mov dword ptr [rsp + 0x20], edx 
0x1d535fd mov byte ptr [rsp + 0x30], 0 
0x1d53602 mov byte ptr [rsp + 0x28], 0 
0x1d53607 lea rdx, [rbp + 0x140] 
0x1d5360e mov qword ptr [rbp + 0x3c0], rax 
0x1d53615 mov rcx, rax 
0x1d53618 mov r8d, 5 
0x1d5361e mov r9, qword ptr [rbp + 0x398] 
0x1d53625 call 0x18427d6f0 
0x1d5362a nop  
0x1d5362b lea r15, [r13 + 0x270] 
0x1d53632 mov rdi, qword ptr [r15] 
0x1d53635 mov rbx, qword ptr [rdi + 8] 
0x1d53639 cmp byte ptr [rbx + 0x19], 0 
0x1d5363d je 0x181d53654 
0x1d5363f movabs r14, 0xaaaaaaaa00000000 
0x1d53649 mov rax, rdi 
0x1d5364c cmp byte ptr [rax + 0x19], 0 
0x1d53650 jne 0x181d536a8 
0x1d53652 jmp 0x181d536a2 
0x1d53654 mov rax, rdi 
0x1d53657 nop word ptr [rax + rax] 
0x1d53660 mov rcx, rbx 
0x1d53663 mov edx, dword ptr [rbx + 0x20] 
0x1d53666 xor r8d, r8d 
0x1d53669 cmp edx, 0x10 
0x1d5366c setl r8b 
0x1d53670 cmovge rax, rbx 
0x1d53674 shl r8d, 4 
0x1d53678 mov rbx, qword ptr [rbx + r8] 
0x1d5367c cmp byte ptr [rbx + 0x19], 0 
0x1d53680 je 0x181d53660 
0x1d53682 xor r8d, r8d 
0x1d53685 cmp edx, 0x10 
0x1d53688 setge r8b 
0x1d5368c movabs r14, 0xaaaaaaaa00000000 
0x1d53696 or r14, r8 
0x1d53699 mov rbx, rcx 
0x1d5369c cmp byte ptr [rax + 0x19], 0 
0x1d536a0 jne 0x181d536a8 
0x1d536a2 cmp dword ptr [rax + 0x20], 0x11 
0x1d536a6 jl 0x181d536ff 
0x1d536a8 cmp qword ptr [r13 + 0x278], rsi 
0x1d536af je 0x181d55c18 
0x1d536b5 mov ecx, 0x30 
0x1d536ba call 0x18754641c 
0x1d536bf mov dword ptr [rax + 0x20], 0x10 
0x1d536c6 mov qword ptr [rax + 0x28], 0 
0x1d536ce mov qword ptr [rax], rdi 
0x1d536d1 mov qword ptr [rax + 8], rdi 
0x1d536d5 mov qword ptr [rax + 0x10], rdi 
0x1d536d9 mov word ptr [rax + 0x18], 0 
0x1d536df mov qword ptr [rbp + 0x3d0], rbx 
0x1d536e6 mov qword ptr [rbp + 0x3d8], r14 
0x1d536ed lea rdx, [rbp + 0x3d0] 
0x1d536f4 mov rcx, r15 
0x1d536f7 mov r8, rax 
0x1d536fa call 0x18000d560 
0x1d536ff mov rcx, qword ptr [rbp + 0x3c0] 
0x1d53706 mov qword ptr [rax + 0x28], rcx 
0x1d5370a cmp dword ptr [r13 + 0x288], 2 
0x1d53712 jne 0x181d5381a 
0x1d53718 mov ecx, 0x310 
0x1d5371d call 0x18754641c 
0x1d53722 mov rcx, rax 
0x1d53725 mov rax, qword ptr [rbp + 0x388] 
0x1d5372c mov qword ptr [rbp + 0x188], rax 
0x1d53733 mov dword ptr [rbp + 0x190], 4 
0x1d5373d movaps xmm0, xmmword ptr [rbp + 0x370] 
0x1d53744 movups xmmword ptr [rbp + 0x194], xmm0 
0x1d5374b mov eax, dword ptr [rbp + 0x380] 
0x1d53751 mov dword ptr [rbp + 0x1a4], eax 
0x1d53757 movabs rax, 0x2400000052 
0x1d53761 mov qword ptr [rbp + 0x1a8], rax 
0x1d53768 mov eax, dword ptr [rbp + 0x3a0] 
0x1d5376e mov dword ptr [rbp + 0x1b0], eax 
0x1d53774 xorps xmm0, xmm0 
0x1d53777 movups xmmword ptr [rbp + 0x1b4], xmm0 
0x1d5377e mov dword ptr [rbp + 0x1c4], 0 
0x1d53788 mov dword ptr [rbp + 0x1c8], r12d 
0x1d5378f mov eax, dword ptr [rbp + 0x3bc] 
0x1d53795 mov dword ptr [rbp + 0x1cc], eax 
0x1d5379b mov byte ptr [rsp + 0x30], 0 
0x1d537a0 mov byte ptr [rsp + 0x28], 1 
0x1d537a5 mov dword ptr [rsp + 0x20], 2 
0x1d537ad lea rdx, [rbp + 0x188] 
0x1d537b4 mov qword ptr [rbp + 0x3c0], rcx 
0x1d537bb mov r8d, 1 
0x1d537c1 mov r9, qword ptr [rbp + 0x398] 
0x1d537c8 call 0x18427d6f0 
0x1d537cd nop  
0x1d537ce mov rdi, qword ptr [r15] 
0x1d537d1 mov rbx, qword ptr [rdi + 8] 
0x1d537d5 cmp byte ptr [rbx + 0x19], 0 
0x1d537d9 jne 0x181d53b29 
0x1d537df mov rax, rdi 
0x1d537e2 nop word ptr cs:[rax + rax] 
0x1d537f0 mov rcx, rbx 
0x1d537f3 mov edx, dword ptr [rbx + 0x20] 
0x1d537f6 xor r8d, r8d 
0x1d537f9 cmp edx, 0x100 
0x1d537ff setl r8b 
0x1d53803 cmovge rax, rbx 
0x1d53807 shl r8d, 4 
0x1d5380b mov rbx, qword ptr [rbx + r8] 
0x1d5380f cmp byte ptr [rbx + 0x19], 0 
0x1d53813 je 0x181d537f0 
0x1d53815 jmp 0x181d53b75 
0x1d5381a call 0x180045d10 
0x1d5381f mov r8, qword ptr [rax] 
0x1d53822 lea rdx, [rbp + 0x360] 
0x1d53829 mov rcx, rax 
0x1d5382c call qword ptr [r8 + 0x60] 
0x1d53830 mov rcx, qword ptr [rbp + 0x360] 
0x1d53837 mov rax, qword ptr [rcx] 
0x1d5383a lea rdx, [rbp + 0x350] 
0x1d53841 call qword ptr [rax + 0x30] 
0x1d53844 nop  
0x1d53845 mov edi, dword ptr [rbp + 0x3a0] 
0x1d5384b mov rcx, qword ptr [rbp + 0x350] 
0x1d53852 lea rax, [rip + 0x72a471f] ; 0x8ff7f78 
0x1d53859 mov qword ptr [rbp + 0x348], rax 
0x1d53860 movaps xmm0, xmmword ptr [rip + 0x71bd349] ; 0x8f10bb0 
0x1d53867 movaps xmmword ptr [rbp + 0x3d0], xmm0 
0x1d5386e lea rdx, [rbp + 0x3d0] 
0x1d53875 lea r8, [rbp + 0x348] 
0x1d5387c call 0x1801a6000 
0x1d53881 nop  
0x1d53882 mov rax, qword ptr [rbp + 0x3d0] 
0x1d53889 mov rcx, qword ptr [rbp + 0x3d8] 
0x1d53890 test rcx, rcx 
0x1d53893 je 0x181d538d4 
0x1d53895 lock inc dword ptr [rcx + 8] 
0x1d53899 mov r14, qword ptr [rbp + 0x3d8] 
0x1d538a0 mov qword ptr [rbp + 0x3a8], rax 
0x1d538a7 mov qword ptr [rbp + 0x3b0], r14 
0x1d538ae test r14, r14 
0x1d538b1 je 0x181d538e6 
0x1d538b3 lock dec dword ptr [r14 + 8] 
0x1d538b8 jne 0x181d538e6 
0x1d538ba mov rax, qword ptr [r14] 
0x1d538bd mov rcx, r14 
0x1d538c0 call qword ptr [rax] 
0x1d538c2 lock dec dword ptr [r14 + 0xc] 
0x1d538c7 jne 0x181d538e6 
0x1d538c9 mov rax, qword ptr [r14] 
0x1d538cc mov rcx, r14 
0x1d538cf call qword ptr [rax + 8] 
0x1d538d2 jmp 0x181d538e6 
0x1d538d4 mov qword ptr [rbp + 0x3a8], rax 
0x1d538db mov qword ptr [rbp + 0x3b0], 0 
0x1d538e6 mov rcx, qword ptr [rbp + 0x3a8] 
0x1d538ed call 0x1813a9bb0 
0x1d538f2 nop  
0x1d538f3 mov r14d, eax 
0x1d538f6 mov r15, qword ptr [rbp + 0x3b0] 
0x1d538fd test r15, r15 
0x1d53900 je 0x181d53921 
0x1d53902 lock dec dword ptr [r15 + 8] 
0x1d53907 jne 0x181d53921 
0x1d53909 mov rax, qword ptr [r15] 
0x1d5390c mov rcx, r15 
0x1d5390f call qword ptr [rax] 
0x1d53911 lock dec dword ptr [r15 + 0xc] 
0x1d53916 jne 0x181d53921 
0x1d53918 mov rax, qword ptr [r15] 
0x1d5391b mov rcx, r15 
0x1d5391e call qword ptr [rax + 8] 
0x1d53921 mov r15, qword ptr [rbp + 0x358] 
0x1d53928 test r15, r15 
0x1d5392b je 0x181d5394c 
0x1d5392d lock dec dword ptr [r15 + 8] 
0x1d53932 jne 0x181d5394c 
0x1d53934 mov rax, qword ptr [r15] 
0x1d53937 mov rcx, r15 
0x1d5393a call qword ptr [rax] 
0x1d5393c lock dec dword ptr [r15 + 0xc] 
0x1d53941 jne 0x181d5394c 
0x1d53943 mov rax, qword ptr [r15] 
0x1d53946 mov rcx, r15 
0x1d53949 call qword ptr [rax + 8] 
0x1d5394c mov r15, qword ptr [rbp + 0x368] 
0x1d53953 test r15, r15 
0x1d53956 je 0x181d53977 
0x1d53958 lock dec dword ptr [r15 + 8] 
0x1d5395d jne 0x181d53977 
0x1d5395f mov rax, qword ptr [r15] 
0x1d53962 mov rcx, r15 
0x1d53965 call qword ptr [rax] 
0x1d53967 lock dec dword ptr [r15 + 0xc] 
0x1d5396c jne 0x181d53977 
0x1d5396e mov rax, qword ptr [r15] 
0x1d53971 mov rcx, r15 
0x1d53974 call qword ptr [rax + 8] 
0x1d53977 mov ecx, 0x310 
0x1d5397c call 0x18754641c 
0x1d53981 mov edx, dword ptr [r13 + 0x288] 
0x1d53988 test r14b, r14b 
0x1d5398b mov qword ptr [rbp + 0x3c0], rax 
0x1d53992 je 0x181d53a7a 
0x1d53998 mov rcx, qword ptr [rbp + 0x388] 
0x1d5399f mov qword ptr [rbp + 0x1d0], rcx 
0x1d539a6 mov dword ptr [rbp + 0x1d8], 4 
0x1d539b0 movaps xmm0, xmmword ptr [rbp + 0x370] 
0x1d539b7 movups xmmword ptr [rbp + 0x1dc], xmm0 
0x1d539be mov ecx, dword ptr [rbp + 0x380] 
0x1d539c4 mov dword ptr [rbp + 0x1ec], ecx 
0x1d539ca movabs rcx, 0x2400000052 
0x1d539d4 mov qword ptr [rbp + 0x1f0], rcx 
0x1d539db mov dword ptr [rbp + 0x1f8], edi 
0x1d539e1 xorps xmm0, xmm0 
0x1d539e4 movups xmmword ptr [rbp + 0x1fc], xmm0 
0x1d539eb mov dword ptr [rbp + 0x20c], 0 
0x1d539f5 mov dword ptr [rbp + 0x210], r12d 
0x1d539fc mov ecx, dword ptr [rbp + 0x3bc] 
0x1d53a02 mov dword ptr [rbp + 0x214], ecx 
0x1d53a08 mov dword ptr [rsp + 0x20], edx 
0x1d53a0c mov byte ptr [rsp + 0x30], 0 
0x1d53a11 mov byte ptr [rsp + 0x28], 1 
0x1d53a16 lea rdx, [rbp + 0x1d0] 
0x1d53a1d mov rcx, rax 
0x1d53a20 mov r8d, 1 
0x1d53a26 mov r9, qword ptr [rbp + 0x398] 
0x1d53a2d call 0x18427d6f0 
0x1d53a32 nop  
0x1d53a33 lea r15, [r13 + 0x270] 
0x1d53a3a mov rdi, qword ptr [r15] 
0x1d53a3d mov rbx, qword ptr [rdi + 8] 
0x1d53a41 cmp byte ptr [rbx + 0x19], 0 
0x1d53a45 jne 0x181d53b29 
0x1d53a4b mov rax, rdi 
0x1d53a4e nop  
0x1d53a50 mov rcx, rbx 
0x1d53a53 mov edx, dword ptr [rbx + 0x20] 
0x1d53a56 xor r8d, r8d 
0x1d53a59 cmp edx, 0x100 
0x1d53a5f setl r8b 
0x1d53a63 cmovge rax, rbx 
0x1d53a67 shl r8d, 4 
0x1d53a6b mov rbx, qword ptr [rbx + r8] 
0x1d53a6f cmp byte ptr [rbx + 0x19], 0 
0x1d53a73 je 0x181d53a50 
0x1d53a75 jmp 0x181d53b75 
0x1d53a7a mov rcx, qword ptr [rbp + 0x388] 
0x1d53a81 mov qword ptr [rbp + 0x218], rcx 
0x1d53a88 mov dword ptr [rbp + 0x220], 4 
0x1d53a92 movaps xmm0, xmmword ptr [rbp + 0x370] 
0x1d53a99 movups xmmword ptr [rbp + 0x224], xmm0 
0x1d53aa0 mov ecx, dword ptr [rbp + 0x380] 
0x1d53aa6 mov dword ptr [rbp + 0x234], ecx 
0x1d53aac movabs rcx, 0x24000000a4 
0x1d53ab6 mov qword ptr [rbp + 0x238], rcx 
0x1d53abd mov dword ptr [rbp + 0x240], edi 
0x1d53ac3 xorps xmm0, xmm0 
0x1d53ac6 movups xmmword ptr [rbp + 0x244], xmm0 
0x1d53acd mov dword ptr [rbp + 0x254], 0 
0x1d53ad7 mov dword ptr [rbp + 0x258], r12d 
0x1d53ade mov ecx, dword ptr [rbp + 0x3bc] 
0x1d53ae4 mov dword ptr [rbp + 0x25c], ecx 
0x1d53aea mov dword ptr [rsp + 0x20], edx 
0x1d53aee mov byte ptr [rsp + 0x30], 0 
0x1d53af3 mov byte ptr [rsp + 0x28], 1 
0x1d53af8 lea rdx, [rbp + 0x218] 
0x1d53aff mov rcx, rax 
0x1d53b02 mov r8d, 2 
0x1d53b08 mov r9, qword ptr [rbp + 0x398] 
0x1d53b0f call 0x18427d6f0 
0x1d53b14 nop  
0x1d53b15 lea r15, [r13 + 0x270] 
0x1d53b1c mov rdi, qword ptr [r15] 
0x1d53b1f mov rbx, qword ptr [rdi + 8] 
0x1d53b23 cmp byte ptr [rbx + 0x19], 0 
0x1d53b27 je 0x181d53b3e 
0x1d53b29 movabs r14, 0xaaaaaaaa00000000 
0x1d53b33 mov rax, rdi 
0x1d53b36 cmp byte ptr [rax + 0x19], 0 
0x1d53b3a jne 0x181d53ba1 
0x1d53b3c jmp 0x181d53b98 
0x1d53b3e mov rax, rdi 
0x1d53b41 nop word ptr cs:[rax + rax] 
0x1d53b50 mov rcx, rbx 
0x1d53b53 mov edx, dword ptr [rbx + 0x20] 
0x1d53b56 xor r8d, r8d 
0x1d53b59 cmp edx, 0x100 
0x1d53b5f setl r8b 
0x1d53b63 cmovge rax, rbx 
0x1d53b67 shl r8d, 4 
0x1d53b6b mov rbx, qword ptr [rbx + r8] 
0x1d53b6f cmp byte ptr [rbx + 0x19], 0 
0x1d53b73 je 0x181d53b50 
0x1d53b75 xor r8d, r8d 
0x1d53b78 cmp edx, 0x100 
0x1d53b7e setge r8b 
0x1d53b82 movabs r14, 0xaaaaaaaa00000000 
0x1d53b8c or r14, r8 
0x1d53b8f mov rbx, rcx 
0x1d53b92 cmp byte ptr [rax + 0x19], 0 
0x1d53b96 jne 0x181d53ba1 
0x1d53b98 cmp dword ptr [rax + 0x20], 0x101 
0x1d53b9f jl 0x181d53bf8 
0x1d53ba1 cmp qword ptr [r13 + 0x278], rsi 
0x1d53ba8 je 0x181d55c18 
0x1d53bae mov ecx, 0x30 
0x1d53bb3 call 0x18754641c 
0x1d53bb8 mov dword ptr [rax + 0x20], 0x100 
0x1d53bbf mov qword ptr [rax + 0x28], 0 
0x1d53bc7 mov qword ptr [rax], rdi 
0x1d53bca mov qword ptr [rax + 8], rdi 
0x1d53bce mov qword ptr [rax + 0x10], rdi 
0x1d53bd2 mov word ptr [rax + 0x18], 0 
0x1d53bd8 mov qword ptr [rbp + 0x3d0], rbx 
0x1d53bdf mov qword ptr [rbp + 0x3d8], r14 
0x1d53be6 lea rdx, [rbp + 0x3d0] 
0x1d53bed mov rcx, r15 
0x1d53bf0 mov r8, rax 
0x1d53bf3 call 0x18000d560 
0x1d53bf8 mov rcx, qword ptr [rbp + 0x3c0] 
0x1d53bff mov qword ptr [rax + 0x28], rcx 
0x1d53c03 mov rdi, qword ptr [r15] 
0x1d53c06 mov rbx, qword ptr [rdi + 8] 
0x1d53c0a cmp byte ptr [rbx + 0x19], 0 
0x1d53c0e je 0x181d53c25 
0x1d53c10 movabs r14, 0xaaaaaaaa00000000 
0x1d53c1a mov rax, rdi 
0x1d53c1d cmp byte ptr [rax + 0x19], 0 
0x1d53c21 jne 0x181d53c81 
0x1d53c23 jmp 0x181d53c78 
0x1d53c25 mov rax, rdi 
0x1d53c28 nop dword ptr [rax + rax] 
0x1d53c30 mov rcx, rbx 
0x1d53c33 mov edx, dword ptr [rbx + 0x20] 
0x1d53c36 xor r8d, r8d 
0x1d53c39 cmp edx, 0x100 
0x1d53c3f setl r8b 
0x1d53c43 cmovge rax, rbx 
0x1d53c47 shl r8d, 4 
0x1d53c4b mov rbx, qword ptr [rbx + r8] 
0x1d53c4f cmp byte ptr [rbx + 0x19], 0 
0x1d53c53 je 0x181d53c30 
0x1d53c55 xor r8d, r8d 
0x1d53c58 cmp edx, 0x100 
0x1d53c5e setge r8b 
0x1d53c62 movabs r14, 0xaaaaaaaa00000000 
0x1d53c6c or r14, r8 
0x1d53c6f mov rbx, rcx 
0x1d53c72 cmp byte ptr [rax + 0x19], 0 
0x1d53c76 jne 0x181d53c81 
0x1d53c78 cmp dword ptr [rax + 0x20], 0x101 
0x1d53c7f jl 0x181d53cd8 
0x1d53c81 cmp qword ptr [r13 + 0x278], rsi 
0x1d53c88 je 0x181d55c18 
0x1d53c8e mov ecx, 0x30 
0x1d53c93 call 0x18754641c 
0x1d53c98 mov dword ptr [rax + 0x20], 0x100 
0x1d53c9f mov qword ptr [rax + 0x28], 0 
0x1d53ca7 mov qword ptr [rax], rdi 
0x1d53caa mov qword ptr [rax + 8], rdi 
0x1d53cae mov qword ptr [rax + 0x10], rdi 
0x1d53cb2 mov word ptr [rax + 0x18], 0 
0x1d53cb8 mov qword ptr [rbp + 0x3d0], rbx 
0x1d53cbf mov qword ptr [rbp + 0x3d8], r14 
0x1d53cc6 lea rdx, [rbp + 0x3d0] 
0x1d53ccd mov rcx, r15 
0x1d53cd0 mov r8, rax 
0x1d53cd3 call 0x18000d560 
0x1d53cd8 mov r14, qword ptr [rax + 0x28] 
0x1d53cdc lea rsi, [rip - 0x147fb83] ; 0x8d4160 
0x1d53ce3 mov qword ptr [rbp + 0x3d0], rsi 
0x1d53cea mov dword ptr [rbp + 0x3d8], 0 
0x1d53cf4 lea rax, [rip - 0x147f3eb] ; 0x8d4910 
0x1d53cfb mov qword ptr [rbp + 0x3a8], rax 
0x1d53d02 mov dword ptr [rbp + 0x3b0], 0 
0x1d53d0c mov ecx, 0x20 
0x1d53d11 call 0x18754641c 
0x1d53d16 mov qword ptr [rax + 0x10], rsi 
0x1d53d1a mov dword ptr [rax + 0x18], 0 
0x1d53d21 mov dword ptr [rax], 1 
0x1d53d27 mov rsi, r13 
0x1d53d2a lea r13, [rip - 0x1bb10b1] ; 0x1a2c80 
0x1d53d31 mov qword ptr [rax + 8], r13 
0x1d53d35 lea rbx, [rip + 0x73032bc] ; 0x9056ff8 
0x1d53d3c mov qword ptr [rsp + 0x40], rbx 
0x1d53d41 mov qword ptr [rsp + 0x28], rax 
0x1d53d46 lea rdi, [rbp + 0x3d0] 
0x1d53d4d mov qword ptr [rsp + 0x20], rdi 
0x1d53d52 mov qword ptr [rsp + 0x38], 0 
0x1d53d5b mov dword ptr [rsp + 0x30], 0 
0x1d53d63 lea r15, [rbp - 0x38] 
0x1d53d67 lea r8, [rbp + 0x3a8] 
0x1d53d6e mov rcx, r15 
0x1d53d71 mov rdx, r14 
0x1d53d74 mov r9, rsi 
0x1d53d77 call 0x18029dc20 
0x1d53d7c mov rcx, r15 
0x1d53d7f call 0x1802985f0 
0x1d53d84 mov r14, qword ptr [rsi + 0x270] 
0x1d53d8b mov r15, qword ptr [r14 + 8] 
0x1d53d8f cmp byte ptr [r15 + 0x19], 0 
0x1d53d94 je 0x181d53dab 
0x1d53d96 movabs rsi, 0xaaaaaaaa00000000 
0x1d53da0 mov rax, r14 
0x1d53da3 cmp byte ptr [rax + 0x19], 0 
0x1d53da7 jne 0x181d53e03 
0x1d53da9 jmp 0x181d53dfa 
0x1d53dab mov rax, r14 
0x1d53dae nop  
0x1d53db0 mov rcx, r15 
0x1d53db3 mov edx, dword ptr [r15 + 0x20] 
0x1d53db7 xor r8d, r8d 
0x1d53dba cmp edx, 0x100 
0x1d53dc0 setl r8b 
0x1d53dc4 cmovge rax, r15 
0x1d53dc8 shl r8d, 4 
0x1d53dcc mov r15, qword ptr [r15 + r8] 
0x1d53dd0 cmp byte ptr [r15 + 0x19], 0 
0x1d53dd5 je 0x181d53db0 
0x1d53dd7 xor r8d, r8d 
0x1d53dda cmp edx, 0x100 
0x1d53de0 setge r8b 
0x1d53de4 movabs rsi, 0xaaaaaaaa00000000 
0x1d53dee or rsi, r8 
0x1d53df1 mov r15, rcx 
0x1d53df4 cmp byte ptr [rax + 0x19], 0 
0x1d53df8 jne 0x181d53e03 
0x1d53dfa cmp dword ptr [rax + 0x20], 0x101 
0x1d53e01 jl 0x181d53e6f 
0x1d53e03 movabs rax, 0x555555555555555 
0x1d53e0d mov rcx, qword ptr [rbp + 0x390] 
0x1d53e14 cmp qword ptr [rcx + 0x278], rax 
0x1d53e1b je 0x181d55c18 
0x1d53e21 mov ecx, 0x30 
0x1d53e26 call 0x18754641c 
0x1d53e2b mov dword ptr [rax + 0x20], 0x100 
0x1d53e32 mov qword ptr [rax + 0x28], 0 
0x1d53e3a mov qword ptr [rax], r14 
0x1d53e3d mov qword ptr [rax + 8], r14 
0x1d53e41 mov qword ptr [rax + 0x10], r14 
0x1d53e45 mov word ptr [rax + 0x18], 0 
0x1d53e4b mov qword ptr [rbp + 0x3d0], r15 
0x1d53e52 mov qword ptr [rbp + 0x3d8], rsi 
0x1d53e59 lea rdx, [rbp + 0x3d0] 
0x1d53e60 mov rcx, qword ptr [rbp + 0x3c8] 
0x1d53e67 mov r8, rax 
0x1d53e6a call 0x18000d560 
0x1d53e6f mov r14, qword ptr [rax + 0x28] 
0x1d53e73 lea rsi, [rip - 0x147fcfa] ; 0x8d4180 
0x1d53e7a mov qword ptr [rbp + 0x3d0], rsi 
0x1d53e81 mov dword ptr [rbp + 0x3d8], 0 
0x1d53e8b lea rax, [rip - 0x147f562] ; 0x8d4930 
0x1d53e92 mov qword ptr [rbp + 0x3a8], rax 
0x1d53e99 mov dword ptr [rbp + 0x3b0], 0 
0x1d53ea3 mov ecx, 0x20 
0x1d53ea8 call 0x18754641c 
0x1d53ead mov qword ptr [rax + 0x10], rsi 
0x1d53eb1 mov dword ptr [rax + 0x18], 0 
0x1d53eb8 mov dword ptr [rax], 1 
0x1d53ebe mov qword ptr [rax + 8], r13 
0x1d53ec2 mov qword ptr [rsp + 0x40], rbx 
0x1d53ec7 mov qword ptr [rsp + 0x28], rax 
0x1d53ecc mov qword ptr [rsp + 0x20], rdi 
0x1d53ed1 mov qword ptr [rsp + 0x38], 0 
0x1d53eda mov dword ptr [rsp + 0x30], 0 
0x1d53ee2 lea r15, [rbp - 0x30] 
0x1d53ee6 lea r8, [rbp + 0x3a8] 
0x1d53eed mov rcx, r15 
0x1d53ef0 mov rdx, r14 
0x1d53ef3 mov r13, qword ptr [rbp + 0x390] 
0x1d53efa mov r9, r13 
0x1d53efd call 0x18029dc20 
0x1d53f02 mov rcx, r15 
0x1d53f05 call 0x1802985f0 
0x1d53f0a call 0x1809abd40 
0x1d53f0f mov rcx, rax 
0x1d53f12 call 0x1809ac440 
0x1d53f17 mov ecx, 0x310 
0x1d53f1c call 0x18754641c 
0x1d53f21 mov edx, dword ptr [r13 + 0x288] 
0x1d53f28 mov rcx, qword ptr [rbp + 0x388] 
0x1d53f2f mov qword ptr [rbp + 0x260], rcx 
0x1d53f36 mov dword ptr [rbp + 0x268], 4 
0x1d53f40 mov ecx, dword ptr [rbp + 0x380] 
0x1d53f46 mov dword ptr [rbp + 0x27c], ecx 
0x1d53f4c movaps xmm0, xmmword ptr [rbp + 0x370] 
0x1d53f53 movups xmmword ptr [rbp + 0x26c], xmm0 
0x1d53f5a movabs rcx, 0x2400000124 
0x1d53f64 mov qword ptr [rbp + 0x280], rcx 
0x1d53f6b mov ecx, dword ptr [rbp + 0x3a0] 
0x1d53f71 mov dword ptr [rbp + 0x288], ecx 
0x1d53f77 xorps xmm0, xmm0 
0x1d53f7a movups xmmword ptr [rbp + 0x28c], xmm0 
0x1d53f81 mov dword ptr [rbp + 0x29c], 0 
0x1d53f8b mov dword ptr [rbp + 0x2a0], r12d 
0x1d53f92 mov ecx, dword ptr [rbp + 0x3bc] 
0x1d53f98 mov dword ptr [rbp + 0x2a4], ecx 
0x1d53f9e mov dword ptr [rsp + 0x20], edx 
0x1d53fa2 mov byte ptr [rsp + 0x30], 0 
0x1d53fa7 mov byte ptr [rsp + 0x28], 0 
0x1d53fac lea rdx, [rbp + 0x260] 
0x1d53fb3 mov qword ptr [rbp + 0x3a0], rax 
0x1d53fba mov rcx, rax 
0x1d53fbd mov r8d, 0xc 
0x1d53fc3 mov r9, qword ptr [rbp + 0x398] 
0x1d53fca call 0x18427d6f0 
0x1d53fcf nop  
0x1d53fd0 mov r15, qword ptr [rbp + 0x3c8] 
0x1d53fd7 mov rdi, qword ptr [r15] 
0x1d53fda mov rbx, qword ptr [rdi + 8] 
0x1d53fde cmp byte ptr [rbx + 0x19], 0 
0x1d53fe2 movabs r12, 0x555555555555555 
0x1d53fec je 0x181d54003 
0x1d53fee movabs rsi, 0xaaaaaaaa00000000 
0x1d53ff8 mov rax, rdi 
0x1d53ffb cmp byte ptr [rax + 0x19], 0 
0x1d53fff jne 0x181d5405e 
0x1d54001 jmp 0x181d54055 
0x1d54003 mov rax, rdi 
0x1d54006 nop word ptr cs:[rax + rax] 
0x1d54010 mov rcx, rbx 
0x1d54013 mov edx, dword ptr [rbx + 0x20] 
0x1d54016 xor r8d, r8d 
0x1d54019 cmp edx, 0x80 
0x1d5401f setl r8b 
0x1d54023 cmovge rax, rbx 
0x1d54027 shl r8d, 4 
0x1d5402b mov rbx, qword ptr [rbx + r8] 
0x1d5402f cmp byte ptr [rbx + 0x19], 0 
0x1d54033 je 0x181d54010 
0x1d54035 xor r8d, r8d 
0x1d54038 cmp edx, 0x7f 
0x1d5403b setg r8b 
0x1d5403f movabs rsi, 0xaaaaaaaa00000000 
0x1d54049 or rsi, r8 
0x1d5404c mov rbx, rcx 
0x1d5404f cmp byte ptr [rax + 0x19], 0 
0x1d54053 jne 0x181d5405e 
0x1d54055 cmp dword ptr [rax + 0x20], 0x81 
0x1d5405c jl 0x181d540b5 
0x1d5405e cmp qword ptr [r13 + 0x278], r12 
0x1d54065 je 0x181d55c18 
0x1d5406b mov ecx, 0x30 
0x1d54070 call 0x18754641c 
0x1d54075 mov dword ptr [rax + 0x20], 0x80 
0x1d5407c mov qword ptr [rax + 0x28], 0 
0x1d54084 mov qword ptr [rax], rdi 
0x1d54087 mov qword ptr [rax + 8], rdi 
0x1d5408b mov qword ptr [rax + 0x10], rdi 
0x1d5408f mov word ptr [rax + 0x18], 0 
0x1d54095 mov qword ptr [rbp + 0x3d0], rbx 
0x1d5409c mov qword ptr [rbp + 0x3d8], rsi 
0x1d540a3 lea rdx, [rbp + 0x3d0] 
0x1d540aa mov rcx, r15 
0x1d540ad mov r8, rax 
0x1d540b0 call 0x18000d560 
0x1d540b5 mov rcx, qword ptr [rbp + 0x3a0] 
0x1d540bc mov qword ptr [rax + 0x28], rcx 
0x1d540c0 mov rax, qword ptr [rip + 0x9e56811] ; 0xbbaa8d8 
0x1d540c7 mov rcx, qword ptr [rax + 8] 
0x1d540cb movzx edx, byte ptr [rcx + 0x19] 
0x1d540cf mov r8, rax 
0x1d540d2 test dl, dl 
0x1d540d4 jne 0x181d540ff 
0x1d540d6 mov r8, rax 
0x1d540d9 mov r9, rcx 
0x1d540dc nop dword ptr [rax] 
0x1d540e0 xor r10d, r10d 
0x1d540e3 cmp dword ptr [r9 + 0x20], 0 
0x1d540e8 setle r10b 
0x1d540ec cmovg r8, r9 
0x1d540f0 shl r10d, 4 
0x1d540f4 mov r9, qword ptr [r9 + r10] 
0x1d540f8 cmp byte ptr [r9 + 0x19], 0 
0x1d540fd je 0x181d540e0 
0x1d540ff cmp byte ptr [r8 + 0x19], 0 
0x1d54104 jne 0x181d5422a 
0x1d5410a cmp dword ptr [r8 + 0x20], 1 
0x1d5410f jg 0x181d5422a 
0x1d54115 mov rdi, qword ptr [r15] 
0x1d54118 mov rbx, qword ptr [rdi + 8] 
0x1d5411c cmp byte ptr [rbx + 0x19], 0 
0x1d54120 je 0x181d54137 
0x1d54122 movabs rsi, 0xaaaaaaaa00000000 
0x1d5412c mov rax, rdi 
0x1d5412f cmp byte ptr [rax + 0x19], 0 
0x1d54133 jne 0x181d54186 
0x1d54135 jmp 0x181d54180 
0x1d54137 mov rax, rdi 
0x1d5413a nop word ptr [rax + rax] 
0x1d54140 mov rcx, rbx 
0x1d54143 mov edx, dword ptr [rbx + 0x20] 
0x1d54146 xor r8d, r8d 
0x1d54149 test edx, edx 
0x1d5414b setle r8b 
0x1d5414f cmovg rax, rbx 
0x1d54153 shl r8d, 4 
0x1d54157 mov rbx, qword ptr [rbx + r8] 
0x1d5415b cmp byte ptr [rbx + 0x19], 0 
0x1d5415f je 0x181d54140 
0x1d54161 xor r8d, r8d 
0x1d54164 test edx, edx 
0x1d54166 setg r8b 
0x1d5416a movabs rsi, 0xaaaaaaaa00000000 
0x1d54174 or rsi, r8 
0x1d54177 mov rbx, rcx 
0x1d5417a cmp byte ptr [rax + 0x19], 0 
0x1d5417e jne 0x181d54186 
0x1d54180 cmp dword ptr [rax + 0x20], 2 
0x1d54184 jl 0x181d541dd 
0x1d54186 cmp qword ptr [r13 + 0x278], r12 
0x1d5418d je 0x181d55c18 
0x1d54193 mov ecx, 0x30 
0x1d54198 call 0x18754641c 
0x1d5419d mov dword ptr [rax + 0x20], 1 
0x1d541a4 mov qword ptr [rax + 0x28], 0 
0x1d541ac mov qword ptr [rax], rdi 
0x1d541af mov qword ptr [rax + 8], rdi 
0x1d541b3 mov qword ptr [rax + 0x10], rdi 
0x1d541b7 mov word ptr [rax + 0x18], 0 
0x1d541bd mov qword ptr [rbp + 0x3d0], rbx 
0x1d541c4 mov qword ptr [rbp + 0x3d8], rsi 
0x1d541cb lea rdx, [rbp + 0x3d0] 
0x1d541d2 mov rcx, r15 
0x1d541d5 mov r8, rax 
0x1d541d8 call 0x18000d560 
0x1d541dd mov rbx, qword ptr [rax + 0x28] 
0x1d541e1 mov dword ptr [rbp + 0x3a8], 1 
0x1d541eb lea rcx, [rip + 0x9e566e6] ; 0xbbaa8d8 
0x1d541f2 lea rdx, [rbp + 0x3d0] 
0x1d541f9 lea r8, [rbp + 0x3a8] 
0x1d54200 call 0x181d5bd80 
0x1d54205 mov rdx, qword ptr [rbp + 0x3d0] 
0x1d5420c add rdx, 0x28 
0x1d54210 mov rcx, rbx 
0x1d54213 mov r8b, 1 
0x1d54216 call 0x18427e130 
0x1d5421b mov rax, qword ptr [rip + 0x9e566b6] ; 0xbbaa8d8 
0x1d54222 mov rcx, qword ptr [rax + 8] 
0x1d54226 movzx edx, byte ptr [rcx + 0x19] 
0x1d5422a mov r8, rax 
0x1d5422d test dl, dl 
0x1d5422f jne 0x181d5425f 
0x1d54231 mov r8, rax 
0x1d54234 mov r9, rcx 
0x1d54237 nop word ptr [rax + rax] 
0x1d54240 xor r10d, r10d 
0x1d54243 cmp dword ptr [r9 + 0x20], 2 
0x1d54248 setl r10b 
0x1d5424c cmovge r8, r9 
0x1d54250 shl r10d, 4 
0x1d54254 mov r9, qword ptr [r9 + r10] 
0x1d54258 cmp byte ptr [r9 + 0x19], 0 
0x1d5425d je 0x181d54240 
0x1d5425f cmp byte ptr [r8 + 0x19], 0 
0x1d54264 jne 0x181d5438c 
0x1d5426a cmp dword ptr [r8 + 0x20], 2 
0x1d5426f jg 0x181d5438c 
0x1d54275 mov rdi, qword ptr [r15] 
0x1d54278 mov rbx, qword ptr [rdi + 8] 
0x1d5427c cmp byte ptr [rbx + 0x19], 0 
0x1d54280 je 0x181d54297 
0x1d54282 movabs rsi, 0xaaaaaaaa00000000 
0x1d5428c mov rax, rdi 
0x1d5428f cmp byte ptr [rax + 0x19], 0 
0x1d54293 jne 0x181d542e8 
0x1d54295 jmp 0x181d542e2 
0x1d54297 mov rax, rdi 
0x1d5429a nop word ptr [rax + rax] 
0x1d542a0 mov rcx, rbx 
0x1d542a3 mov edx, dword ptr [rbx + 0x20] 
0x1d542a6 xor r8d, r8d 
0x1d542a9 cmp edx, 2 
0x1d542ac setl r8b 
0x1d542b0 cmovge rax, rbx 
0x1d542b4 shl r8d, 4 
0x1d542b8 mov rbx, qword ptr [rbx + r8] 
0x1d542bc cmp byte ptr [rbx + 0x19], 0 
0x1d542c0 je 0x181d542a0 
0x1d542c2 xor r8d, r8d 
0x1d542c5 cmp edx, 2 
0x1d542c8 setge r8b 
0x1d542cc movabs rsi, 0xaaaaaaaa00000000 
0x1d542d6 or rsi, r8 
0x1d542d9 mov rbx, rcx 
0x1d542dc cmp byte ptr [rax + 0x19], 0 
0x1d542e0 jne 0x181d542e8 
0x1d542e2 cmp dword ptr [rax + 0x20], 3 
0x1d542e6 jl 0x181d5433f 
0x1d542e8 cmp qword ptr [r13 + 0x278], r12 
0x1d542ef je 0x181d55c18 
0x1d542f5 mov ecx, 0x30 
0x1d542fa call 0x18754641c 
0x1d542ff mov dword ptr [rax + 0x20], 2 
0x1d54306 mov qword ptr [rax + 0x28], 0 
0x1d5430e mov qword ptr [rax], rdi 
0x1d54311 mov qword ptr [rax + 8], rdi 
0x1d54315 mov qword ptr [rax + 0x10], rdi 
0x1d54319 mov word ptr [rax + 0x18], 0 
0x1d5431f mov qword ptr [rbp + 0x3d0], rbx 
0x1d54326 mov qword ptr [rbp + 0x3d8], rsi 
0x1d5432d lea rdx, [rbp + 0x3d0] 
0x1d54334 mov rcx, r15 
0x1d54337 mov r8, rax 
0x1d5433a call 0x18000d560 
0x1d5433f mov rbx, qword ptr [rax + 0x28] 
0x1d54343 mov dword ptr [rbp + 0x3a8], 2 
0x1d5434d lea rcx, [rip + 0x9e56584] ; 0xbbaa8d8 
0x1d54354 lea rdx, [rbp + 0x3d0] 
0x1d5435b lea r8, [rbp + 0x3a8] 
0x1d54362 call 0x181d5bd80 
0x1d54367 mov rdx, qword ptr [rbp + 0x3d0] 
0x1d5436e add rdx, 0x28 
0x1d54372 mov rcx, rbx 
0x1d54375 mov r8b, 1 
0x1d54378 call 0x18427e130 
0x1d5437d mov rax, qword ptr [rip + 0x9e56554] ; 0xbbaa8d8 
0x1d54384 mov rcx, qword ptr [rax + 8] 
0x1d54388 movzx edx, byte ptr [rcx + 0x19] 
0x1d5438c mov r8, rax 
0x1d5438f test dl, dl 
0x1d54391 jne 0x181d543bf 
0x1d54393 mov r8, rax 
0x1d54396 mov r9, rcx 
0x1d54399 nop dword ptr [rax] 
0x1d543a0 xor r10d, r10d 
0x1d543a3 cmp dword ptr [r9 + 0x20], 4 
0x1d543a8 setl r10b 
0x1d543ac cmovge r8, r9 
0x1d543b0 shl r10d, 4 
0x1d543b4 mov r9, qword ptr [r9 + r10] 
0x1d543b8 cmp byte ptr [r9 + 0x19], 0 
0x1d543bd je 0x181d543a0 
0x1d543bf cmp byte ptr [r8 + 0x19], 0 
0x1d543c4 jne 0x181d544ec 
0x1d543ca cmp dword ptr [r8 + 0x20], 4 
0x1d543cf jg 0x181d544ec 
0x1d543d5 mov rdi, qword ptr [r15] 
0x1d543d8 mov rbx, qword ptr [rdi + 8] 
0x1d543dc cmp byte ptr [rbx + 0x19], 0 
0x1d543e0 je 0x181d543f7 
0x1d543e2 movabs rsi, 0xaaaaaaaa00000000 
0x1d543ec mov rax, rdi 
0x1d543ef cmp byte ptr [rax + 0x19], 0 
0x1d543f3 jne 0x181d54448 
0x1d543f5 jmp 0x181d54442 
0x1d543f7 mov rax, rdi 
0x1d543fa nop word ptr [rax + rax] 
0x1d54400 mov rcx, rbx 
0x1d54403 mov edx, dword ptr [rbx + 0x20] 
0x1d54406 xor r8d, r8d 
0x1d54409 cmp edx, 4 
0x1d5440c setl r8b 
0x1d54410 cmovge rax, rbx 
0x1d54414 shl r8d, 4 
0x1d54418 mov rbx, qword ptr [rbx + r8] 
0x1d5441c cmp byte ptr [rbx + 0x19], 0 
0x1d54420 je 0x181d54400 
0x1d54422 xor r8d, r8d 
0x1d54425 cmp edx, 4 
0x1d54428 setge r8b 
0x1d5442c movabs rsi, 0xaaaaaaaa00000000 
0x1d54436 or rsi, r8 
0x1d54439 mov rbx, rcx 
0x1d5443c cmp byte ptr [rax + 0x19], 0 
0x1d54440 jne 0x181d54448 
0x1d54442 cmp dword ptr [rax + 0x20], 5 
0x1d54446 jl 0x181d5449f 
0x1d54448 cmp qword ptr [r13 + 0x278], r12 
0x1d5444f je 0x181d55c18 
0x1d54455 mov ecx, 0x30 
0x1d5445a call 0x18754641c 
0x1d5445f mov dword ptr [rax + 0x20], 4 
0x1d54466 mov qword ptr [rax + 0x28], 0 
0x1d5446e mov qword ptr [rax], rdi 
0x1d54471 mov qword ptr [rax + 8], rdi 
0x1d54475 mov qword ptr [rax + 0x10], rdi 
0x1d54479 mov word ptr [rax + 0x18], 0 
0x1d5447f mov qword ptr [rbp + 0x3d0], rbx 
0x1d54486 mov qword ptr [rbp + 0x3d8], rsi 
0x1d5448d lea rdx, [rbp + 0x3d0] 
0x1d54494 mov rcx, r15 
0x1d54497 mov r8, rax 
0x1d5449a call 0x18000d560 
0x1d5449f mov rbx, qword ptr [rax + 0x28] 
0x1d544a3 mov dword ptr [rbp + 0x3a8], 4 
0x1d544ad lea rcx, [rip + 0x9e56424] ; 0xbbaa8d8 
0x1d544b4 lea rdx, [rbp + 0x3d0] 
0x1d544bb lea r8, [rbp + 0x3a8] 
0x1d544c2 call 0x181d5bd80 
0x1d544c7 mov rdx, qword ptr [rbp + 0x3d0] 
0x1d544ce add rdx, 0x28 
0x1d544d2 mov rcx, rbx 
0x1d544d5 mov r8b, 1 
0x1d544d8 call 0x18427e130 
0x1d544dd mov rax, qword ptr [rip + 0x9e563f4] ; 0xbbaa8d8 
0x1d544e4 mov rcx, qword ptr [rax + 8] 
0x1d544e8 movzx edx, byte ptr [rcx + 0x19] 
0x1d544ec mov r8, rax 
0x1d544ef test dl, dl 
0x1d544f1 jne 0x181d5451f 
0x1d544f3 mov r8, rax 
0x1d544f6 mov r9, rcx 
0x1d544f9 nop dword ptr [rax] 
0x1d54500 xor r10d, r10d 
0x1d54503 cmp dword ptr [r9 + 0x20], 0x10 
0x1d54508 setl r10b 
0x1d5450c cmovge r8, r9 
0x1d54510 shl r10d, 4 
0x1d54514 mov r9, qword ptr [r9 + r10] 
0x1d54518 cmp byte ptr [r9 + 0x19], 0 
0x1d5451d je 0x181d54500 
0x1d5451f cmp byte ptr [r8 + 0x19], 0 
0x1d54524 jne 0x181d5464c 
0x1d5452a cmp dword ptr [r8 + 0x20], 0x10 
0x1d5452f jg 0x181d5464c 
0x1d54535 mov rdi, qword ptr [r15] 
0x1d54538 mov rbx, qword ptr [rdi + 8] 
0x1d5453c cmp byte ptr [rbx + 0x19], 0 
0x1d54540 je 0x181d54557 
0x1d54542 movabs rsi, 0xaaaaaaaa00000000 
0x1d5454c mov rax, rdi 
0x1d5454f cmp byte ptr [rax + 0x19], 0 
0x1d54553 jne 0x181d545a8 
0x1d54555 jmp 0x181d545a2 
0x1d54557 mov rax, rdi 
0x1d5455a nop word ptr [rax + rax] 
0x1d54560 mov rcx, rbx 
0x1d54563 mov edx, dword ptr [rbx + 0x20] 
0x1d54566 xor r8d, r8d 
0x1d54569 cmp edx, 0x10 
0x1d5456c setl r8b 
0x1d54570 cmovge rax, rbx 
0x1d54574 shl r8d, 4 
0x1d54578 mov rbx, qword ptr [rbx + r8] 
0x1d5457c cmp byte ptr [rbx + 0x19], 0 
0x1d54580 je 0x181d54560 
0x1d54582 xor r8d, r8d 
0x1d54585 cmp edx, 0x10 
0x1d54588 setge r8b 
0x1d5458c movabs rsi, 0xaaaaaaaa00000000 
0x1d54596 or rsi, r8 
0x1d54599 mov rbx, rcx 
0x1d5459c cmp byte ptr [rax + 0x19], 0 
0x1d545a0 jne 0x181d545a8 
0x1d545a2 cmp dword ptr [rax + 0x20], 0x11 
0x1d545a6 jl 0x181d545ff 
0x1d545a8 cmp qword ptr [r13 + 0x278], r12 
0x1d545af je 0x181d55c18 
0x1d545b5 mov ecx, 0x30 
0x1d545ba call 0x18754641c 
0x1d545bf mov dword ptr [rax + 0x20], 0x10 
0x1d545c6 mov qword ptr [rax + 0x28], 0 
0x1d545ce mov qword ptr [rax], rdi 
0x1d545d1 mov qword ptr [rax + 8], rdi 
0x1d545d5 mov qword ptr [rax + 0x10], rdi 
0x1d545d9 mov word ptr [rax + 0x18], 0 
0x1d545df mov qword ptr [rbp + 0x3d0], rbx 
0x1d545e6 mov qword ptr [rbp + 0x3d8], rsi 
0x1d545ed lea rdx, [rbp + 0x3d0] 
0x1d545f4 mov rcx, r15 
0x1d545f7 mov r8, rax 
0x1d545fa call 0x18000d560 
0x1d545ff mov rbx, qword ptr [rax + 0x28] 
0x1d54603 mov dword ptr [rbp + 0x3a8], 0x10 
0x1d5460d lea rcx, [rip + 0x9e562c4] ; 0xbbaa8d8 
0x1d54614 lea rdx, [rbp + 0x3d0] 
0x1d5461b lea r8, [rbp + 0x3a8] 
0x1d54622 call 0x181d5bd80 
0x1d54627 mov rdx, qword ptr [rbp + 0x3d0] 
0x1d5462e add rdx, 0x28 
0x1d54632 mov rcx, rbx 
0x1d54635 mov r8b, 1 
0x1d54638 call 0x18427e130 
0x1d5463d mov rax, qword ptr [rip + 0x9e56294] ; 0xbbaa8d8 
0x1d54644 mov rcx, qword ptr [rax + 8] 
0x1d54648 movzx edx, byte ptr [rcx + 0x19] 
0x1d5464c test dl, dl 
0x1d5464e jne 0x181d5466d 
0x1d54650 xor edx, edx 
0x1d54652 cmp dword ptr [rcx + 0x20], 0x100 
0x1d54659 setl dl 
0x1d5465c cmovge rax, rcx 
0x1d54660 shl edx, 4 
0x1d54663 mov rcx, qword ptr [rcx + rdx] 
0x1d54667 cmp byte ptr [rcx + 0x19], 0 
0x1d5466b je 0x181d54650 
0x1d5466d cmp byte ptr [rax + 0x19], 0 
0x1d54671 jne 0x181d54796 
0x1d54677 cmp dword ptr [rax + 0x20], 0x100 
0x1d5467e jg 0x181d54796 
0x1d54684 mov rdi, qword ptr [r15] 
0x1d54687 mov rbx, qword ptr [rdi + 8] 
0x1d5468b cmp byte ptr [rbx + 0x19], 0 
0x1d5468f je 0x181d546a6 
0x1d54691 movabs rsi, 0xaaaaaaaa00000000 
0x1d5469b mov rax, rdi 
0x1d5469e cmp byte ptr [rax + 0x19], 0 
0x1d546a2 jne 0x181d54701 
0x1d546a4 jmp 0x181d546f8 
0x1d546a6 mov rax, rdi 
0x1d546a9 nop dword ptr [rax] 
0x1d546b0 mov rcx, rbx 
0x1d546b3 mov edx, dword ptr [rbx + 0x20] 
0x1d546b6 xor r8d, r8d 
0x1d546b9 cmp edx, 0x100 
0x1d546bf setl r8b 
0x1d546c3 cmovge rax, rbx 
0x1d546c7 shl r8d, 4 
0x1d546cb mov rbx, qword ptr [rbx + r8] 
0x1d546cf cmp byte ptr [rbx + 0x19], 0 
0x1d546d3 je 0x181d546b0 
0x1d546d5 xor r8d, r8d 
0x1d546d8 cmp edx, 0x100 
0x1d546de setge r8b 
0x1d546e2 movabs rsi, 0xaaaaaaaa00000000 
0x1d546ec or rsi, r8 
0x1d546ef mov rbx, rcx 
0x1d546f2 cmp byte ptr [rax + 0x19], 0 
0x1d546f6 jne 0x181d54701 
0x1d546f8 cmp dword ptr [rax + 0x20], 0x101 
0x1d546ff jl 0x181d54758 
0x1d54701 cmp qword ptr [r13 + 0x278], r12 
0x1d54708 je 0x181d55c18 
0x1d5470e mov ecx, 0x30 
0x1d54713 call 0x18754641c 
0x1d54718 mov dword ptr [rax + 0x20], 0x100 
0x1d5471f mov qword ptr [rax + 0x28], 0 
0x1d54727 mov qword ptr [rax], rdi 
0x1d5472a mov qword ptr [rax + 8], rdi 
0x1d5472e mov qword ptr [rax + 0x10], rdi 
0x1d54732 mov word ptr [rax + 0x18], 0 
0x1d54738 mov qword ptr [rbp + 0x3d0], rbx 
0x1d5473f mov qword ptr [rbp + 0x3d8], rsi 
0x1d54746 lea rdx, [rbp + 0x3d0] 
0x1d5474d mov rcx, r15 
0x1d54750 mov r8, rax 
0x1d54753 call 0x18000d560 
0x1d54758 mov rbx, qword ptr [rax + 0x28] 
0x1d5475c mov dword ptr [rbp + 0x3a8], 0x100 
0x1d54766 lea rcx, [rip + 0x9e5616b] ; 0xbbaa8d8 
0x1d5476d lea rdx, [rbp + 0x3d0] 
0x1d54774 lea r8, [rbp + 0x3a8] 
0x1d5477b call 0x181d5bd80 
0x1d54780 mov rdx, qword ptr [rbp + 0x3d0] 
0x1d54787 add rdx, 0x28 
0x1d5478b mov rcx, rbx 
0x1d5478e mov r8b, 1 
0x1d54791 call 0x18427e130 
0x1d54796 mov r14, qword ptr [rip + 0x9e5615b] ; 0xbbaa8f8 
0x1d5479d mov rax, qword ptr [r14 + 8] 
0x1d547a1 movzx ecx, byte ptr [rax + 0x19] 
0x1d547a5 mov rdx, r14 
0x1d547a8 test cl, cl 
0x1d547aa jne 0x181d547df 
0x1d547ac mov rdx, r14 
0x1d547af mov r8, rax 
0x1d547b2 nop word ptr cs:[rax + rax] 
0x1d547c0 xor r9d, r9d 
0x1d547c3 cmp dword ptr [r8 + 0x1c], 0 
0x1d547c8 setle r9b 
0x1d547cc cmovg rdx, r8 
0x1d547d0 shl r9d, 4 
0x1d547d4 mov r8, qword ptr [r8 + r9] 
0x1d547d8 cmp byte ptr [r8 + 0x19], 0 
0x1d547dd je 0x181d547c0 
0x1d547df cmp byte ptr [rdx + 0x19], 0 
0x1d547e3 jne 0x181d549c3 
0x1d547e9 cmp dword ptr [rdx + 0x1c], 1 
0x1d547ed jg 0x181d549c3 
0x1d547f3 mov rdi, qword ptr [r15] 
0x1d547f6 mov rbx, qword ptr [rdi + 8] 
0x1d547fa cmp byte ptr [rbx + 0x19], 0 
0x1d547fe je 0x181d54815 
0x1d54800 movabs r15, 0xaaaaaaaa00000000 
0x1d5480a mov rax, rdi 
0x1d5480d cmp byte ptr [rax + 0x19], 0 
0x1d54811 jne 0x181d54866 
0x1d54813 jmp 0x181d54860 
0x1d54815 mov rax, rdi 
0x1d54818 nop dword ptr [rax + rax] 
0x1d54820 mov rcx, rbx 
0x1d54823 mov edx, dword ptr [rbx + 0x20] 
0x1d54826 xor r8d, r8d 
0x1d54829 test edx, edx 
0x1d5482b setle r8b 
0x1d5482f cmovg rax, rbx 
0x1d54833 shl r8d, 4 
0x1d54837 mov rbx, qword ptr [rbx + r8] 
0x1d5483b cmp byte ptr [rbx + 0x19], 0 
0x1d5483f je 0x181d54820 
0x1d54841 xor r8d, r8d 
0x1d54844 test edx, edx 
0x1d54846 setg r8b 
0x1d5484a movabs r15, 0xaaaaaaaa00000000 
0x1d54854 or r15, r8 
0x1d54857 mov rbx, rcx 
0x1d5485a cmp byte ptr [rax + 0x19], 0 
0x1d5485e jne 0x181d54866 
0x1d54860 cmp dword ptr [rax + 0x20], 2 
0x1d54864 jl 0x181d548c8 
0x1d54866 cmp qword ptr [r13 + 0x278], r12 
0x1d5486d je 0x181d55c18 
0x1d54873 mov ecx, 0x30 
0x1d54878 call 0x18754641c 
0x1d5487d mov dword ptr [rax + 0x20], 1 
0x1d54884 mov qword ptr [rax + 0x28], 0 
0x1d5488c mov qword ptr [rax], rdi 
0x1d5488f mov qword ptr [rax + 8], rdi 
0x1d54893 mov qword ptr [rax + 0x10], rdi 
0x1d54897 mov word ptr [rax + 0x18], 0 
0x1d5489d mov qword ptr [rbp + 0x3d0], rbx 
0x1d548a4 mov qword ptr [rbp + 0x3d8], r15 
0x1d548ab lea rdx, [rbp + 0x3d0] 
0x1d548b2 mov rcx, qword ptr [rbp + 0x3c8] 
0x1d548b9 mov r8, rax 
0x1d548bc call 0x18000d560 
0x1d548c1 mov r14, qword ptr [rip + 0x9e56030] ; 0xbbaa8f8 
0x1d548c8 mov rdi, qword ptr [r14 + 8] 
0x1d548cc cmp byte ptr [rdi + 0x19], 0 
0x1d548d0 je 0x181d548eb 
0x1d548d2 movabs r15, 0xaaaaaaaa00000000 
0x1d548dc mov rcx, r14 
0x1d548df mov rbx, qword ptr [rax + 0x28] 
0x1d548e3 cmp byte ptr [rcx + 0x19], 0 
0x1d548e7 jne 0x181d5493d 
0x1d548e9 jmp 0x181d54937 
0x1d548eb mov rcx, r14 
0x1d548ee nop  
0x1d548f0 mov rdx, rdi 
0x1d548f3 mov r8d, dword ptr [rdi + 0x1c] 
0x1d548f7 xor r9d, r9d 
0x1d548fa test r8d, r8d 
0x1d548fd setle r9b 
0x1d54901 cmovg rcx, rdi 
0x1d54905 shl r9d, 4 
0x1d54909 mov rdi, qword ptr [rdi + r9] 
0x1d5490d cmp byte ptr [rdi + 0x19], 0 
0x1d54911 je 0x181d548f0 
0x1d54913 xor r9d, r9d 
0x1d54916 test r8d, r8d 
0x1d54919 setg r9b 
0x1d5491d movabs r15, 0xaaaaaaaa00000000 
0x1d54927 or r15, r9 
0x1d5492a mov rdi, rdx 
0x1d5492d mov rbx, qword ptr [rax + 0x28] 
0x1d54931 cmp byte ptr [rcx + 0x19], 0 
0x1d54935 jne 0x181d5493d 
0x1d54937 cmp dword ptr [rcx + 0x1c], 2 
0x1d5493b jl 0x181d549a1 
0x1d5493d movabs rax, 0x666666666666666 
0x1d54947 cmp qword ptr [rip + 0x9e55fb2], rax ; 0xbbaa900 
0x1d5494e je 0x181d55c18 
0x1d54954 mov ecx, 0x28 
0x1d54959 call 0x18754641c 
0x1d5495e mov dword ptr [rax + 0x1c], 1 
0x1d54965 mov byte ptr [rax + 0x20], 0 
0x1d54969 mov qword ptr [rax], r14 
0x1d5496c mov qword ptr [rax + 8], r14 
0x1d54970 mov qword ptr [rax + 0x10], r14 
0x1d54974 mov word ptr [rax + 0x18], 0 
0x1d5497a mov qword ptr [rbp + 0x3d0], rdi 
0x1d54981 mov qword ptr [rbp + 0x3d8], r15 
0x1d54988 lea rcx, [rip + 0x9e55f69] ; 0xbbaa8f8 
0x1d5498f lea rdx, [rbp + 0x3d0] 
0x1d54996 mov r8, rax 
0x1d54999 call 0x18000d560 
0x1d5499e mov rcx, rax 
0x1d549a1 movzx edx, byte ptr [rcx + 0x20] 
0x1d549a5 mov rcx, rbx 
0x1d549a8 call 0x18427e450 
0x1d549ad mov r14, qword ptr [rip + 0x9e55f44] ; 0xbbaa8f8 
0x1d549b4 mov rax, qword ptr [r14 + 8] 
0x1d549b8 movzx ecx, byte ptr [rax + 0x19] 
0x1d549bc mov r15, qword ptr [rbp + 0x3c8] 
0x1d549c3 mov rdx, r14 
0x1d549c6 test cl, cl 
0x1d549c8 jne 0x181d549ea 
0x1d549ca mov rdx, r14 
0x1d549cd nop dword ptr [rax] 
0x1d549d0 xor ecx, ecx 
0x1d549d2 cmp dword ptr [rax + 0x1c], 2 
0x1d549d6 setl cl 
0x1d549d9 cmovge rdx, rax 
0x1d549dd shl ecx, 4 
0x1d549e0 mov rax, qword ptr [rax + rcx] 
0x1d549e4 cmp byte ptr [rax + 0x19], 0 
0x1d549e8 je 0x181d549d0 
0x1d549ea cmp byte ptr [rdx + 0x19], 0 
0x1d549ee jne 0x181d54bc6 
0x1d549f4 cmp dword ptr [rdx + 0x1c], 2 
0x1d549f8 jg 0x181d54bc6 
0x1d549fe mov rdi, qword ptr [r15] 
0x1d54a01 mov rbx, qword ptr [rdi + 8] 
0x1d54a05 cmp byte ptr [rbx + 0x19], 0 
0x1d54a09 je 0x181d54a20 
0x1d54a0b movabs r15, 0xaaaaaaaa00000000 
0x1d54a15 mov rax, rdi 
0x1d54a18 cmp byte ptr [rax + 0x19], 0 
0x1d54a1c jne 0x181d54a78 
0x1d54a1e jmp 0x181d54a72 
0x1d54a20 mov rax, rdi 
0x1d54a23 nop word ptr cs:[rax + rax] 
0x1d54a30 mov rcx, rbx 
0x1d54a33 mov edx, dword ptr [rbx + 0x20] 
0x1d54a36 xor r8d, r8d 
0x1d54a39 cmp edx, 2 
0x1d54a3c setl r8b 
0x1d54a40 cmovge rax, rbx 
0x1d54a44 shl r8d, 4 
0x1d54a48 mov rbx, qword ptr [rbx + r8] 
0x1d54a4c cmp byte ptr [rbx + 0x19], 0 
0x1d54a50 je 0x181d54a30 
0x1d54a52 xor r8d, r8d 
0x1d54a55 cmp edx, 2 
0x1d54a58 setge r8b 
0x1d54a5c movabs r15, 0xaaaaaaaa00000000 
0x1d54a66 or r15, r8 
0x1d54a69 mov rbx, rcx 
0x1d54a6c cmp byte ptr [rax + 0x19], 0 
0x1d54a70 jne 0x181d54a78 
0x1d54a72 cmp dword ptr [rax + 0x20], 3 
0x1d54a76 jl 0x181d54ada 
0x1d54a78 cmp qword ptr [r13 + 0x278], r12 
0x1d54a7f je 0x181d55c18 
0x1d54a85 mov ecx, 0x30 
0x1d54a8a call 0x18754641c 
0x1d54a8f mov dword ptr [rax + 0x20], 2 
0x1d54a96 mov qword ptr [rax + 0x28], 0 
0x1d54a9e mov qword ptr [rax], rdi 
0x1d54aa1 mov qword ptr [rax + 8], rdi 
0x1d54aa5 mov qword ptr [rax + 0x10], rdi 
0x1d54aa9 mov word ptr [rax + 0x18], 0 
0x1d54aaf mov qword ptr [rbp + 0x3d0], rbx 
0x1d54ab6 mov qword ptr [rbp + 0x3d8], r15 
0x1d54abd lea rdx, [rbp + 0x3d0] 
0x1d54ac4 mov rcx, qword ptr [rbp + 0x3c8] 
0x1d54acb mov r8, rax 
0x1d54ace call 0x18000d560 
0x1d54ad3 mov r14, qword ptr [rip + 0x9e55e1e] ; 0xbbaa8f8 
0x1d54ada mov rdi, qword ptr [r14 + 8] 
0x1d54ade cmp byte ptr [rdi + 0x19], 0 
0x1d54ae2 je 0x181d54afd 
0x1d54ae4 movabs r15, 0xaaaaaaaa00000000 
0x1d54aee mov rcx, r14 
0x1d54af1 mov rbx, qword ptr [rax + 0x28] 
0x1d54af5 cmp byte ptr [rcx + 0x19], 0 
0x1d54af9 jne 0x181d54b4f 
0x1d54afb jmp 0x181d54b49 
0x1d54afd mov rcx, r14 
0x1d54b00 mov rdx, rdi 
0x1d54b03 mov r8d, dword ptr [rdi + 0x1c] 
0x1d54b07 xor r9d, r9d 
0x1d54b0a cmp r8d, 2 
0x1d54b0e setl r9b 
0x1d54b12 cmovge rcx, rdi 
0x1d54b16 shl r9d, 4 
0x1d54b1a mov rdi, qword ptr [rdi + r9] 
0x1d54b1e cmp byte ptr [rdi + 0x19], 0 
0x1d54b22 je 0x181d54b00 
0x1d54b24 xor r9d, r9d 
0x1d54b27 cmp r8d, 2 
0x1d54b2b setge r9b 
0x1d54b2f movabs r15, 0xaaaaaaaa00000000 
0x1d54b39 or r15, r9 
0x1d54b3c mov rdi, rdx 
0x1d54b3f mov rbx, qword ptr [rax + 0x28] 
0x1d54b43 cmp byte ptr [rcx + 0x19], 0 
0x1d54b47 jne 0x181d54b4f 
0x1d54b49 cmp dword ptr [rcx + 0x1c], 3 
0x1d54b4d jl 0x181d54bb3 
0x1d54b4f movabs rax, 0x666666666666666 
0x1d54b59 cmp qword ptr [rip + 0x9e55da0], rax ; 0xbbaa900 
0x1d54b60 je 0x181d55c18 
0x1d54b66 mov ecx, 0x28 
0x1d54b6b call 0x18754641c 
0x1d54b70 mov dword ptr [rax + 0x1c], 2 
0x1d54b77 mov byte ptr [rax + 0x20], 0 
0x1d54b7b mov qword ptr [rax], r14 
0x1d54b7e mov qword ptr [rax + 8], r14 
0x1d54b82 mov qword ptr [rax + 0x10], r14 
0x1d54b86 mov word ptr [rax + 0x18], 0 
0x1d54b8c mov qword ptr [rbp + 0x3d0], rdi 
0x1d54b93 mov qword ptr [rbp + 0x3d8], r15 
0x1d54b9a lea rcx, [rip + 0x9e55d57] ; 0xbbaa8f8 
0x1d54ba1 lea rdx, [rbp + 0x3d0] 
0x1d54ba8 mov r8, rax 
0x1d54bab call 0x18000d560 
0x1d54bb0 mov rcx, rax 
0x1d54bb3 movzx edx, byte ptr [rcx + 0x20] 
0x1d54bb7 mov rcx, rbx 
0x1d54bba call 0x18427e450 
0x1d54bbf mov r15, qword ptr [rbp + 0x3c8] 
0x1d54bc6 mov r14, qword ptr [rip + 0x9e55d1b] ; 0xbbaa8e8 
0x1d54bcd mov rcx, qword ptr [r14 + 8] 
0x1d54bd1 cmp byte ptr [rcx + 0x19], 0 
0x1d54bd5 mov rax, r14 
0x1d54bd8 jne 0x181d54bfa 
0x1d54bda mov rax, r14 
0x1d54bdd nop dword ptr [rax] 
0x1d54be0 xor edx, edx 
0x1d54be2 cmp dword ptr [rcx + 0x1c], 0 
0x1d54be6 setle dl 
0x1d54be9 cmovg rax, rcx 
0x1d54bed shl edx, 4 
0x1d54bf0 mov rcx, qword ptr [rcx + rdx] 
0x1d54bf4 cmp byte ptr [rcx + 0x19], 0 
0x1d54bf8 je 0x181d54be0 
0x1d54bfa cmp byte ptr [rax + 0x19], 0 
0x1d54bfe jne 0x181d54c0a 
0x1d54c00 cmp dword ptr [rax + 0x1c], 1 
0x1d54c04 jle 0x181d55232 
0x1d54c0a mov rdi, qword ptr [r15] 
0x1d54c0d mov rbx, qword ptr [rdi + 8] 
0x1d54c11 cmp byte ptr [rbx + 0x19], 0 
0x1d54c15 je 0x181d54c2c 
0x1d54c17 movabs rsi, 0xaaaaaaaa00000000 
0x1d54c21 mov rax, rdi 
0x1d54c24 cmp byte ptr [rax + 0x19], 0 
0x1d54c28 jne 0x181d54c76 
0x1d54c2a jmp 0x181d54c70 
0x1d54c2c mov rax, rdi 
0x1d54c2f nop  
0x1d54c30 mov rcx, rbx 
0x1d54c33 mov edx, dword ptr [rbx + 0x20] 
0x1d54c36 xor r8d, r8d 
0x1d54c39 test edx, edx 
0x1d54c3b setle r8b 
0x1d54c3f cmovg rax, rbx 
0x1d54c43 shl r8d, 4 
0x1d54c47 mov rbx, qword ptr [rbx + r8] 
0x1d54c4b cmp byte ptr [rbx + 0x19], 0 
0x1d54c4f je 0x181d54c30 
0x1d54c51 xor r8d, r8d 
0x1d54c54 test edx, edx 
0x1d54c56 setg r8b 
0x1d54c5a movabs rsi, 0xaaaaaaaa00000000 
0x1d54c64 or rsi, r8 
0x1d54c67 mov rbx, rcx 
0x1d54c6a cmp byte ptr [rax + 0x19], 0 
0x1d54c6e jne 0x181d54c76 
0x1d54c70 cmp dword ptr [rax + 0x20], 2 
0x1d54c74 jl 0x181d54ccd 
0x1d54c76 cmp qword ptr [r13 + 0x278], r12 
0x1d54c7d je 0x181d55c18 
0x1d54c83 mov ecx, 0x30 
0x1d54c88 call 0x18754641c 
0x1d54c8d mov dword ptr [rax + 0x20], 1 
0x1d54c94 mov qword ptr [rax + 0x28], 0 
0x1d54c9c mov qword ptr [rax], rdi 
0x1d54c9f mov qword ptr [rax + 8], rdi 
0x1d54ca3 mov qword ptr [rax + 0x10], rdi 
0x1d54ca7 mov word ptr [rax + 0x18], 0 
0x1d54cad mov qword ptr [rbp + 0x3d0], rbx 
0x1d54cb4 mov qword ptr [rbp + 0x3d8], rsi 
0x1d54cbb lea rdx, [rbp + 0x3d0] 
0x1d54cc2 mov rcx, r15 
0x1d54cc5 mov r8, rax 
0x1d54cc8 call 0x18000d560 
0x1d54ccd mov rcx, qword ptr [rax + 0x28] 
0x1d54cd1 mov eax, dword ptr [rip + 0x9af8931] ; 0xb84d608 
0x1d54cd7 mov dword ptr [rbp + 0x2b8], eax 
0x1d54cdd mov rax, qword ptr [rip + 0x9af8928] ; 0xb84d60c 
0x1d54ce4 mov qword ptr [rbp + 0x2bc], rax 
0x1d54ceb movzx eax, word ptr [rip + 0x9af8922] ; 0xb84d614 
0x1d54cf2 mov word ptr [rbp + 0x2c4], ax 
0x1d54cf9 lea rdx, [rbp + 0x2b8] 
0x1d54d00 call 0x18427e350 
0x1d54d05 mov r14, qword ptr [rip + 0x9e55bdc] ; 0xbbaa8e8 
0x1d54d0c mov rcx, qword ptr [r14 + 8] 
0x1d54d10 cmp byte ptr [rcx + 0x19], 0 
0x1d54d14 mov rax, r14 
0x1d54d17 jne 0x181d54d3a 
0x1d54d19 mov rax, r14 
0x1d54d1c nop dword ptr [rax] 
0x1d54d20 xor edx, edx 
0x1d54d22 cmp dword ptr [rcx + 0x1c], 2 
0x1d54d26 setl dl 
0x1d54d29 cmovge rax, rcx 
0x1d54d2d shl edx, 4 
0x1d54d30 mov rcx, qword ptr [rcx + rdx] 
0x1d54d34 cmp byte ptr [rcx + 0x19], 0 
0x1d54d38 je 0x181d54d20 
0x1d54d3a cmp byte ptr [rax + 0x19], 0 
0x1d54d3e jne 0x181d54d4a 
0x1d54d40 cmp dword ptr [rax + 0x1c], 2 
0x1d54d44 jle 0x181d5525f 
0x1d54d4a mov rdi, qword ptr [r15] 
0x1d54d4d mov rbx, qword ptr [rdi + 8] 
0x1d54d51 cmp byte ptr [rbx + 0x19], 0 
0x1d54d55 je 0x181d54d6c 
0x1d54d57 movabs rsi, 0xaaaaaaaa00000000 
0x1d54d61 mov rax, rdi 
0x1d54d64 cmp byte ptr [rax + 0x19], 0 
0x1d54d68 jne 0x181d54db8 
0x1d54d6a jmp 0x181d54db2 
0x1d54d6c mov rax, rdi 
0x1d54d6f nop  
0x1d54d70 mov rcx, rbx 
0x1d54d73 mov edx, dword ptr [rbx + 0x20] 
0x1d54d76 xor r8d, r8d 
0x1d54d79 cmp edx, 2 
0x1d54d7c setl r8b 
0x1d54d80 cmovge rax, rbx 
0x1d54d84 shl r8d, 4 
0x1d54d88 mov rbx, qword ptr [rbx + r8] 
0x1d54d8c cmp byte ptr [rbx + 0x19], 0 
0x1d54d90 je 0x181d54d70 
0x1d54d92 xor r8d, r8d 
0x1d54d95 cmp edx, 2 
0x1d54d98 setge r8b 
0x1d54d9c movabs rsi, 0xaaaaaaaa00000000 
0x1d54da6 or rsi, r8 
0x1d54da9 mov rbx, rcx 
0x1d54dac cmp byte ptr [rax + 0x19], 0 
0x1d54db0 jne 0x181d54db8 
0x1d54db2 cmp dword ptr [rax + 0x20], 3 
0x1d54db6 jl 0x181d54e0f 
0x1d54db8 cmp qword ptr [r13 + 0x278], r12 
0x1d54dbf je 0x181d55c18 
0x1d54dc5 mov ecx, 0x30 
0x1d54dca call 0x18754641c 
0x1d54dcf mov dword ptr [rax + 0x20], 2 
0x1d54dd6 mov qword ptr [rax + 0x28], 0 
0x1d54dde mov qword ptr [rax], rdi 
0x1d54de1 mov qword ptr [rax + 8], rdi 
0x1d54de5 mov qword ptr [rax + 0x10], rdi 
0x1d54de9 mov word ptr [rax + 0x18], 0 
0x1d54def mov qword ptr [rbp + 0x3d0], rbx 
0x1d54df6 mov qword ptr [rbp + 0x3d8], rsi 
0x1d54dfd lea rdx, [rbp + 0x3d0] 
0x1d54e04 mov rcx, r15 
0x1d54e07 mov r8, rax 
0x1d54e0a call 0x18000d560 
0x1d54e0f mov rcx, qword ptr [rax + 0x28] 
0x1d54e13 mov eax, dword ptr [rip + 0x9af87ef] ; 0xb84d608 
0x1d54e19 mov dword ptr [rbp + 0x2d8], eax 
0x1d54e1f mov rax, qword ptr [rip + 0x9af87e6] ; 0xb84d60c 
0x1d54e26 mov qword ptr [rbp + 0x2dc], rax 
0x1d54e2d movzx eax, word ptr [rip + 0x9af87e0] ; 0xb84d614 
0x1d54e34 mov word ptr [rbp + 0x2e4], ax 
0x1d54e3b lea rdx, [rbp + 0x2d8] 
0x1d54e42 call 0x18427e350 
0x1d54e47 mov r14, qword ptr [rip + 0x9e55a9a] ; 0xbbaa8e8 
0x1d54e4e mov rcx, qword ptr [r14 + 8] 
0x1d54e52 cmp byte ptr [rcx + 0x19], 0 
0x1d54e56 mov rax, r14 
0x1d54e59 jne 0x181d54e7a 
0x1d54e5b mov rax, r14 
0x1d54e5e nop  
0x1d54e60 xor edx, edx 
0x1d54e62 cmp dword ptr [rcx + 0x1c], 4 
0x1d54e66 setl dl 
0x1d54e69 cmovge rax, rcx 
0x1d54e6d shl edx, 4 
0x1d54e70 mov rcx, qword ptr [rcx + rdx] 
0x1d54e74 cmp byte ptr [rcx + 0x19], 0 
0x1d54e78 je 0x181d54e60 
0x1d54e7a cmp byte ptr [rax + 0x19], 0 
0x1d54e7e jne 0x181d54e8a 
0x1d54e80 cmp dword ptr [rax + 0x1c], 4 
0x1d54e84 jle 0x181d5528c 
0x1d54e8a mov rdi, qword ptr [r15] 
0x1d54e8d mov rbx, qword ptr [rdi + 8] 
0x1d54e91 cmp byte ptr [rbx + 0x19], 0 
0x1d54e95 je 0x181d54eac 
0x1d54e97 movabs rsi, 0xaaaaaaaa00000000 
0x1d54ea1 mov rax, rdi 
0x1d54ea4 cmp byte ptr [rax + 0x19], 0 
0x1d54ea8 jne 0x181d54ef8 
0x1d54eaa jmp 0x181d54ef2 
0x1d54eac mov rax, rdi 
0x1d54eaf nop  
0x1d54eb0 mov rcx, rbx 
0x1d54eb3 mov edx, dword ptr [rbx + 0x20] 
0x1d54eb6 xor r8d, r8d 
0x1d54eb9 cmp edx, 4 
0x1d54ebc setl r8b 
0x1d54ec0 cmovge rax, rbx 
0x1d54ec4 shl r8d, 4 
0x1d54ec8 mov rbx, qword ptr [rbx + r8] 
0x1d54ecc cmp byte ptr [rbx + 0x19], 0 
0x1d54ed0 je 0x181d54eb0 
0x1d54ed2 xor r8d, r8d 
0x1d54ed5 cmp edx, 4 
0x1d54ed8 setge r8b 
0x1d54edc movabs rsi, 0xaaaaaaaa00000000 
0x1d54ee6 or rsi, r8 
0x1d54ee9 mov rbx, rcx 
0x1d54eec cmp byte ptr [rax + 0x19], 0 
0x1d54ef0 jne 0x181d54ef8 
0x1d54ef2 cmp dword ptr [rax + 0x20], 5 
0x1d54ef6 jl 0x181d54f4f 
0x1d54ef8 cmp qword ptr [r13 + 0x278], r12 
0x1d54eff je 0x181d55c18 
0x1d54f05 mov ecx, 0x30 
0x1d54f0a call 0x18754641c 
0x1d54f0f mov dword ptr [rax + 0x20], 4 
0x1d54f16 mov qword ptr [rax + 0x28], 0 
0x1d54f1e mov qword ptr [rax], rdi 
0x1d54f21 mov qword ptr [rax + 8], rdi 
0x1d54f25 mov qword ptr [rax + 0x10], rdi 
0x1d54f29 mov word ptr [rax + 0x18], 0 
0x1d54f2f mov qword ptr [rbp + 0x3d0], rbx 
0x1d54f36 mov qword ptr [rbp + 0x3d8], rsi 
0x1d54f3d lea rdx, [rbp + 0x3d0] 
0x1d54f44 mov rcx, r15 
0x1d54f47 mov r8, rax 
0x1d54f4a call 0x18000d560 
0x1d54f4f mov rcx, qword ptr [rax + 0x28] 
0x1d54f53 mov eax, dword ptr [rip + 0x9af86af] ; 0xb84d608 
0x1d54f59 mov dword ptr [rbp + 0x2f8], eax 
0x1d54f5f mov rax, qword ptr [rip + 0x9af86a6] ; 0xb84d60c 
0x1d54f66 mov qword ptr [rbp + 0x2fc], rax 
0x1d54f6d movzx eax, word ptr [rip + 0x9af86a0] ; 0xb84d614 
0x1d54f74 mov word ptr [rbp + 0x304], ax 
0x1d54f7b lea rdx, [rbp + 0x2f8] 
0x1d54f82 call 0x18427e350 
0x1d54f87 mov r14, qword ptr [rip + 0x9e5595a] ; 0xbbaa8e8 
0x1d54f8e mov rcx, qword ptr [r14 + 8] 
0x1d54f92 cmp byte ptr [rcx + 0x19], 0 
0x1d54f96 mov rax, r14 
0x1d54f99 jne 0x181d54fba 
0x1d54f9b mov rax, r14 
0x1d54f9e nop  
0x1d54fa0 xor edx, edx 
0x1d54fa2 cmp dword ptr [rcx + 0x1c], 0x10 
0x1d54fa6 setl dl 
0x1d54fa9 cmovge rax, rcx 
0x1d54fad shl edx, 4 
0x1d54fb0 mov rcx, qword ptr [rcx + rdx] 
0x1d54fb4 cmp byte ptr [rcx + 0x19], 0 
0x1d54fb8 je 0x181d54fa0 
0x1d54fba cmp byte ptr [rax + 0x19], 0 
0x1d54fbe jne 0x181d54fca 
0x1d54fc0 cmp dword ptr [rax + 0x1c], 0x10 
0x1d54fc4 jle 0x181d552b9 
0x1d54fca mov rdi, qword ptr [r15] 
0x1d54fcd mov rbx, qword ptr [rdi + 8] 
0x1d54fd1 cmp byte ptr [rbx + 0x19], 0 
0x1d54fd5 je 0x181d54fec 
0x1d54fd7 movabs rsi, 0xaaaaaaaa00000000 
0x1d54fe1 mov rax, rdi 
0x1d54fe4 cmp byte ptr [rax + 0x19], 0 
0x1d54fe8 jne 0x181d55038 
0x1d54fea jmp 0x181d55032 
0x1d54fec mov rax, rdi 
0x1d54fef nop  
0x1d54ff0 mov rcx, rbx 
0x1d54ff3 mov edx, dword ptr [rbx + 0x20] 
0x1d54ff6 xor r8d, r8d 
0x1d54ff9 cmp edx, 0x10 
0x1d54ffc setl r8b 
0x1d55000 cmovge rax, rbx 
0x1d55004 shl r8d, 4 
0x1d55008 mov rbx, qword ptr [rbx + r8] 
0x1d5500c cmp byte ptr [rbx + 0x19], 0 
0x1d55010 je 0x181d54ff0 
0x1d55012 xor r8d, r8d 
0x1d55015 cmp edx, 0x10 
0x1d55018 setge r8b 
0x1d5501c movabs rsi, 0xaaaaaaaa00000000 
0x1d55026 or rsi, r8 
0x1d55029 mov rbx, rcx 
0x1d5502c cmp byte ptr [rax + 0x19], 0 
0x1d55030 jne 0x181d55038 
0x1d55032 cmp dword ptr [rax + 0x20], 0x11 
0x1d55036 jl 0x181d5508f 
0x1d55038 cmp qword ptr [r13 + 0x278], r12 
0x1d5503f je 0x181d55c18 
0x1d55045 mov ecx, 0x30 
0x1d5504a call 0x18754641c 
0x1d5504f mov dword ptr [rax + 0x20], 0x10 
0x1d55056 mov qword ptr [rax + 0x28], 0 
0x1d5505e mov qword ptr [rax], rdi 
0x1d55061 mov qword ptr [rax + 8], rdi 
0x1d55065 mov qword ptr [rax + 0x10], rdi 
0x1d55069 mov word ptr [rax + 0x18], 0 
0x1d5506f mov qword ptr [rbp + 0x3d0], rbx 
0x1d55076 mov qword ptr [rbp + 0x3d8], rsi 
0x1d5507d lea rdx, [rbp + 0x3d0] 
0x1d55084 mov rcx, r15 
0x1d55087 mov r8, rax 
0x1d5508a call 0x18000d560 
0x1d5508f mov rcx, qword ptr [rax + 0x28] 
0x1d55093 mov eax, dword ptr [rip + 0x9af856f] ; 0xb84d608 
0x1d55099 mov dword ptr [rbp + 0x318], eax 
0x1d5509f mov rax, qword ptr [rip + 0x9af8566] ; 0xb84d60c 
0x1d550a6 mov qword ptr [rbp + 0x31c], rax 
0x1d550ad movzx eax, word ptr [rip + 0x9af8560] ; 0xb84d614 
0x1d550b4 mov word ptr [rbp + 0x324], ax 
0x1d550bb lea rdx, [rbp + 0x318] 
0x1d550c2 call 0x18427e350 
0x1d550c7 mov rbx, qword ptr [rip + 0x9e5581a] ; 0xbbaa8e8 
0x1d550ce mov rcx, qword ptr [rbx + 8] 
0x1d550d2 cmp byte ptr [rcx + 0x19], 0 
0x1d550d6 mov rax, rbx 
0x1d550d9 jne 0x181d550fd 
0x1d550db mov rax, rbx 
0x1d550de nop  
0x1d550e0 xor edx, edx 
0x1d550e2 cmp dword ptr [rcx + 0x1c], 0x80 
0x1d550e9 setl dl 
0x1d550ec cmovge rax, rcx 
0x1d550f0 shl edx, 4 
0x1d550f3 mov rcx, qword ptr [rcx + rdx] 
0x1d550f7 cmp byte ptr [rcx + 0x19], 0 
0x1d550fb je 0x181d550e0 
0x1d550fd cmp byte ptr [rax + 0x19], 0 
0x1d55101 jne 0x181d55110 
0x1d55103 cmp dword ptr [rax + 0x1c], 0x80 
0x1d5510a jle 0x181d552e6 
0x1d55110 mov rdi, qword ptr [r15] 
0x1d55113 mov rbx, qword ptr [rdi + 8] 
0x1d55117 cmp byte ptr [rbx + 0x19], 0 
0x1d5511b je 0x181d55132 
0x1d5511d movabs rsi, 0xaaaaaaaa00000000 
0x1d55127 mov rax, rdi 
0x1d5512a cmp byte ptr [rax + 0x19], 0 
0x1d5512e jne 0x181d5518e 
0x1d55130 jmp 0x181d55185 
0x1d55132 mov rax, rdi 
0x1d55135 nop word ptr cs:[rax + rax] 
0x1d55140 mov rcx, rbx 
0x1d55143 mov edx, dword ptr [rbx + 0x20] 
0x1d55146 xor r8d, r8d 
0x1d55149 cmp edx, 0x80 
0x1d5514f setl r8b 
0x1d55153 cmovge rax, rbx 
0x1d55157 shl r8d, 4 
0x1d5515b mov rbx, qword ptr [rbx + r8] 
0x1d5515f cmp byte ptr [rbx + 0x19], 0 
0x1d55163 je 0x181d55140 
0x1d55165 xor r8d, r8d 
0x1d55168 cmp edx, 0x7f 
0x1d5516b setg r8b 
0x1d5516f movabs rsi, 0xaaaaaaaa00000000 
0x1d55179 or rsi, r8 
0x1d5517c mov rbx, rcx 
0x1d5517f cmp byte ptr [rax + 0x19], 0 
0x1d55183 jne 0x181d5518e 
0x1d55185 cmp dword ptr [rax + 0x20], 0x81 
0x1d5518c jl 0x181d551e5 
0x1d5518e cmp qword ptr [r13 + 0x278], r12 
0x1d55195 je 0x181d55c18 
0x1d5519b mov ecx, 0x30 
0x1d551a0 call 0x18754641c 
0x1d551a5 mov dword ptr [rax + 0x20], 0x80 
0x1d551ac mov qword ptr [rax + 0x28], 0 
0x1d551b4 mov qword ptr [rax], rdi 
0x1d551b7 mov qword ptr [rax + 8], rdi 
0x1d551bb mov qword ptr [rax + 0x10], rdi 
0x1d551bf mov word ptr [rax + 0x18], 0 
0x1d551c5 mov qword ptr [rbp + 0x3d0], rbx 
0x1d551cc mov qword ptr [rbp + 0x3d8], rsi 
0x1d551d3 lea rdx, [rbp + 0x3d0] 
0x1d551da mov rcx, r15 
0x1d551dd mov r8, rax 
0x1d551e0 call 0x18000d560 
0x1d551e5 mov rcx, qword ptr [rax + 0x28] 
0x1d551e9 mov eax, dword ptr [rip + 0x9af8419] ; 0xb84d608 
0x1d551ef mov dword ptr [rbp + 0x338], eax 
0x1d551f5 mov rax, qword ptr [rip + 0x9af8410] ; 0xb84d60c 
0x1d551fc mov qword ptr [rbp + 0x33c], rax 
0x1d55203 movzx eax, word ptr [rip + 0x9af840a] ; 0xb84d614 
0x1d5520a mov word ptr [rbp + 0x344], ax 
0x1d55211 lea rdx, [rbp + 0x338] 
0x1d55218 call 0x18427e350 
0x1d5521d nop  
0x1d5521e add rsp, 0x468 
0x1d55225 pop rbx 
0x1d55226 pop rdi 
0x1d55227 pop rsi 
0x1d55228 pop r12 
0x1d5522a pop r13 
0x1d5522c pop r14 
0x1d5522e pop r15 
0x1d55230 pop rbp 
0x1d55231 ret  
0x1d55232 mov rdi, qword ptr [r15] 
0x1d55235 mov rbx, qword ptr [rdi + 8] 
0x1d55239 cmp byte ptr [rbx + 0x19], 0 
0x1d5523d je 0x181d55314 
0x1d55243 movabs r15, 0xaaaaaaaa00000000 
0x1d5524d mov rax, rdi 
0x1d55250 cmp byte ptr [rax + 0x19], 0 
0x1d55254 jne 0x181d55366 
0x1d5525a jmp 0x181d55360 
0x1d5525f mov rdi, qword ptr [r15] 
0x1d55262 mov rbx, qword ptr [rdi + 8] 
0x1d55266 cmp byte ptr [rbx + 0x19], 0 
0x1d5526a je 0x181d554dc 
0x1d55270 movabs r15, 0xaaaaaaaa00000000 
0x1d5527a mov rax, rdi 
0x1d5527d cmp byte ptr [rax + 0x19], 0 
0x1d55281 jne 0x181d55528 
0x1d55287 jmp 0x181d55522 
0x1d5528c mov rdi, qword ptr [r15] 
0x1d5528f mov rbx, qword ptr [rdi + 8] 
0x1d55293 cmp byte ptr [rbx + 0x19], 0 
0x1d55297 je 0x181d5569e 
0x1d5529d movabs r15, 0xaaaaaaaa00000000 
0x1d552a7 mov rax, rdi 
0x1d552aa cmp byte ptr [rax + 0x19], 0 
0x1d552ae jne 0x181d556f8 
0x1d552b4 jmp 0x181d556f2 
0x1d552b9 mov rdi, qword ptr [r15] 
0x1d552bc mov rbx, qword ptr [rdi + 8] 
0x1d552c0 cmp byte ptr [rbx + 0x19], 0 
0x1d552c4 je 0x181d5586e 
0x1d552ca movabs r15, 0xaaaaaaaa00000000 
0x1d552d4 mov rax, rdi 
0x1d552d7 cmp byte ptr [rax + 0x19], 0 
0x1d552db jne 0x181d558c8 
0x1d552e1 jmp 0x181d558c2 
0x1d552e6 mov rdi, qword ptr [r15] 
0x1d552e9 mov r14, qword ptr [rdi + 8] 
0x1d552ed cmp byte ptr [r14 + 0x19], 0 
0x1d552f2 je 0x181d55a3e 
0x1d552f8 movabs r15, 0xaaaaaaaa00000000 
0x1d55302 mov rax, rdi 
0x1d55305 cmp byte ptr [rax + 0x19], 0 
0x1d55309 jne 0x181d55aa0 
0x1d5530f jmp 0x181d55a97 
0x1d55314 mov rax, rdi 
0x1d55317 nop word ptr [rax + rax] 
0x1d55320 mov rcx, rbx 
0x1d55323 mov edx, dword ptr [rbx + 0x20] 
0x1d55326 xor r8d, r8d 
0x1d55329 test edx, edx 
0x1d5532b setle r8b 
0x1d5532f cmovg rax, rbx 
0x1d55333 shl r8d, 4 
0x1d55337 mov rbx, qword ptr [rbx + r8] 
0x1d5533b cmp byte ptr [rbx + 0x19], 0 
0x1d5533f je 0x181d55320 
0x1d55341 xor r8d, r8d 
0x1d55344 test edx, edx 
0x1d55346 setg r8b 
0x1d5534a movabs r15, 0xaaaaaaaa00000000 
0x1d55354 or r15, r8 
0x1d55357 mov rbx, rcx 
0x1d5535a cmp byte ptr [rax + 0x19], 0 
0x1d5535e jne 0x181d55366 
0x1d55360 cmp dword ptr [rax + 0x20], 2 
0x1d55364 jl 0x181d553c8 
0x1d55366 cmp qword ptr [r13 + 0x278], r12 
0x1d5536d je 0x181d55c18 
0x1d55373 mov ecx, 0x30 
0x1d55378 call 0x18754641c 
0x1d5537d mov dword ptr [rax + 0x20], 1 
0x1d55384 mov qword ptr [rax + 0x28], 0 
0x1d5538c mov qword ptr [rax], rdi 
0x1d5538f mov qword ptr [rax + 8], rdi 
0x1d55393 mov qword ptr [rax + 0x10], rdi 
0x1d55397 mov word ptr [rax + 0x18], 0 
0x1d5539d mov qword ptr [rbp + 0x3d0], rbx 
0x1d553a4 mov qword ptr [rbp + 0x3d8], r15 
0x1d553ab lea rdx, [rbp + 0x3d0] 
0x1d553b2 mov rcx, qword ptr [rbp + 0x3c8] 
0x1d553b9 mov r8, rax 
0x1d553bc call 0x18000d560 
0x1d553c1 mov r14, qword ptr [rip + 0x9e55520] ; 0xbbaa8e8 
0x1d553c8 mov rdi, qword ptr [r14 + 8] 
0x1d553cc cmp byte ptr [rdi + 0x19], 0 
0x1d553d0 je 0x181d553eb 
0x1d553d2 movabs r15, 0xaaaaaaaa00000000 
0x1d553dc mov rcx, r14 
0x1d553df mov rbx, qword ptr [rax + 0x28] 
0x1d553e3 cmp byte ptr [rcx + 0x19], 0 
0x1d553e7 jne 0x181d5543d 
0x1d553e9 jmp 0x181d55437 
0x1d553eb mov rcx, r14 
0x1d553ee nop  
0x1d553f0 mov rdx, rdi 
0x1d553f3 mov r8d, dword ptr [rdi + 0x1c] 
0x1d553f7 xor r9d, r9d 
0x1d553fa test r8d, r8d 
0x1d553fd setle r9b 
0x1d55401 cmovg rcx, rdi 
0x1d55405 shl r9d, 4 
0x1d55409 mov rdi, qword ptr [rdi + r9] 
0x1d5540d cmp byte ptr [rdi + 0x19], 0 
0x1d55411 je 0x181d553f0 
0x1d55413 xor r9d, r9d 
0x1d55416 test r8d, r8d 
0x1d55419 setg r9b 
0x1d5541d movabs r15, 0xaaaaaaaa00000000 
0x1d55427 or r15, r9 
0x1d5542a mov rdi, rdx 
0x1d5542d mov rbx, qword ptr [rax + 0x28] 
0x1d55431 cmp byte ptr [rcx + 0x19], 0 
0x1d55435 jne 0x181d5543d 
0x1d55437 cmp dword ptr [rcx + 0x1c], 2 
0x1d5543b jl 0x181d554a2 
0x1d5543d cmp qword ptr [rip + 0x9e554ac], r12 ; 0xbbaa8f0 
0x1d55444 je 0x181d55c18 
0x1d5544a mov ecx, 0x30 
0x1d5544f call 0x18754641c 
0x1d55454 mov qword ptr [rax + 0x1c], 1 
0x1d5545c mov word ptr [rax + 0x24], 0xffff 
0x1d55462 mov qword ptr [rax + 0x26], 0 
0x1d5546a mov qword ptr [rax], r14 
0x1d5546d mov qword ptr [rax + 8], r14 
0x1d55471 mov qword ptr [rax + 0x10], r14 
0x1d55475 mov word ptr [rax + 0x18], 0 
0x1d5547b mov qword ptr [rbp + 0x3d0], rdi 
0x1d55482 mov qword ptr [rbp + 0x3d8], r15 
0x1d55489 lea rcx, [rip + 0x9e55458] ; 0xbbaa8e8 
0x1d55490 lea rdx, [rbp + 0x3d0] 
0x1d55497 mov r8, rax 
0x1d5549a call 0x18000d560 
0x1d5549f mov rcx, rax 
0x1d554a2 mov eax, dword ptr [rcx + 0x20] 
0x1d554a5 mov dword ptr [rbp + 0x2a8], eax 
0x1d554ab mov rax, qword ptr [rcx + 0x24] 
0x1d554af mov qword ptr [rbp + 0x2ac], rax 
0x1d554b6 movzx eax, word ptr [rcx + 0x2c] 
0x1d554ba mov word ptr [rbp + 0x2b4], ax 
0x1d554c1 lea rdx, [rbp + 0x2a8] 
0x1d554c8 mov rcx, rbx 
0x1d554cb call 0x18427e350 
0x1d554d0 mov r15, qword ptr [rbp + 0x3c8] 
0x1d554d7 jmp 0x181d54d05 
0x1d554dc mov rax, rdi 
0x1d554df nop  
0x1d554e0 mov rcx, rbx 
0x1d554e3 mov edx, dword ptr [rbx + 0x20] 
0x1d554e6 xor r8d, r8d 
0x1d554e9 cmp edx, 2 
0x1d554ec setl r8b 
0x1d554f0 cmovge rax, rbx 
0x1d554f4 shl r8d, 4 
0x1d554f8 mov rbx, qword ptr [rbx + r8] 
0x1d554fc cmp byte ptr [rbx + 0x19], 0 
0x1d55500 je 0x181d554e0 
0x1d55502 xor r8d, r8d 
0x1d55505 cmp edx, 2 
0x1d55508 setge r8b 
0x1d5550c movabs r15, 0xaaaaaaaa00000000 
0x1d55516 or r15, r8 
0x1d55519 mov rbx, rcx 
0x1d5551c cmp byte ptr [rax + 0x19], 0 
0x1d55520 jne 0x181d55528 
0x1d55522 cmp dword ptr [rax + 0x20], 3 
0x1d55526 jl 0x181d5558a 
0x1d55528 cmp qword ptr [r13 + 0x278], r12 
0x1d5552f je 0x181d55c18 
0x1d55535 mov ecx, 0x30 
0x1d5553a call 0x18754641c 
0x1d5553f mov dword ptr [rax + 0x20], 2 
0x1d55546 mov qword ptr [rax + 0x28], 0 
0x1d5554e mov qword ptr [rax], rdi 
0x1d55551 mov qword ptr [rax + 8], rdi 
0x1d55555 mov qword ptr [rax + 0x10], rdi 
0x1d55559 mov word ptr [rax + 0x18], 0 
0x1d5555f mov qword ptr [rbp + 0x3d0], rbx 
0x1d55566 mov qword ptr [rbp + 0x3d8], r15 
0x1d5556d lea rdx, [rbp + 0x3d0] 
0x1d55574 mov rcx, qword ptr [rbp + 0x3c8] 
0x1d5557b mov r8, rax 
0x1d5557e call 0x18000d560 
0x1d55583 mov r14, qword ptr [rip + 0x9e5535e] ; 0xbbaa8e8 
0x1d5558a mov rdi, qword ptr [r14 + 8] 
0x1d5558e cmp byte ptr [rdi + 0x19], 0 
0x1d55592 je 0x181d555ad 
0x1d55594 movabs r15, 0xaaaaaaaa00000000 
0x1d5559e mov rcx, r14 
0x1d555a1 mov rbx, qword ptr [rax + 0x28] 
0x1d555a5 cmp byte ptr [rcx + 0x19], 0 
0x1d555a9 jne 0x181d555ff 
0x1d555ab jmp 0x181d555f9 
...
