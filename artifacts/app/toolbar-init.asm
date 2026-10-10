FUNCTION 1d4b460 1d4dc57
1d4b460 push rbp
1d4b461 push r15
1d4b463 push r14
1d4b465 push r13
1d4b467 push r12
1d4b469 push rsi
1d4b46a push rdi
1d4b46b push rbx
1d4b46c sub rsp, 0x898
1d4b473 lea rbp, [rsp + 0x80]
1d4b47b mov qword ptr [rbp + 0x810], 0xfffffffffffffffe
1d4b486 mov rsi, rcx
1d4b489 mov ecx, 0x38
1d4b48e call 0x18754641c
1d4b493 nop 
1d4b494 mov qword ptr [rbp + 0x808], rax
1d4b49b mov rcx, rax
1d4b49e mov rdx, rsi
1d4b4a1 call 0x1802937e0
1d4b4a6 nop 
1d4b4a7 lea rax, [rip + 0x762de2a]
1d4b4ae mov rcx, qword ptr [rbp + 0x808]
1d4b4b5 mov qword ptr [rcx], rax
1d4b4b8 lea rax, [rip + 0x954f709]
1d4b4bf mov qword ptr [rcx + 0x10], rax
1d4b4c3 lea rax, [rip + 0x95d03c6]
1d4b4ca mov qword ptr [rcx + 0x18], rax
1d4b4ce mov qword ptr [rcx + 0x20], rax
1d4b4d2 mov qword ptr [rcx + 0x30], 0
1d4b4da mov qword ptr [rsi + 0x268], rcx
1d4b4e1 mov byte ptr [rcx + 0x28], 1
1d4b4e5 call 0x1841a7c40
1d4b4ea test al, al
1d4b4ec mov qword ptr [rbp + 0x808], rsi
1d4b4f3 je 0x181d4b543
1d4b4f5 lea rdi, [rsi + 0x1d0]
1d4b4fc lea rdx, [rsi + 0x1c8]
1d4b503 mov rcx, rsi
1d4b506 mov r8, rdi
1d4b509 mov r9d, 1
1d4b50f call 0x181d524b0
1d4b514 mov qword ptr [rsi + 0x1b8], rax
1d4b51b mov rbx, qword ptr [rsi + 0x1c8]
1d4b522 call 0x1800ed4e0
1d4b527 mov r14, rax
1d4b52a test rax, rax
1d4b52d je 0x181d4b6ba
1d4b533 mov rcx, r14
1d4b536 call 0x1876efae0
1d4b53b mov rdx, rax
1d4b53e jmp 0x181d4b6bf
1d4b543 lea rcx, [rbp + 0x6a8]
1d4b54a mov r8d, 0x110
1d4b550 mov dl, 0xaa
1d4b552 call 0x18770fc20
1d4b557 mov r14, qword ptr [rip + 0x7a9e7c2]
1d4b55e mov rax, qword ptr [r14]
1d4b561 mov qword ptr [rbp + 0x6a0], rax
1d4b568 lea rcx, [rbp + 0x6a0]
1d4b56f cmp r14, rcx
1d4b572 je 0x181d4b729
1d4b578 mov ecx, dword ptr [rax]
1d4b57a dec ecx
1d4b57c cmp ecx, -3
1d4b57f ja 0x181d4b584
1d4b581 lock inc dword ptr [rax]
1d4b584 mov rax, qword ptr [r14 + 0x28]
1d4b588 mov qword ptr [rbp + 0x6c8], rax
1d4b58f movups xmm0, xmmword ptr [r14 + 8]
1d4b594 movups xmm1, xmmword ptr [r14 + 0x18]
1d4b599 movups xmmword ptr [rbp + 0x6b8], xmm1
1d4b5a0 movups xmmword ptr [rbp + 0x6a8], xmm0
1d4b5a7 lea rcx, [rbp + 0x6d0]
1d4b5ae lea rdx, [r14 + 0x30]
1d4b5b2 mov qword ptr [rbp + 0x7e8], rdx
1d4b5b9 call 0x180924be0
1d4b5be lea rcx, [rbp + 0x6f8]
1d4b5c5 lea rdx, [r14 + 0x58]
1d4b5c9 mov r8d, 0xbc
1d4b5cf mov qword ptr [rbp + 0x800], rdx
1d4b5d6 call 0x18770f580
1d4b5db nop 
1d4b5dc lea rcx, [rbp + 0x588]
1d4b5e3 call 0x182008bd0
1d4b5e8 nop 
1d4b5e9 mov rcx, qword ptr [rbp + 0x6a0]
1d4b5f0 mov rax, qword ptr [rbp + 0x588]
1d4b5f7 mov qword ptr [rbp + 0x6a0], rax
1d4b5fe mov qword ptr [rbp + 0x588], rcx
1d4b605 mov eax, dword ptr [rcx]
1d4b607 cmp eax, -1
1d4b60a mov rsi, qword ptr [rbp + 0x808]
1d4b611 je 0x181d4b633
1d4b613 test eax, eax
1d4b615 je 0x181d4b623
1d4b617 lock dec dword ptr [rcx]
1d4b61a jne 0x181d4b633
1d4b61c mov rcx, qword ptr [rbp + 0x588]
1d4b623 mov edx, 2
1d4b628 mov r8d, 8
1d4b62e call 0x180038930
1d4b633 mov rdi, qword ptr [rsi + 0x268]
1d4b63a mov ecx, 0x2a8
1d4b63f call 0x18754641c
1d4b644 nop 
1d4b645 lea rdx, [rbp + 0x6a0]
1d4b64c mov qword ptr [rbp + 0x7f0], rax
1d4b653 mov rcx, rax
1d4b656 mov r8, qword ptr [rbp + 0x808]
1d4b65d call 0x181e6d200
1d4b662 nop 
1d4b663 mov rcx, rdi
1d4b666 mov rdx, qword ptr [rbp + 0x7f0]
1d4b66d mov r8d, 1
1d4b673 call 0x181d84d40
1d4b678 nop 
1d4b679 mov rax, qword ptr [rbp + 0x808]
1d4b680 mov rsi, qword ptr [rax + 0x268]
1d4b687 mov rcx, qword ptr [rsi + 0x18]
1d4b68b mov edx, dword ptr [rcx + 0x20]
1d4b68e test edx, edx
1d4b690 je 0x181d4bbaf
1d4b696 mov r8, qword ptr [rcx + 8]
1d4b69a xor edi, edi
1d4b69c xor r9d, r9d
1d4b69f nop 
1d4b6a0 mov rax, qword ptr [r8 + r9*8]
1d4b6a4 cmp rax, rcx
1d4b6a7 jne 0x181d4c576
1d4b6ad inc r9
1d4b6b0 cmp edx, r9d
1d4b6b3 jne 0x181d4b6a0
1d4b6b5 jmp 0x181d4c59b
1d4b6ba mov edx, 0xffffffff
1d4b6bf mov rcx, r14
1d4b6c2 call 0x180027e30
1d4b6c7 mov qword ptr [rbp + 0x6a0], rax
1d4b6ce lea rdx, [rbp + 0x6a0]
1d4b6d5 mov rcx, rbx
1d4b6d8 call 0x1805d0750
1d4b6dd nop 
1d4b6de mov rcx, qword ptr [rbp + 0x6a0]
1d4b6e5 mov eax, dword ptr [rcx]
1d4b6e7 cmp eax, -1
1d4b6ea je 0x181d4b70c
1d4b6ec test eax, eax
1d4b6ee je 0x181d4b6fc
1d4b6f0 lock dec dword ptr [rcx]
1d4b6f3 jne 0x181d4b70c
1d4b6f5 mov rcx, qword ptr [rbp + 0x6a0]
1d4b6fc mov edx, 2
1d4b701 mov r8d, 8
1d4b707 call 0x180038930
1d4b70c mov rbx, qword ptr [rdi]
1d4b70f call 0x1800ed4e0
1d4b714 mov rdi, rax
1d4b717 test rax, rax
1d4b71a je 0x181d4b75b
1d4b71c mov rcx, rdi
1d4b71f call 0x1876efae0
1d4b724 mov rdx, rax
1d4b727 jmp 0x181d4b760
1d4b729 lea rcx, [rip + 0x71c5ce0]
1d4b730 lea rdx, [rip + 0x71c5c99]
1d4b737 mov r8d, 0x443
1d4b73d call 0x180152c20
1d4b742 mov rax, qword ptr [rbp + 0x6a0]
1d4b749 mov ecx, dword ptr [rax]
1d4b74b dec ecx
1d4b74d cmp ecx, -3
1d4b750 jbe 0x181d4b581
1d4b756 jmp 0x181d4b584
1d4b75b mov edx, 0xffffffff
1d4b760 mov rcx, rdi
1d4b763 call 0x180027e30
1d4b768 mov qword ptr [rbp + 0x6a0], rax
1d4b76f lea rdi, [rbp + 0x6a0]
1d4b776 mov rcx, rbx
1d4b779 mov rdx, rdi
1d4b77c call 0x1805d0750
1d4b781 nop 
1d4b782 mov rcx, qword ptr [rbp + 0x6a0]
1d4b789 mov eax, dword ptr [rcx]
1d4b78b cmp eax, -1
1d4b78e je 0x181d4b7b0
1d4b790 test eax, eax
1d4b792 je 0x181d4b7a0
1d4b794 lock dec dword ptr [rcx]
1d4b797 jne 0x181d4b7b0
1d4b799 mov rcx, qword ptr [rbp + 0x6a0]
1d4b7a0 mov edx, 2
1d4b7a5 mov r8d, 8
1d4b7ab call 0x180038930
1d4b7b0 mov r14, qword ptr [rbp + 0x808]
1d4b7b7 mov rcx, qword ptr [r14 + 0x268]
1d4b7be mov r8d, dword ptr [r14 + 0x200]
1d4b7c5 mov rdx, qword ptr [r14 + 0x1c8]
1d4b7cc call 0x181d84d40
1d4b7d1 mov rbx, qword ptr [r14 + 0x1d0]
1d4b7d8 lea rsi, [rip + 0x6fb1]
1d4b7df mov qword ptr [rbp + 0x6a0], rsi
1d4b7e6 mov dword ptr [rbp + 0x6a8], 0
1d4b7f0 lea rax, [rip - 0x143af47]
1d4b7f7 mov qword ptr [rbp + 0x588], rax
1d4b7fe mov dword ptr [rbp + 0x590], 0
1d4b808 mov ecx, 0x20
1d4b80d call 0x18754641c
1d4b812 mov qword ptr [rax + 0x10], rsi
1d4b816 mov dword ptr [rax + 0x18], 0
1d4b81d mov dword ptr [rax], 1
1d4b823 lea r12, [rip - 0x1ba8baa]
1d4b82a mov qword ptr [rax + 8], r12
1d4b82e lea rcx, [rip + 0x731fad3]
1d4b835 mov qword ptr [rsp + 0x40], rcx
1d4b83a mov qword ptr [rsp + 0x28], rax
1d4b83f mov qword ptr [rsp + 0x20], rdi
1d4b844 mov qword ptr [rsp + 0x38], 0
1d4b84d mov dword ptr [rsp + 0x30], 0
1d4b855 lea rdi, [rbp + 0x200]
1d4b85c lea r8, [rbp + 0x588]
1d4b863 mov rcx, rdi
1d4b866 mov rdx, rbx
1d4b869 mov r9, r14
1d4b86c call 0x18029dc20
1d4b871 mov rcx, rdi
1d4b874 call 0x1802985f0
1d4b879 mov rcx, r14
1d4b87c call 0x1805cbc30
1d4b881 mov rdx, qword ptr [r14 + 0x1b8]
1d4b888 mov rcx, rax
1d4b88b call 0x1805af0b0
1d4b890 lea rdi, [r14 + 0x1e0]
1d4b897 lea rdx, [r14 + 0x1d8]
1d4b89e mov rcx, r14
1d4b8a1 mov r8, rdi
1d4b8a4 mov r9d, 4
1d4b8aa call 0x181d524b0
1d4b8af mov qword ptr [r14 + 0x1c0], rax
1d4b8b6 mov rbx, qword ptr [r14 + 0x1d8]
1d4b8bd call 0x1800ed660
1d4b8c2 mov r14, rax
1d4b8c5 test rax, rax
1d4b8c8 je 0x181d4b8d7
1d4b8ca mov rcx, r14
1d4b8cd call 0x1876efae0
1d4b8d2 mov rdx, rax
1d4b8d5 jmp 0x181d4b8dc
1d4b8d7 mov edx, 0xffffffff
1d4b8dc mov rcx, r14
1d4b8df call 0x180027e30
1d4b8e4 mov qword ptr [rbp + 0x6a0], rax
1d4b8eb lea rdx, [rbp + 0x6a0]
1d4b8f2 mov rcx, rbx
1d4b8f5 call 0x1805d0750
1d4b8fa nop 
1d4b8fb mov rcx, qword ptr [rbp + 0x6a0]
1d4b902 mov eax, dword ptr [rcx]
1d4b904 cmp eax, -1
1d4b907 je 0x181d4b929
1d4b909 test eax, eax
1d4b90b je 0x181d4b919
1d4b90d lock dec dword ptr [rcx]
1d4b910 jne 0x181d4b929
1d4b912 mov rcx, qword ptr [rbp + 0x6a0]
1d4b919 mov edx, 2
1d4b91e mov r8d, 8
1d4b924 call 0x180038930
1d4b929 mov rbx, qword ptr [rdi]
1d4b92c call 0x1800ed660
1d4b931 mov rdi, rax
1d4b934 test rax, rax
1d4b937 je 0x181d4b946
1d4b939 mov rcx, rdi
1d4b93c call 0x1876efae0
1d4b941 mov rdx, rax
1d4b944 jmp 0x181d4b94b
1d4b946 mov edx, 0xffffffff
1d4b94b mov rcx, rdi
1d4b94e call 0x180027e30
1d4b953 mov qword ptr [rbp + 0x6a0], rax
1d4b95a lea rdi, [rbp + 0x6a0]
1d4b961 mov rcx, rbx
1d4b964 mov rdx, rdi
1d4b967 call 0x1805d0750
1d4b96c nop 
1d4b96d mov rcx, qword ptr [rbp + 0x6a0]
1d4b974 mov eax, dword ptr [rcx]
1d4b976 cmp eax, -1
1d4b979 je 0x181d4b99b
1d4b97b test eax, eax
1d4b97d je 0x181d4b98b
1d4b97f lock dec dword ptr [rcx]
1d4b982 jne 0x181d4b99b
1d4b984 mov rcx, qword ptr [rbp + 0x6a0]
1d4b98b mov edx, 2
1d4b990 mov r8d, 8
1d4b996 call 0x180038930
1d4b99b mov r15, qword ptr [rbp + 0x808]
1d4b9a2 mov rcx, qword ptr [r15 + 0x268]
1d4b9a9 mov r8d, dword ptr [r15 + 0x204]
1d4b9b0 mov rdx, qword ptr [r15 + 0x1d8]
1d4b9b7 call 0x181d84d40
1d4b9bc mov rbx, qword ptr [r15 + 0x1e0]
1d4b9c3 lea rsi, [rip + 0x6e86]
1d4b9ca mov qword ptr [rbp + 0x6a0], rsi
1d4b9d1 mov dword ptr [rbp + 0x6a8], 0
1d4b9db lea rax, [rip - 0x143b132]
1d4b9e2 mov qword ptr [rbp + 0x588], rax
1d4b9e9 mov dword ptr [rbp + 0x590], 0
1d4b9f3 mov ecx, 0x20
1d4b9f8 call 0x18754641c
1d4b9fd mov qword ptr [rax + 0x10], rsi
1d4ba01 mov dword ptr [rax + 0x18], 0
1d4ba08 mov dword ptr [rax], 1
1d4ba0e mov qword ptr [rax + 8], r12
1d4ba12 lea rcx, [rip + 0x731f8ef]
1d4ba19 mov qword ptr [rsp + 0x40], rcx
1d4ba1e mov qword ptr [rsp + 0x28], rax
1d4ba23 mov qword ptr [rsp + 0x20], rdi
1d4ba28 mov qword ptr [rsp + 0x38], 0
1d4ba31 mov dword ptr [rsp + 0x30], 0
1d4ba39 lea r14, [rbp + 0x208]
1d4ba40 lea r8, [rbp + 0x588]
1d4ba47 mov rcx, r14
1d4ba4a mov rdx, rbx
1d4ba4d mov r9, r15
1d4ba50 call 0x18029dc20
1d4ba55 mov rcx, r14
1d4ba58 call 0x1802985f0
1d4ba5d mov rcx, r15
1d4ba60 call 0x1805cbc30
1d4ba65 mov rdx, qword ptr [r15 + 0x1c0]
1d4ba6c mov rcx, rax
1d4ba6f call 0x1805af0b0
1d4ba74 lea rcx, [rbp + 0x6a8]
1d4ba7b mov r8d, 0x110
1d4ba81 mov dl, 0xaa
1d4ba83 call 0x18770fc20
1d4ba88 mov r14, qword ptr [rip + 0x7a9e291]
1d4ba8f mov rax, qword ptr [r14]
1d4ba92 mov qword ptr [rbp + 0x6a0], rax
1d4ba99 cmp r14, rdi
1d4ba9c je 0x181d4bbb6
1d4baa2 mov ecx, dword ptr [rax]
1d4baa4 dec ecx
1d4baa6 cmp ecx, -3
1d4baa9 ja 0x181d4baae
1d4baab lock inc dword ptr [rax]
1d4baae mov rax, qword ptr [r14 + 0x28]
1d4bab2 mov qword ptr [rbp + 0x6c8], rax
1d4bab9 movups xmm0, xmmword ptr [r14 + 8]
1d4babe movups xmm1, xmmword ptr [r14 + 0x18]
1d4bac3 movups xmmword ptr [rbp + 0x6b8], xmm1
1d4baca movups xmmword ptr [rbp + 0x6a8], xmm0
1d4bad1 lea rcx, [rbp + 0x6d0]
1d4bad8 lea rdx, [r14 + 0x30]
1d4badc mov qword ptr [rbp + 0x7f0], rdx
1d4bae3 call 0x180924be0
1d4bae8 lea rcx, [rbp + 0x6f8]
1d4baef lea rdx, [r14 + 0x58]
1d4baf3 mov r8d, 0xbc
1d4baf9 mov qword ptr [rbp + 0x7e8], rdx
1d4bb00 call 0x18770f580
1d4bb05 nop 
1d4bb06 lea rcx, [rbp + 0x588]
1d4bb0d call 0x182008890
1d4bb12 nop 
1d4bb13 mov rcx, qword ptr [rbp + 0x6a0]
1d4bb1a mov rax, qword ptr [rbp + 0x588]
1d4bb21 mov qword ptr [rbp + 0x6a0], rax
1d4bb28 mov qword ptr [rbp + 0x588], rcx
1d4bb2f mov eax, dword ptr [rcx]
1d4bb31 cmp eax, -1
1d4bb34 je 0x181d4bb57
1d4bb36 test eax, eax
1d4bb38 je 0x181d4bb46
1d4bb3a lock dec dword ptr [rcx]
1d4bb3d jne 0x181d4bb57
1d4bb3f mov rcx, qword ptr [rbp + 0x588]
1d4bb46 mov edx, 2
1d4bb4b mov r8d, 8
1d4bb51 call 0x180038930
1d4bb56 nop 
1d4bb57 mov ecx, 0x2a8
1d4bb5c call 0x18754641c
1d4bb61 nop 
1d4bb62 mov rsi, qword ptr [rbp + 0x808]
1d4bb69 lea rdx, [rbp + 0x6a0]
1d4bb70 mov rcx, rax
1d4bb73 mov r8, rsi
1d4bb76 mov qword ptr [rbp + 0x800], rax
1d4bb7d call 0x181e6d200
1d4bb82 nop 
1d4bb83 mov rdi, qword ptr [rbp + 0x800]
1d4bb8a mov qword ptr [rsi + 0x1e8], rdi
1d4bb91 call 0x1800ed8a0
1d4bb96 nop 
1d4bb97 mov rbx, rax
1d4bb9a mov rsi, rdi
1d4bb9d test rax, rax
1d4bba0 je 0x181d4bbe8
1d4bba2 mov rcx, rbx
1d4bba5 call 0x1876efae0
1d4bbaa mov rdx, rax
1d4bbad jmp 0x181d4bbed
1d4bbaf xor edi, edi
1d4bbb1 jmp 0x181d4c59b
1d4bbb6 lea rcx, [rip + 0x71c5853]
1d4bbbd lea rdx, [rip + 0x71c580c]
1d4bbc4 mov r8d, 0x443
1d4bbca call 0x180152c20
1d4bbcf mov rax, qword ptr [rbp + 0x6a0]
1d4bbd6 mov ecx, dword ptr [rax]
1d4bbd8 dec ecx
1d4bbda cmp ecx, -3
1d4bbdd jbe 0x181d4baab
1d4bbe3 jmp 0x181d4baae
1d4bbe8 mov edx, 0xffffffff
1d4bbed mov rcx, rbx
1d4bbf0 call 0x180027e30
1d4bbf5 nop 
1d4bbf6 mov qword ptr [rbp + 0x588], rax
1d4bbfd lea rdx, [rbp + 0x588]
1d4bc04 mov rcx, rsi
1d4bc07 call 0x1805d0750
1d4bc0c nop 
1d4bc0d mov rcx, qword ptr [rbp + 0x588]
1d4bc14 mov eax, dword ptr [rcx]
1d4bc16 cmp eax, -1
1d4bc19 je 0x181d4bc3b
1d4bc1b test eax, eax
1d4bc1d je 0x181d4bc2b
1d4bc1f lock dec dword ptr [rcx]
1d4bc22 jne 0x181d4bc3b
1d4bc24 mov rcx, qword ptr [rbp + 0x588]
1d4bc2b mov edx, 2
1d4bc30 mov r8d, 8
1d4bc36 call 0x180038930
1d4bc3b mov rdi, qword ptr [rbp + 0x808]
1d4bc42 cmp dword ptr [rdi + 0x288], 2
1d4bc49 mov rcx, qword ptr [rdi + 0x1e8]
1d4bc50 mov r13, qword ptr [rip + 0x7a9e071]
1d4bc57 mov rax, r13
1d4bc5a cmove rax, qword ptr [rip + 0x7a9e076]
1d4bc62 mov rax, qword ptr [rax]
1d4bc65 mov qword ptr [rbp + 0x588], rax
1d4bc6c lea rbx, [rbp + 0x588]
1d4bc73 mov rdx, rbx
1d4bc76 call 0x1805c2fe0
1d4bc7b nop 
1d4bc7c mov r12, qword ptr [rdi + 0x1e8]
1d4bc83 lea rsi, [rip + 0x6c86]
1d4bc8a mov qword ptr [rbp + 0x588], rsi
1d4bc91 mov dword ptr [rbp + 0x590], 0
1d4bc9b lea rax, [rip - 0x143b3f2]
1d4bca2 mov qword ptr [rbp + 0x358], rax
1d4bca9 mov dword ptr [rbp + 0x360], 0
1d4bcb3 mov ecx, 0x20
1d4bcb8 call 0x18754641c
1d4bcbd nop 
1d4bcbe mov qword ptr [rax + 0x10], rsi
1d4bcc2 mov dword ptr [rax + 0x18], 0
1d4bcc9 mov dword ptr [rax], 1
1d4bccf lea rcx, [rip - 0x1ba9056]
1d4bcd6 mov qword ptr [rax + 8], rcx
1d4bcda lea rcx, [rip + 0x731f627]
1d4bce1 mov qword ptr [rsp + 0x40], rcx
1d4bce6 mov qword ptr [rsp + 0x28], rax
1d4bceb mov qword ptr [rsp + 0x20], rbx
1d4bcf0 mov qword ptr [rsp + 0x38], 0
1d4bcf9 mov dword ptr [rsp + 0x30], 0
1d4bd01 lea rcx, [rbp + 0x7b8]
1d4bd08 lea r8, [rbp + 0x358]
1d4bd0f mov rdx, r12
1d4bd12 mov r9, rdi
1d4bd15 call 0x18029dc20
1d4bd1a nop 
1d4bd1b lea rcx, [rbp + 0x7b8]
1d4bd22 call 0x1802985f0
1d4bd27 mov r12, qword ptr [rdi + 0x1e8]
1d4bd2e lea rsi, [rip - 0x1477eb5]
1d4bd35 mov qword ptr [rbp + 0x588], rsi
1d4bd3c mov dword ptr [rbp + 0x590], 0
1d4bd46 lea rax, [rip - 0x143b49d]
1d4bd4d mov qword ptr [rbp + 0x358], rax
1d4bd54 mov dword ptr [rbp + 0x360], 0
1d4bd5e mov ecx, 0x20
1d4bd63 call 0x18754641c
1d4bd68 nop 
1d4bd69 mov qword ptr [rax + 0x10], rsi
1d4bd6d mov dword ptr [rax + 0x18], 0
1d4bd74 mov dword ptr [rax], 1
1d4bd7a lea rcx, [rip - 0x1ba9101]
1d4bd81 mov qword ptr [rax + 8], rcx
1d4bd85 lea rcx, [rip + 0x731f57c]
1d4bd8c mov qword ptr [rsp + 0x40], rcx
1d4bd91 mov qword ptr [rsp + 0x28], rax
1d4bd96 mov qword ptr [rsp + 0x20], rbx
1d4bd9b mov qword ptr [rsp + 0x38], 0
1d4bda4 mov dword ptr [rsp + 0x30], 0
1d4bdac lea rcx, [rbp + 0x7c0]
1d4bdb3 lea r8, [rbp + 0x358]
1d4bdba mov rdx, r12
1d4bdbd mov r9, rdi
1d4bdc0 call 0x18029dc20
1d4bdc5 nop 
1d4bdc6 lea rcx, [rbp + 0x7c0]
1d4bdcd call 0x1802985f0
1d4bdd2 mov rdx, qword ptr [rdi + 0x1e8]
1d4bdd9 mov rcx, qword ptr [rdi + 0x268]
1d4bde0 mov r8d, 0x800
1d4bde6 call 0x181d84d40
1d4bdeb nop 
1d4bdec mov rcx, rdi
1d4bdef call 0x1805cbc30
1d4bdf4 nop 
1d4bdf5 mov rdx, qword ptr [rdi + 0x1e8]
1d4bdfc mov rcx, rax
1d4bdff call 0x1805af0b0
1d4be04 nop 
1d4be05 lea rcx, [rbp + 0x590]
1d4be0c mov r8d, 0x110
1d4be12 mov dl, 0xaa
1d4be14 call 0x18770fc20
1d4be19 mov rax, qword ptr [r14]
1d4be1c mov qword ptr [rbp + 0x588], rax
1d4be23 cmp r14, rbx
1d4be26 jne 0x181d4be48
1d4be28 lea rcx, [rip + 0x71c55e1]
1d4be2f lea rdx, [rip + 0x71c559a]
1d4be36 mov r8d, 0x443
1d4be3c call 0x180152c20
1d4be41 mov rax, qword ptr [rbp + 0x588]
1d4be48 lea rbx, [r14 + 8]
1d4be4c mov ecx, dword ptr [rax]
1d4be4e dec ecx
1d4be50 cmp ecx, -3
1d4be53 mov rdi, qword ptr [rip + 0x7a9de7e]
1d4be5a ja 0x181d4be5f
1d4be5c lock inc dword ptr [rax]
1d4be5f mov rax, qword ptr [rbx + 0x20]
1d4be63 mov qword ptr [rbp + 0x5b0], rax
1d4be6a movups xmm0, xmmword ptr [rbx]
1d4be6d movups xmm1, xmmword ptr [rbx + 0x10]
1d4be71 movups xmmword ptr [rbp + 0x5a0], xmm1
1d4be78 movups xmmword ptr [rbp + 0x590], xmm0
1d4be7f lea rcx, [rbp + 0x5b8]
1d4be86 lea rdx, [r14 + 0x30]
1d4be8a call 0x180924be0
1d4be8f lea rcx, [rbp + 0x5e0]
1d4be96 mov r8d, 0xbc
1d4be9c lea rdx, [r14 + 0x58]
1d4bea0 call 0x18770f580
1d4bea5 nop 
1d4bea6 lea rcx, [rbp + 0x358]
1d4bead call 0x182008b10
1d4beb2 nop 
1d4beb3 mov rcx, qword ptr [rbp + 0x588]
1d4beba mov rax, qword ptr [rbp + 0x358]
1d4bec1 mov qword ptr [rbp + 0x588], rax
1d4bec8 mov qword ptr [rbp + 0x358], rcx
1d4becf mov eax, dword ptr [rcx]
1d4bed1 cmp eax, -1
1d4bed4 je 0x181d4bef7
1d4bed6 test eax, eax
1d4bed8 je 0x181d4bee6
1d4beda lock dec dword ptr [rcx]
1d4bedd jne 0x181d4bef7
1d4bedf mov rcx, qword ptr [rbp + 0x358]
1d4bee6 mov edx, 2
1d4beeb mov r8d, 8
1d4bef1 call 0x180038930
1d4bef6 nop 
1d4bef7 mov ecx, 0x2a8
1d4befc call 0x18754641c
1d4bf01 nop 
1d4bf02 mov r15, rdi
1d4bf05 lea rdx, [rbp + 0x588]
1d4bf0c mov rcx, rax
1d4bf0f mov qword ptr [rbp + 0x800], rax
1d4bf16 mov rsi, qword ptr [rbp + 0x808]
1d4bf1d mov r8, rsi
1d4bf20 call 0x181e6d200
1d4bf25 nop 
1d4bf26 mov rdi, qword ptr [rbp + 0x800]
1d4bf2d mov qword ptr [rsi + 0x1f0], rdi
1d4bf34 call 0x1800edb40
1d4bf39 nop 
1d4bf3a mov r12, rax
1d4bf3d mov rsi, rdi
1d4bf40 mov rdi, r15
1d4bf43 test rax, rax
1d4bf46 je 0x181d4bf55
1d4bf48 mov rcx, r12
1d4bf4b call 0x1876efae0
1d4bf50 mov rdx, rax
1d4bf53 jmp 0x181d4bf5a
1d4bf55 mov edx, 0xffffffff
1d4bf5a mov rcx, r12
1d4bf5d call 0x180027e30
1d4bf62 nop 
1d4bf63 mov qword ptr [rbp + 0x358], rax
1d4bf6a lea rdx, [rbp + 0x358]
1d4bf71 mov rcx, rsi
1d4bf74 call 0x1805d0750
1d4bf79 nop 
1d4bf7a mov rcx, qword ptr [rbp + 0x358]
1d4bf81 mov eax, dword ptr [rcx]
1d4bf83 cmp eax, -1
1d4bf86 je 0x181d4bfa8
1d4bf88 test eax, eax
1d4bf8a je 0x181d4bf98
1d4bf8c lock dec dword ptr [rcx]
1d4bf8f jne 0x181d4bfa8
1d4bf91 mov rcx, qword ptr [rbp + 0x358]
1d4bf98 mov edx, 2
1d4bf9d mov r8d, 8
1d4bfa3 call 0x180038930
1d4bfa8 mov rax, qword ptr [rbp + 0x808]
1d4bfaf mov rcx, qword ptr [rax + 0x1f0]
1d4bfb6 cmp dword ptr [rax + 0x288], 2
1d4bfbd mov rax, r13
1d4bfc0 cmove rax, rdi
1d4bfc4 mov rax, qword ptr [rax]
1d4bfc7 mov qword ptr [rbp + 0x358], rax
1d4bfce lea r12, [rbp + 0x358]
1d4bfd5 mov rdx, r12
1d4bfd8 call 0x1805c2fe0
1d4bfdd nop 
1d4bfde mov rax, qword ptr [rbp + 0x808]
1d4bfe5 mov rdx, qword ptr [rax + 0x1f0]
1d4bfec mov rcx, qword ptr [rax + 0x268]
1d4bff3 mov r8d, 0x80
1d4bff9 call 0x181d84d40
1d4bffe nop 
1d4bfff mov rcx, qword ptr [rbp + 0x808]
1d4c006 call 0x1805cbc30
1d4c00b nop 
1d4c00c mov rcx, qword ptr [rbp + 0x808]
1d4c013 mov rdx, qword ptr [rcx + 0x1f0]
1d4c01a mov rcx, rax
1d4c01d call 0x1805af0b0
1d4c022 nop 
1d4c023 lea rcx, [rbp + 0x360]
1d4c02a mov r8d, 0x110
1d4c030 mov dl, 0xaa
1d4c032 call 0x18770fc20
1d4c037 mov rax, qword ptr [r14]
1d4c03a mov qword ptr [rbp + 0x358], rax
1d4c041 cmp r14, r12
1d4c044 je 0x181d4c14c
1d4c04a mov ecx, dword ptr [rax]
1d4c04c dec ecx
1d4c04e cmp ecx, -3
1d4c051 ja 0x181d4c056
1d4c053 lock inc dword ptr [rax]
1d4c056 mov rax, qword ptr [rbx + 0x20]
1d4c05a mov qword ptr [rbp + 0x380], rax
1d4c061 movups xmm0, xmmword ptr [rbx]
1d4c064 movups xmm1, xmmword ptr [rbx + 0x10]
1d4c068 movups xmmword ptr [rbp + 0x370], xmm1
1d4c06f movups xmmword ptr [rbp + 0x360], xmm0
1d4c076 lea r12, [rbp + 0x388]
1d4c07d mov rcx, r12
1d4c080 mov rdx, qword ptr [rbp + 0x7f0]
1d4c087 call 0x180924be0
1d4c08c lea rcx, [rbp + 0x3b0]
1d4c093 mov r8d, 0xbc
1d4c099 mov rdx, qword ptr [rbp + 0x7e8]
1d4c0a0 call 0x18770f580
1d4c0a5 nop 
1d4c0a6 lea rcx, [rbp + 0x470]
1d4c0ad call 0x182007950
1d4c0b2 nop 
1d4c0b3 mov rsi, qword ptr [rbp + 0x808]
1d4c0ba mov rcx, qword ptr [rbp + 0x358]
1d4c0c1 mov rax, qword ptr [rbp + 0x470]
1d4c0c8 mov qword ptr [rbp + 0x358], rax
1d4c0cf mov qword ptr [rbp + 0x470], rcx
1d4c0d6 mov eax, dword ptr [rcx]
1d4c0d8 cmp eax, -1
1d4c0db je 0x181d4c0fe
1d4c0dd test eax, eax
1d4c0df je 0x181d4c0ed
1d4c0e1 lock dec dword ptr [rcx]
1d4c0e4 jne 0x181d4c0fe
1d4c0e6 mov rcx, qword ptr [rbp + 0x470]
1d4c0ed mov edx, 2
1d4c0f2 mov r8d, 8
1d4c0f8 call 0x180038930
1d4c0fd nop 
1d4c0fe mov ecx, 0x2a8
1d4c103 call 0x18754641c
1d4c108 nop 
1d4c109 lea rdx, [rbp + 0x358]
1d4c110 mov rcx, rax
1d4c113 mov r8, rsi
1d4c116 mov qword ptr [rbp + 0x800], rax
1d4c11d call 0x181e6d200
1d4c122 nop 
1d4c123 mov rbx, qword ptr [rbp + 0x800]
1d4c12a mov qword ptr [rsi + 0x1f8], rbx
1d4c131 call 0x1800ed960
1d4c136 nop 
1d4c137 mov r14, rax
1d4c13a test rax, rax
1d4c13d je 0x181d4c17e
1d4c13f mov rcx, r14
1d4c142 call 0x1876efae0
1d4c147 mov rdx, rax
1d4c14a jmp 0x181d4c183
1d4c14c lea rcx, [rip + 0x71c52bd]
1d4c153 lea rdx, [rip + 0x71c5276]
1d4c15a mov r8d, 0x443
1d4c160 call 0x180152c20
1d4c165 mov rax, qword ptr [rbp + 0x358]
1d4c16c mov ecx, dword ptr [rax]
1d4c16e dec ecx
1d4c170 cmp ecx, -3
1d4c173 jbe 0x181d4c053
1d4c179 jmp 0x181d4c056
1d4c17e mov edx, 0xffffffff
1d4c183 mov rcx, r14
1d4c186 call 0x180027e30
1d4c18b nop 
1d4c18c mov qword ptr [rbp + 0x470], rax
1d4c193 lea rdx, [rbp + 0x470]
1d4c19a mov rcx, rbx
1d4c19d call 0x1805d0750
1d4c1a2 nop 
1d4c1a3 mov rcx, qword ptr [rbp + 0x470]
1d4c1aa mov eax, dword ptr [rcx]
1d4c1ac cmp eax, -1
1d4c1af je 0x181d4c1d1
1d4c1b1 test eax, eax
1d4c1b3 je 0x181d4c1c1
1d4c1b5 lock dec dword ptr [rcx]
1d4c1b8 jne 0x181d4c1d1
1d4c1ba mov rcx, qword ptr [rbp + 0x470]
1d4c1c1 mov edx, 2
1d4c1c6 mov r8d, 8
1d4c1cc call 0x180038930
1d4c1d1 mov rcx, qword ptr [rsi + 0x1f8]
1d4c1d8 cmp dword ptr [rsi + 0x288], 2
1d4c1df mov rax, r13
1d4c1e2 cmove rax, rdi
1d4c1e6 mov rax, qword ptr [rax]
1d4c1e9 mov qword ptr [rbp + 0x470], rax
1d4c1f0 lea r14, [rbp + 0x470]
1d4c1f7 mov rdx, r14
1d4c1fa call 0x1805c2fe0
1d4c1ff nop 
1d4c200 mov rdx, qword ptr [rsi + 0x1f8]
1d4c207 mov rcx, qword ptr [rsi + 0x268]
1d4c20e mov r8d, 0x100
1d4c214 call 0x181d84d40
1d4c219 nop 
1d4c21a mov rcx, rsi
1d4c21d call 0x1805cbc30
1d4c222 nop 
1d4c223 mov rdx, qword ptr [rsi + 0x1f8]
1d4c22a mov rcx, rax
1d4c22d call 0x1805af0b0
1d4c232 nop 
1d4c233 lea rcx, [rbp + 0x478]
1d4c23a mov r8d, 0x110
1d4c240 mov dl, 0xaa
1d4c242 call 0x18770fc20
1d4c247 mov r15, qword ptr [rip + 0x7a9dada]
1d4c24e mov rax, qword ptr [r15]
1d4c251 mov qword ptr [rbp + 0x470], rax
1d4c258 cmp r15, r14
1d4c25b je 0x181d4c35c
1d4c261 mov ecx, dword ptr [rax]
1d4c263 dec ecx
1d4c265 cmp ecx, -3
1d4c268 ja 0x181d4c26d
1d4c26a lock inc dword ptr [rax]
1d4c26d mov rax, qword ptr [r15 + 0x28]
1d4c271 mov qword ptr [rbp + 0x498], rax
1d4c278 movups xmm0, xmmword ptr [r15 + 8]
1d4c27d movups xmm1, xmmword ptr [r15 + 0x18]
1d4c282 movups xmmword ptr [rbp + 0x488], xmm1
1d4c289 movups xmmword ptr [rbp + 0x478], xmm0
1d4c290 lea r14, [rbp + 0x4a0]
1d4c297 lea rdx, [r15 + 0x30]
1d4c29b mov rcx, r14
1d4c29e call 0x180924be0
1d4c2a3 lea rcx, [rbp + 0x4c8]
1d4c2aa add r15, 0x58
1d4c2ae mov r8d, 0xbc
1d4c2b4 mov rdx, r15
1d4c2b7 call 0x18770f580
1d4c2bc nop 
1d4c2bd lea rcx, [rbp + 0x240]
1d4c2c4 call 0x182008410
1d4c2c9 nop 
1d4c2ca mov rcx, qword ptr [rbp + 0x470]
1d4c2d1 mov rax, qword ptr [rbp + 0x240]
1d4c2d8 mov qword ptr [rbp + 0x470], rax
1d4c2df mov qword ptr [rbp + 0x240], rcx
1d4c2e6 mov eax, dword ptr [rcx]
1d4c2e8 cmp eax, -1
1d4c2eb je 0x181d4c30e
1d4c2ed test eax, eax
1d4c2ef je 0x181d4c2fd
1d4c2f1 lock dec dword ptr [rcx]
1d4c2f4 jne 0x181d4c30e
1d4c2f6 mov rcx, qword ptr [rbp + 0x240]
1d4c2fd mov edx, 2
1d4c302 mov r8d, 8
1d4c308 call 0x180038930
1d4c30d nop 
1d4c30e mov ecx, 0x2a8
1d4c313 call 0x18754641c
1d4c318 nop 
1d4c319 lea rdx, [rbp + 0x470]
1d4c320 mov rcx, rax
1d4c323 mov r8, rsi
1d4c326 mov qword ptr [rbp + 0x800], rax
1d4c32d call 0x181e6d200
1d4c332 nop 
1d4c333 mov rbx, qword ptr [rbp + 0x800]
1d4c33a mov qword ptr [rsi + 0x180], rbx
1d4c341 call 0x1800edba0
1d4c346 nop 
1d4c347 mov r15, rax
1d4c34a test rax, rax
1d4c34d je 0x181d4c38e
1d4c34f mov rcx, r15
1d4c352 call 0x1876efae0
1d4c357 mov rdx, rax
1d4c35a jmp 0x181d4c393
1d4c35c lea rcx, [rip + 0x71c50ad]
1d4c363 lea rdx, [rip + 0x71c5066]
1d4c36a mov r8d, 0x443
1d4c370 call 0x180152c20
1d4c375 mov rax, qword ptr [rbp + 0x470]
1d4c37c mov ecx, dword ptr [rax]
1d4c37e dec ecx
1d4c380 cmp ecx, -3
1d4c383 jbe 0x181d4c26a
1d4c389 jmp 0x181d4c26d
1d4c38e mov edx, 0xffffffff
1d4c393 mov rcx, r15
1d4c396 call 0x180027e30
1d4c39b nop 
1d4c39c mov qword ptr [rbp + 0x240], rax
1d4c3a3 lea rdx, [rbp + 0x240]
1d4c3aa mov rcx, rbx
1d4c3ad call 0x1805d0750
1d4c3b2 nop 
1d4c3b3 mov rcx, qword ptr [rbp + 0x240]
1d4c3ba mov eax, dword ptr [rcx]
1d4c3bc cmp eax, -1
1d4c3bf je 0x181d4c3e1
1d4c3c1 test eax, eax
1d4c3c3 je 0x181d4c3d1
1d4c3c5 lock dec dword ptr [rcx]
1d4c3c8 jne 0x181d4c3e1
1d4c3ca mov rcx, qword ptr [rbp + 0x240]
1d4c3d1 mov edx, 2
1d4c3d6 mov r8d, 8
1d4c3dc call 0x180038930
1d4c3e1 mov rcx, qword ptr [rsi + 0x180]
1d4c3e8 mov dl, 1
1d4c3ea call 0x181e6e5f0
1d4c3ef nop 
1d4c3f0 mov rcx, qword ptr [rsi + 0x180]
1d4c3f7 cmp dword ptr [rsi + 0x288], 2
1d4c3fe cmove r13, rdi
1d4c402 mov rax, qword ptr [r13]
1d4c406 mov qword ptr [rbp + 0x240], rax
1d4c40d lea rdx, [rbp + 0x240]
1d4c414 call 0x1805c2fe0
1d4c419 nop 
1d4c41a mov r15, qword ptr [rsi + 0x180]
1d4c421 lea rax, [rip - 0x143bb78]
1d4c428 mov qword ptr [rbp + 0x240], rax
1d4c42f mov dword ptr [rbp + 0x248], 0
1d4c439 mov ecx, 0x18
1d4c43e call 0x18754641c
1d4c443 nop 
1d4c444 mov dword ptr [rax], 1
1d4c44a lea rcx, [rip + 0xf7ff]
1d4c451 mov qword ptr [rax + 8], rcx
1d4c455 mov qword ptr [rax + 0x10], rsi
1d4c459 lea rcx, [rip + 0x731eea8]
1d4c460 mov qword ptr [rsp + 0x40], rcx
1d4c465 mov qword ptr [rsp + 0x28], rax
1d4c46a mov qword ptr [rsp + 0x38], 0
1d4c473 mov dword ptr [rsp + 0x30], 1
1d4c47b mov qword ptr [rsp + 0x20], 0
1d4c484 lea rcx, [rbp + 0x7c8]
1d4c48b lea r8, [rbp + 0x240]
1d4c492 mov rdx, r15
1d4c495 mov r9, r15
1d4c498 call 0x18029dc20
1d4c49d nop 
1d4c49e lea rcx, [rbp + 0x7c8]
1d4c4a5 call 0x1802985f0
1d4c4aa nop 
1d4c4ab mov rcx, rsi
1d4c4ae call 0x1805cbc30
1d4c4b3 nop 
1d4c4b4 mov rdx, qword ptr [rsi + 0x180]
1d4c4bb mov rcx, rax
1d4c4be call 0x1805af0b0
1d4c4c3 nop 
1d4c4c4 mov rcx, r14
1d4c4c7 call 0x180924db0
1d4c4cc mov rcx, qword ptr [rbp + 0x470]
1d4c4d3 mov eax, dword ptr [rcx]
1d4c4d5 cmp eax, -1
1d4c4d8 je 0x181d4c4fa
1d4c4da test eax, eax
1d4c4dc je 0x181d4c4ea
1d4c4de lock dec dword ptr [rcx]
1d4c4e1 jne 0x181d4c4fa
1d4c4e3 mov rcx, qword ptr [rbp + 0x470]
1d4c4ea mov edx, 2
1d4c4ef mov r8d, 8
1d4c4f5 call 0x180038930
1d4c4fa mov rcx, r12
1d4c4fd call 0x180924db0
1d4c502 mov rcx, qword ptr [rbp + 0x358]
1d4c509 mov eax, dword ptr [rcx]
1d4c50b cmp eax, -1
1d4c50e je 0x181d4c530
1d4c510 test eax, eax
1d4c512 je 0x181d4c520
1d4c514 lock dec dword ptr [rcx]
1d4c517 jne 0x181d4c530
1d4c519 mov rcx, qword ptr [rbp + 0x358]
1d4c520 mov edx, 2
1d4c525 mov r8d, 8
1d4c52b call 0x180038930
1d4c530 lea rcx, [rbp + 0x5b8]
1d4c537 call 0x180924db0
1d4c53c mov rcx, qword ptr [rbp + 0x588]
1d4c543 mov eax, dword ptr [rcx]
1d4c545 cmp eax, -1
1d4c548 je 0x181d4c56a
1d4c54a test eax, eax
1d4c54c je 0x181d4c55a
1d4c54e lock dec dword ptr [rcx]
1d4c551 jne 0x181d4c56a
1d4c553 mov rcx, qword ptr [rbp + 0x588]
1d4c55a mov edx, 2
1d4c55f mov r8d, 8
1d4c565 call 0x180038930
1d4c56a lea rcx, [rbp + 0x6d0]
1d4c571 jmp 0x181d4d7f7
1d4c576 xor edi, edi
1d4c578 nop dword ptr [rax + rax]
1d4c580 cmp dword ptr [rax + 0x18], 1
1d4c584 je 0x181d4c597
1d4c586 mov rcx, rax
1d4c589 call 0x180263390
1d4c58e nop 
1d4c58f cmp rax, qword ptr [rsi + 0x18]
1d4c593 jne 0x181d4c580
1d4c595 jmp 0x181d4c59b
1d4c597 mov rdi, qword ptr [rax + 0x10]
1d4c59b call 0x1800ed4e0
1d4c5a0 nop 
1d4c5a1 mov rbx, rax
1d4c5a4 test rax, rax
1d4c5a7 je 0x181d4c5b6
1d4c5a9 mov rcx, rbx
1d4c5ac call 0x1876efae0
1d4c5b1 mov rdx, rax
1d4c5b4 jmp 0x181d4c5bb
1d4c5b6 mov edx, 0xffffffff
1d4c5bb mov rcx, rbx
1d4c5be call 0x180027e30
1d4c5c3 nop 
1d4c5c4 mov qword ptr [rbp + 0x588], rax
1d4c5cb lea rbx, [rbp + 0x588]
1d4c5d2 mov rcx, rdi
1d4c5d5 mov rdx, rbx
1d4c5d8 call 0x1805d0750
1d4c5dd nop 
1d4c5de mov rcx, qword ptr [rbp + 0x588]
1d4c5e5 mov eax, dword ptr [rcx]
1d4c5e7 cmp eax, -1
1d4c5ea je 0x181d4c60c
1d4c5ec test eax, eax
1d4c5ee je 0x181d4c5fc
1d4c5f0 lock dec dword ptr [rcx]
1d4c5f3 jne 0x181d4c60c
1d4c5f5 mov rcx, qword ptr [rbp + 0x588]
1d4c5fc mov edx, 2
1d4c601 mov r8d, 8
1d4c607 call 0x180038930
1d4c60c lea rcx, [rbp + 0x590]
1d4c613 mov r8d, 0x110
1d4c619 mov dl, 0xaa
1d4c61b call 0x18770fc20
1d4c620 mov rax, qword ptr [r14]
1d4c623 mov qword ptr [rbp + 0x588], rax
1d4c62a cmp r14, rbx
1d4c62d jne 0x181d4c64f
1d4c62f lea rcx, [rip + 0x71c4dda]
1d4c636 lea rdx, [rip + 0x71c4d93]
1d4c63d mov r8d, 0x443
1d4c643 call 0x180152c20
1d4c648 mov rax, qword ptr [rbp + 0x588]
1d4c64f lea r12, [r14 + 8]
1d4c653 mov ecx, dword ptr [rax]
1d4c655 dec ecx
1d4c657 cmp ecx, -3
1d4c65a ja 0x181d4c65f
1d4c65c lock inc dword ptr [rax]
1d4c65f mov rax, qword ptr [r12 + 0x20]
1d4c664 mov qword ptr [rbp + 0x5b0], rax
1d4c66b movups xmm0, xmmword ptr [r12]
1d4c670 movups xmm1, xmmword ptr [r12 + 0x10]
1d4c676 movups xmmword ptr [rbp + 0x5a0], xmm1
1d4c67d movups xmmword ptr [rbp + 0x590], xmm0
1d4c684 lea rcx, [rbp + 0x5b8]
1d4c68b lea rdx, [r14 + 0x30]
1d4c68f call 0x180924be0
1d4c694 lea rcx, [rbp + 0x5e0]
1d4c69b mov r8d, 0xbc
1d4c6a1 lea rdx, [r14 + 0x58]
1d4c6a5 call 0x18770f580
1d4c6aa nop 
1d4c6ab lea rcx, [rbp + 0x358]
1d4c6b2 call 0x182006750
1d4c6b7 nop 
1d4c6b8 mov rcx, qword ptr [rbp + 0x588]
1d4c6bf mov rax, qword ptr [rbp + 0x358]
1d4c6c6 mov qword ptr [rbp + 0x588], rax
1d4c6cd mov qword ptr [rbp + 0x358], rcx
1d4c6d4 mov eax, dword ptr [rcx]
1d4c6d6 cmp eax, -1
1d4c6d9 mov rsi, qword ptr [rbp + 0x808]
1d4c6e0 je 0x181d4c702
1d4c6e2 test eax, eax
1d4c6e4 je 0x181d4c6f2
1d4c6e6 lock dec dword ptr [rcx]
1d4c6e9 jne 0x181d4c702
1d4c6eb mov rcx, qword ptr [rbp + 0x358]
1d4c6f2 mov edx, 2
1d4c6f7 mov r8d, 8
1d4c6fd call 0x180038930
1d4c702 mov rdi, qword ptr [rsi + 0x268]
1d4c709 mov ecx, 0x2a8
1d4c70e call 0x18754641c
1d4c713 nop 
1d4c714 lea rdx, [rbp + 0x588]
1d4c71b mov qword ptr [rbp + 0x7f0], rax
1d4c722 mov rcx, rax
1d4c725 mov r8, qword ptr [rbp + 0x808]
1d4c72c call 0x181e6d200
1d4c731 nop 
1d4c732 mov rcx, rdi
1d4c735 mov rdx, qword ptr [rbp + 0x7f0]
1d4c73c mov r8d, 2
1d4c742 call 0x181d84d40
1d4c747 nop 
1d4c748 mov rax, qword ptr [rbp + 0x808]
1d4c74f mov rsi, qword ptr [rax + 0x268]
1d4c756 mov rcx, qword ptr [rsi + 0x18]
1d4c75a mov edx, dword ptr [rcx + 0x20]
1d4c75d test edx, edx
1d4c75f je 0x181d4c783
1d4c761 mov r8, qword ptr [rcx + 8]
1d4c765 xor edi, edi
1d4c767 xor r9d, r9d
1d4c76a nop word ptr [rax + rax]
1d4c770 mov rax, qword ptr [r8 + r9*8]
1d4c774 cmp rax, rcx
1d4c777 jne 0x181d4c787
1d4c779 inc r9
1d4c77c cmp edx, r9d
1d4c77f jne 0x181d4c770
1d4c781 jmp 0x181d4c7ab
1d4c783 xor edi, edi
1d4c785 jmp 0x181d4c7ab
1d4c787 xor edi, edi
1d4c789 nop dword ptr [rax]
1d4c790 cmp dword ptr [rax + 0x18], 2
1d4c794 je 0x181d4c7a7
1d4c796 mov rcx, rax
1d4c799 call 0x180263390
1d4c79e nop 
1d4c79f cmp rax, qword ptr [rsi + 0x18]
1d4c7a3 jne 0x181d4c790
1d4c7a5 jmp 0x181d4c7ab
1d4c7a7 mov rdi, qword ptr [rax + 0x10]
1d4c7ab call 0x1800ed840
1d4c7b0 nop 
1d4c7b1 mov rbx, rax
1d4c7b4 test rax, rax
1d4c7b7 je 0x181d4c7c6
1d4c7b9 mov rcx, rbx
1d4c7bc call 0x1876efae0
1d4c7c1 mov rdx, rax
1d4c7c4 jmp 0x181d4c7cb
1d4c7c6 mov edx, 0xffffffff
1d4c7cb mov rcx, rbx
1d4c7ce call 0x180027e30
1d4c7d3 nop 
1d4c7d4 mov qword ptr [rbp + 0x358], rax
1d4c7db lea rbx, [rbp + 0x358]
1d4c7e2 mov rcx, rdi
1d4c7e5 mov rdx, rbx
1d4c7e8 call 0x1805d0750
1d4c7ed nop 
1d4c7ee mov rcx, qword ptr [rbp + 0x358]
1d4c7f5 mov eax, dword ptr [rcx]
1d4c7f7 cmp eax, -1
1d4c7fa je 0x181d4c81c
1d4c7fc test eax, eax
1d4c7fe je 0x181d4c80c
1d4c800 lock dec dword ptr [rcx]
1d4c803 jne 0x181d4c81c
1d4c805 mov rcx, qword ptr [rbp + 0x358]
1d4c80c mov edx, 2
1d4c811 mov r8d, 8
1d4c817 call 0x180038930
1d4c81c lea rcx, [rbp + 0x360]
1d4c823 mov r8d, 0x110
1d4c829 mov dl, 0xaa
1d4c82b call 0x18770fc20
1d4c830 mov rax, qword ptr [r14]
1d4c833 mov qword ptr [rbp + 0x358], rax
1d4c83a cmp r14, rbx
1d4c83d je 0x181d4c94a
1d4c843 mov ecx, dword ptr [rax]
1d4c845 dec ecx
1d4c847 cmp ecx, -3
1d4c84a ja 0x181d4c84f
1d4c84c lock inc dword ptr [rax]
1d4c84f mov rax, qword ptr [r12 + 0x20]
1d4c854 mov qword ptr [rbp + 0x380], rax
1d4c85b movups xmm0, xmmword ptr [r12]
1d4c860 movups xmm1, xmmword ptr [r12 + 0x10]
1d4c866 movups xmmword ptr [rbp + 0x370], xmm1
1d4c86d movups xmmword ptr [rbp + 0x360], xmm0
1d4c874 lea rcx, [rbp + 0x388]
1d4c87b mov rdx, qword ptr [rbp + 0x7e8]
1d4c882 call 0x180924be0
1d4c887 lea rcx, [rbp + 0x3b0]
1d4c88e mov r8d, 0xbc
1d4c894 mov rdx, qword ptr [rbp + 0x800]
1d4c89b call 0x18770f580
1d4c8a0 nop 
1d4c8a1 lea rcx, [rbp + 0x470]
1d4c8a8 call 0x182008890
1d4c8ad nop 
1d4c8ae mov rcx, qword ptr [rbp + 0x358]
1d4c8b5 mov rax, qword ptr [rbp + 0x470]
1d4c8bc mov qword ptr [rbp + 0x358], rax
1d4c8c3 mov qword ptr [rbp + 0x470], rcx
1d4c8ca mov eax, dword ptr [rcx]
1d4c8cc cmp eax, -1
1d4c8cf je 0x181d4c8f2
1d4c8d1 test eax, eax
1d4c8d3 je 0x181d4c8e1
1d4c8d5 lock dec dword ptr [rcx]
1d4c8d8 jne 0x181d4c8f2
1d4c8da mov rcx, qword ptr [rbp + 0x470]
1d4c8e1 mov edx, 2
1d4c8e6 mov r8d, 8
1d4c8ec call 0x180038930
1d4c8f1 nop 
1d4c8f2 mov ecx, 0x2a8
1d4c8f7 call 0x18754641c
1d4c8fc nop 
1d4c8fd lea rdx, [rbp + 0x358]
1d4c904 mov rcx, rax
1d4c907 mov qword ptr [rbp + 0x7f0], rax
1d4c90e mov rsi, qword ptr [rbp + 0x808]
1d4c915 mov r8, rsi
1d4c918 call 0x181e6d200
1d4c91d nop 
1d4c91e mov rbx, qword ptr [rbp + 0x7f0]
1d4c925 mov qword ptr [rsi + 0x1e8], rbx
1d4c92c call 0x1800ed8a0
1d4c931 nop 
1d4c932 mov rdi, rax
1d4c935 mov rsi, rbx
1d4c938 test rax, rax
1d4c93b je 0x181d4c97c
1d4c93d mov rcx, rdi
1d4c940 call 0x1876efae0
1d4c945 mov rdx, rax
1d4c948 jmp 0x181d4c981
1d4c94a lea rcx, [rip + 0x71c4abf]
1d4c951 lea rdx, [rip + 0x71c4a78]
1d4c958 mov r8d, 0x443
1d4c95e call 0x180152c20
1d4c963 mov rax, qword ptr [rbp + 0x358]
1d4c96a mov ecx, dword ptr [rax]
1d4c96c dec ecx
1d4c96e cmp ecx, -3
1d4c971 jbe 0x181d4c84c
1d4c977 jmp 0x181d4c84f
1d4c97c mov edx, 0xffffffff
1d4c981 mov rcx, rdi
1d4c984 call 0x180027e30
1d4c989 nop 
1d4c98a mov qword ptr [rbp + 0x470], rax
1d4c991 lea rdx, [rbp + 0x470]
1d4c998 mov rcx, rsi
1d4c99b call 0x1805d0750
1d4c9a0 nop 
1d4c9a1 mov rcx, qword ptr [rbp + 0x470]
1d4c9a8 mov eax, dword ptr [rcx]
1d4c9aa cmp eax, -1
1d4c9ad mov rsi, qword ptr [rbp + 0x808]
1d4c9b4 je 0x181d4c9d6
1d4c9b6 test eax, eax
1d4c9b8 je 0x181d4c9c6
1d4c9ba lock dec dword ptr [rcx]
1d4c9bd jne 0x181d4c9d6
1d4c9bf mov rcx, qword ptr [rbp + 0x470]
1d4c9c6 mov edx, 2
1d4c9cb mov r8d, 8
1d4c9d1 call 0x180038930
1d4c9d6 cmp dword ptr [rsi + 0x288], 2
1d4c9dd mov rcx, qword ptr [rsi + 0x1e8]
1d4c9e4 mov rax, qword ptr [rip + 0x7a9d2dd]
1d4c9eb cmove rax, qword ptr [rip + 0x7a9d2e5]
1d4c9f3 mov rax, qword ptr [rax]
1d4c9f6 mov qword ptr [rbp + 0x470], rax
1d4c9fd lea rdi, [rbp + 0x470]
1d4ca04 mov rdx, rdi
1d4ca07 call 0x1805c2fe0
1d4ca0c nop 
1d4ca0d mov rax, qword ptr [rbp + 0x808]
1d4ca14 mov rbx, qword ptr [rax + 0x1e8]
1d4ca1b lea r14, [rip + 0x5eee]
1d4ca22 mov qword ptr [rbp + 0x470], r14
1d4ca29 mov dword ptr [rbp + 0x478], 0
1d4ca33 lea rsi, [rip - 0x143c18a]
1d4ca3a mov qword ptr [rbp + 0x240], rsi
1d4ca41 mov dword ptr [rbp + 0x248], 0
1d4ca4b mov ecx, 0x20
1d4ca50 call 0x18754641c
1d4ca55 nop 
1d4ca56 mov qword ptr [rax + 0x10], r14
1d4ca5a mov dword ptr [rax + 0x18], 0
1d4ca61 mov dword ptr [rax], 1
1d4ca67 lea r14, [rip - 0x1ba9dee]
1d4ca6e mov qword ptr [rax + 8], r14
1d4ca72 lea r13, [rip + 0x731e88f]
1d4ca79 mov qword ptr [rsp + 0x40], r13
1d4ca7e mov qword ptr [rsp + 0x28], rax
1d4ca83 mov qword ptr [rsp + 0x20], rdi
1d4ca88 mov qword ptr [rsp + 0x38], 0
1d4ca91 mov dword ptr [rsp + 0x30], 0
1d4ca99 lea rcx, [rbp + 0x7d0]
1d4caa0 lea r8, [rbp + 0x240]
1d4caa7 mov rdx, rbx
1d4caaa mov r9, qword ptr [rbp + 0x808]
1d4cab1 call 0x18029dc20
1d4cab6 nop 
1d4cab7 lea rcx, [rbp + 0x7d0]
1d4cabe call 0x1802985f0
1d4cac3 mov rax, qword ptr [rbp + 0x808]
1d4caca mov rbx, qword ptr [rax + 0x1e8]
1d4cad1 lea r15, [rip - 0x1478c58]
1d4cad8 mov qword ptr [rbp + 0x470], r15
1d4cadf mov dword ptr [rbp + 0x478], 0
1d4cae9 mov qword ptr [rbp + 0x240], rsi
1d4caf0 mov dword ptr [rbp + 0x248], 0
1d4cafa mov ecx, 0x20
1d4caff call 0x18754641c
1d4cb04 nop 
1d4cb05 mov qword ptr [rax + 0x10], r15
1d4cb09 mov dword ptr [rax + 0x18], 0
1d4cb10 mov dword ptr [rax], 1
1d4cb16 mov qword ptr [rax + 8], r14
1d4cb1a mov qword ptr [rsp + 0x40], r13
1d4cb1f mov qword ptr [rsp + 0x28], rax
1d4cb24 mov qword ptr [rsp + 0x20], rdi
1d4cb29 mov qword ptr [rsp + 0x38], 0
1d4cb32 mov dword ptr [rsp + 0x30], 0
1d4cb3a lea rcx, [rbp + 0x7d8]
1d4cb41 lea r8, [rbp + 0x240]
1d4cb48 mov rdx, rbx
1d4cb4b mov r9, qword ptr [rbp + 0x808]
1d4cb52 call 0x18029dc20
1d4cb57 nop 
1d4cb58 lea rcx, [rbp + 0x7d8]
1d4cb5f call 0x1802985f0
1d4cb64 mov rax, qword ptr [rbp + 0x808]
1d4cb6b mov rdx, qword ptr [rax + 0x1e8]
1d4cb72 mov rcx, qword ptr [rax + 0x268]
1d4cb79 mov r8d, 0x800
1d4cb7f call 0x181d84d40
1d4cb84 nop 
1d4cb85 lea rcx, [rbp + 0x478]
1d4cb8c mov r8d, 0x110
1d4cb92 mov dl, 0xaa
1d4cb94 call 0x18770fc20
1d4cb99 mov r15, qword ptr [rip + 0x7a9d180]
1d4cba0 mov rax, qword ptr [r15]
1d4cba3 mov qword ptr [rbp + 0x470], rax
1d4cbaa cmp r15, rdi
1d4cbad je 0x181d4cce3
1d4cbb3 mov ecx, dword ptr [rax]
1d4cbb5 dec ecx
1d4cbb7 cmp ecx, -3
1d4cbba ja 0x181d4cbbf
1d4cbbc lock inc dword ptr [rax]
1d4cbbf mov rax, qword ptr [r12 + 0x20]
1d4cbc4 mov qword ptr [rbp + 0x498], rax
1d4cbcb movups xmm0, xmmword ptr [r12]
1d4cbd0 movups xmm1, xmmword ptr [r12 + 0x10]
1d4cbd6 movups xmmword ptr [rbp + 0x488], xmm1
1d4cbdd movups xmmword ptr [rbp + 0x478], xmm0
1d4cbe4 lea rcx, [rbp + 0x4a0]
1d4cbeb mov rdx, qword ptr [rbp + 0x7e8]
1d4cbf2 call 0x180924be0
1d4cbf7 lea rcx, [rbp + 0x4c8]
1d4cbfe mov r8d, 0xbc
1d4cc04 mov rdx, qword ptr [rbp + 0x800]
1d4cc0b call 0x18770f580
1d4cc10 nop 
1d4cc11 lea rcx, [rbp + 0x240]
1d4cc18 call 0x182005f50
1d4cc1d nop 
1d4cc1e mov rcx, qword ptr [rbp + 0x470]
1d4cc25 mov rax, qword ptr [rbp + 0x240]
1d4cc2c mov qword ptr [rbp + 0x470], rax
1d4cc33 mov qword ptr [rbp + 0x240], rcx
1d4cc3a mov eax, dword ptr [rcx]
1d4cc3c cmp eax, -1
1d4cc3f mov rsi, qword ptr [rbp + 0x808]
1d4cc46 je 0x181d4cc68
1d4cc48 test eax, eax
1d4cc4a je 0x181d4cc58
1d4cc4c lock dec dword ptr [rcx]
1d4cc4f jne 0x181d4cc68
1d4cc51 mov rcx, qword ptr [rbp + 0x240]
1d4cc58 mov edx, 2
1d4cc5d mov r8d, 8
1d4cc63 call 0x180038930
1d4cc68 mov rdi, qword ptr [rsi + 0x268]
1d4cc6f mov ecx, 0x2a8
1d4cc74 call 0x18754641c
1d4cc79 nop 
1d4cc7a lea rdx, [rbp + 0x470]
1d4cc81 mov qword ptr [rbp + 0x7f0], rax
1d4cc88 mov rcx, rax
1d4cc8b mov r8, qword ptr [rbp + 0x808]
1d4cc92 call 0x181e6d200
1d4cc97 nop 
1d4cc98 mov rcx, rdi
1d4cc9b mov rdx, qword ptr [rbp + 0x7f0]
1d4cca2 mov r8d, 4
1d4cca8 call 0x181d84d40
1d4ccad nop 
1d4ccae mov rax, qword ptr [rbp + 0x808]
1d4ccb5 mov rsi, qword ptr [rax + 0x268]
1d4ccbc mov rcx, qword ptr [rsi + 0x18]
1d4ccc0 mov edx, dword ptr [rcx + 0x20]
1d4ccc3 test edx, edx
1d4ccc5 je 0x181d4cd15
1d4ccc7 mov r8, qword ptr [rcx + 8]
1d4cccb xor edi, edi
1d4cccd xor r9d, r9d
1d4ccd0 mov rax, qword ptr [r8 + r9*8]
1d4ccd4 cmp rax, rcx
1d4ccd7 jne 0x181d4cd19
1d4ccd9 inc r9
1d4ccdc cmp edx, r9d
1d4ccdf jne 0x181d4ccd0
1d4cce1 jmp 0x181d4cd3b
1d4cce3 lea rcx, [rip + 0x71c4726]
1d4ccea lea rdx, [rip + 0x71c46df]
1d4ccf1 mov r8d, 0x443
1d4ccf7 call 0x180152c20
1d4ccfc mov rax, qword ptr [rbp + 0x470]
1d4cd03 mov ecx, dword ptr [rax]
1d4cd05 dec ecx
1d4cd07 cmp ecx, -3
1d4cd0a jbe 0x181d4cbbc
1d4cd10 jmp 0x181d4cbbf
1d4cd15 xor edi, edi
1d4cd17 jmp 0x181d4cd3b
1d4cd19 xor edi, edi
1d4cd1b nop dword ptr [rax + rax]
1d4cd20 cmp dword ptr [rax + 0x18], 4
1d4cd24 je 0x181d4cd37
1d4cd26 mov rcx, rax
1d4cd29 call 0x180263390
1d4cd2e nop 
1d4cd2f cmp rax, qword ptr [rsi + 0x18]
1d4cd33 jne 0x181d4cd20
1d4cd35 jmp 0x181d4cd3b
1d4cd37 mov rdi, qword ptr [rax + 0x10]
1d4cd3b call 0x1800ed660
1d4cd40 nop 
1d4cd41 mov rbx, rax
1d4cd44 test rax, rax
1d4cd47 je 0x181d4cd56
1d4cd49 mov rcx, rbx
1d4cd4c call 0x1876efae0
1d4cd51 mov rdx, rax
1d4cd54 jmp 0x181d4cd5b
1d4cd56 mov edx, 0xffffffff
1d4cd5b mov rcx, rbx
1d4cd5e call 0x180027e30
1d4cd63 nop 
1d4cd64 mov qword ptr [rbp + 0x240], rax
1d4cd6b lea rbx, [rbp + 0x240]
1d4cd72 mov rcx, rdi
1d4cd75 mov rdx, rbx
1d4cd78 call 0x1805d0750
1d4cd7d nop 
1d4cd7e mov rcx, qword ptr [rbp + 0x240]
1d4cd85 mov eax, dword ptr [rcx]
1d4cd87 cmp eax, -1
1d4cd8a je 0x181d4cdac
1d4cd8c test eax, eax
1d4cd8e je 0x181d4cd9c
1d4cd90 lock dec dword ptr [rcx]
1d4cd93 jne 0x181d4cdac
1d4cd95 mov rcx, qword ptr [rbp + 0x240]
1d4cd9c mov edx, 2
1d4cda1 mov r8d, 8
1d4cda7 call 0x180038930
1d4cdac lea rcx, [rbp + 0x248]
1d4cdb3 mov r8d, 0x110
1d4cdb9 mov dl, 0xaa
1d4cdbb call 0x18770fc20
1d4cdc0 mov rax, qword ptr [r15]
1d4cdc3 mov qword ptr [rbp + 0x240], rax
1d4cdca cmp r15, rbx
1d4cdcd je 0x181d4cf03
1d4cdd3 mov ecx, dword ptr [rax]
1d4cdd5 dec ecx
1d4cdd7 cmp ecx, -3
1d4cdda ja 0x181d4cddf
1d4cddc lock inc dword ptr [rax]
1d4cddf mov rax, qword ptr [r12 + 0x20]
1d4cde4 mov qword ptr [rbp + 0x268], rax
1d4cdeb movups xmm0, xmmword ptr [r12]
1d4cdf0 movups xmm1, xmmword ptr [r12 + 0x10]
1d4cdf6 movups xmmword ptr [rbp + 0x258], xmm1
1d4cdfd movups xmmword ptr [rbp + 0x248], xmm0
1d4ce04 lea rdi, [rbp + 0x270]
1d4ce0b mov rcx, rdi
1d4ce0e mov rdx, qword ptr [rbp + 0x7e8]
1d4ce15 call 0x180924be0
1d4ce1a lea rcx, [rbp + 0x298]
1d4ce21 mov r8d, 0xbc
1d4ce27 mov rdx, qword ptr [rbp + 0x800]
1d4ce2e call 0x18770f580
1d4ce33 nop 
1d4ce34 lea rcx, [rbp - 0x30]
1d4ce38 call 0x182007cd0
1d4ce3d nop 
1d4ce3e mov rcx, qword ptr [rbp + 0x240]
1d4ce45 mov rax, qword ptr [rbp - 0x30]
1d4ce49 mov qword ptr [rbp + 0x240], rax
1d4ce50 mov qword ptr [rbp - 0x30], rcx
1d4ce54 mov eax, dword ptr [rcx]
1d4ce56 cmp eax, -1
1d4ce59 je 0x181d4ce78
1d4ce5b test eax, eax
1d4ce5d je 0x181d4ce68
1d4ce5f lock dec dword ptr [rcx]
1d4ce62 jne 0x181d4ce78
1d4ce64 mov rcx, qword ptr [rbp - 0x30]
1d4ce68 mov edx, 2
1d4ce6d mov r8d, 8
1d4ce73 call 0x180038930
1d4ce78 mov rax, qword ptr [rbp + 0x808]
1d4ce7f mov rbx, qword ptr [rax + 0x268]
1d4ce86 mov ecx, 0x2a8
1d4ce8b call 0x18754641c
1d4ce90 nop 
1d4ce91 lea rdx, [rbp + 0x240]
1d4ce98 mov qword ptr [rbp + 0x7f0], rax
1d4ce9f mov rcx, rax
1d4cea2 mov r8, qword ptr [rbp + 0x808]
1d4cea9 call 0x181e6d200
1d4ceae nop 
1d4ceaf mov rcx, rbx
1d4ceb2 mov rdx, qword ptr [rbp + 0x7f0]
1d4ceb9 mov r8d, 0x10
1d4cebf call 0x181d84d40
1d4cec4 nop 
1d4cec5 mov rax, qword ptr [rbp + 0x808]
1d4cecc mov rsi, qword ptr [rax + 0x268]
1d4ced3 mov rcx, qword ptr [rsi + 0x18]
1d4ced7 mov edx, dword ptr [rcx + 0x20]
1d4ceda test edx, edx
1d4cedc je 0x181d4cf35
1d4cede mov r8, qword ptr [rcx + 8]
1d4cee2 xor ebx, ebx
1d4cee4 xor r9d, r9d
1d4cee7 nop word ptr [rax + rax]
1d4cef0 mov rax, qword ptr [r8 + r9*8]
1d4cef4 cmp rax, rcx
1d4cef7 jne 0x181d4cf39
1d4cef9 inc r9
1d4cefc cmp edx, r9d
1d4ceff jne 0x181d4cef0
1d4cf01 jmp 0x181d4cf5b
1d4cf03 lea rcx, [rip + 0x71c4506]
1d4cf0a lea rdx, [rip + 0x71c44bf]
1d4cf11 mov r8d, 0x443
1d4cf17 call 0x180152c20
1d4cf1c mov rax, qword ptr [rbp + 0x240]
1d4cf23 mov ecx, dword ptr [rax]
1d4cf25 dec ecx
1d4cf27 cmp ecx, -3
1d4cf2a jbe 0x181d4cddc
1d4cf30 jmp 0x181d4cddf
1d4cf35 xor ebx, ebx
1d4cf37 jmp 0x181d4cf5b
1d4cf39 xor ebx, ebx
1d4cf3b nop dword ptr [rax + rax]
1d4cf40 cmp dword ptr [rax + 0x18], 0x10
1d4cf44 je 0x181d4cf57
1d4cf46 mov rcx, rax
1d4cf49 call 0x180263390
1d4cf4e nop 
1d4cf4f cmp rax, qword ptr [rsi + 0x18]
1d4cf53 jne 0x181d4cf40
1d4cf55 jmp 0x181d4cf5b
1d4cf57 mov rbx, qword ptr [rax + 0x10]
1d4cf5b call 0x1800ed9c0
1d4cf60 nop 
1d4cf61 mov r14, rax
1d4cf64 test rax, rax
1d4cf67 je 0x181d4cf76
1d4cf69 mov rcx, r14
1d4cf6c call 0x1876efae0
1d4cf71 mov rdx, rax
1d4cf74 jmp 0x181d4cf7b
1d4cf76 mov edx, 0xffffffff
1d4cf7b mov rcx, r14
1d4cf7e call 0x180027e30
1d4cf83 nop 
1d4cf84 mov qword ptr [rbp - 0x30], rax
1d4cf88 lea r14, [rbp - 0x30]
1d4cf8c mov rcx, rbx
1d4cf8f mov rdx, r14
1d4cf92 call 0x1805d0750
1d4cf97 nop 
1d4cf98 mov rcx, qword ptr [rbp - 0x30]
1d4cf9c mov eax, dword ptr [rcx]
1d4cf9e cmp eax, -1
1d4cfa1 je 0x181d4cfc0
1d4cfa3 test eax, eax
1d4cfa5 je 0x181d4cfb0
1d4cfa7 lock dec dword ptr [rcx]
1d4cfaa jne 0x181d4cfc0
1d4cfac mov rcx, qword ptr [rbp - 0x30]
1d4cfb0 mov edx, 2
1d4cfb5 mov r8d, 8
1d4cfbb call 0x180038930
1d4cfc0 lea rcx, [rbp - 0x28]
1d4cfc4 mov r8d, 0x110
1d4cfca mov dl, 0xaa
1d4cfcc call 0x18770fc20
1d4cfd1 mov rax, qword ptr [r15]
1d4cfd4 mov qword ptr [rbp - 0x30], rax
1d4cfd8 cmp r15, r14
1d4cfdb je 0x181d4d103
1d4cfe1 mov ecx, dword ptr [rax]
1d4cfe3 dec ecx
1d4cfe5 cmp ecx, -3
1d4cfe8 ja 0x181d4cfed
1d4cfea lock inc dword ptr [rax]
1d4cfed mov rax, qword ptr [r12 + 0x20]
1d4cff2 mov qword ptr [rbp - 8], rax
1d4cff6 movups xmm0, xmmword ptr [r12]
1d4cffb movups xmm1, xmmword ptr [r12 + 0x10]
1d4d001 movups xmmword ptr [rbp - 0x18], xmm1
1d4d005 movups xmmword ptr [rbp - 0x28], xmm0
1d4d009 lea rbx, [rbp]
1d4d00d mov rcx, rbx
1d4d010 mov rdx, qword ptr [rbp + 0x7e8]
1d4d017 call 0x180924be0
1d4d01c lea rcx, [rbp + 0x28]
1d4d020 mov r8d, 0xbc
1d4d026 mov rdx, qword ptr [rbp + 0x800]
1d4d02d call 0x18770f580
1d4d032 nop 
1d4d033 lea rcx, [rbp + 0xe8]
1d4d03a call 0x182007950
1d4d03f nop 
1d4d040 mov rcx, qword ptr [rbp - 0x30]
1d4d044 mov rax, qword ptr [rbp + 0xe8]
1d4d04b mov qword ptr [rbp - 0x30], rax
1d4d04f mov qword ptr [rbp + 0xe8], rcx
1d4d056 mov eax, dword ptr [rcx]
1d4d058 cmp eax, -1
1d4d05b je 0x181d4d07d
1d4d05d test eax, eax
1d4d05f je 0x181d4d06d
1d4d061 lock dec dword ptr [rcx]
1d4d064 jne 0x181d4d07d
1d4d066 mov rcx, qword ptr [rbp + 0xe8]
1d4d06d mov edx, 2
1d4d072 mov r8d, 8
1d4d078 call 0x180038930
1d4d07d mov rax, qword ptr [rbp + 0x808]
1d4d084 mov r14, qword ptr [rax + 0x268]
1d4d08b mov ecx, 0x2a8
1d4d090 call 0x18754641c
1d4d095 nop 
1d4d096 lea rdx, [rbp - 0x30]
1d4d09a mov qword ptr [rbp + 0x7f0], rax
1d4d0a1 mov rcx, rax
1d4d0a4 mov r8, qword ptr [rbp + 0x808]
1d4d0ab call 0x181e6d200
1d4d0b0 nop 
1d4d0b1 mov rcx, r14
1d4d0b4 mov rdx, qword ptr [rbp + 0x7f0]
1d4d0bb mov r8d, 0x100
1d4d0c1 call 0x181d84d40
1d4d0c6 nop 
1d4d0c7 mov rax, qword ptr [rbp + 0x808]
1d4d0ce mov rsi, qword ptr [rax + 0x268]
1d4d0d5 mov rcx, qword ptr [rsi + 0x18]
1d4d0d9 mov edx, dword ptr [rcx + 0x20]
1d4d0dc test edx, edx
1d4d0de je 0x181d4d132
1d4d0e0 mov r8, qword ptr [rcx + 8]
1d4d0e4 xor r13d, r13d
1d4d0e7 xor r9d, r9d
1d4d0ea nop word ptr [rax + rax]
1d4d0f0 mov rax, qword ptr [r8 + r9*8]
1d4d0f4 cmp rax, rcx
1d4d0f7 jne 0x181d4d137
1d4d0f9 inc r9
1d4d0fc cmp edx, r9d
1d4d0ff jne 0x181d4d0f0
1d4d101 jmp 0x181d4d15e
1d4d103 lea rcx, [rip + 0x71c4306]
1d4d10a lea rdx, [rip + 0x71c42bf]
1d4d111 mov r8d, 0x443
1d4d117 call 0x180152c20
1d4d11c mov rax, qword ptr [rbp - 0x30]
1d4d120 mov ecx, dword ptr [rax]
1d4d122 dec ecx
1d4d124 cmp ecx, -3
1d4d127 jbe 0x181d4cfea
1d4d12d jmp 0x181d4cfed
1d4d132 xor r13d, r13d
1d4d135 jmp 0x181d4d15e
1d4d137 xor r13d, r13d
1d4d13a nop word ptr [rax + rax]
1d4d140 cmp dword ptr [rax + 0x18], 0x100
1d4d147 je 0x181d4d15a
1d4d149 mov rcx, rax
1d4d14c call 0x180263390
1d4d151 nop 
1d4d152 cmp rax, qword ptr [rsi + 0x18]
1d4d156 jne 0x181d4d140
1d4d158 jmp 0x181d4d15e
1d4d15a mov r13, qword ptr [rax + 0x10]
1d4d15e call 0x1800ed960
1d4d163 nop 
1d4d164 mov r14, rax
1d4d167 test rax, rax
1d4d16a je 0x181d4d179
1d4d16c mov rcx, r14
1d4d16f call 0x1876efae0
1d4d174 mov rdx, rax
1d4d177 jmp 0x181d4d17e
1d4d179 mov edx, 0xffffffff
1d4d17e mov rcx, r14
1d4d181 call 0x180027e30
1d4d186 nop 
1d4d187 mov qword ptr [rbp + 0xe8], rax
1d4d18e lea r14, [rbp + 0xe8]
1d4d195 mov rcx, r13
1d4d198 mov rdx, r14
1d4d19b call 0x1805d0750
1d4d1a0 nop 
1d4d1a1 mov rcx, qword ptr [rbp + 0xe8]
1d4d1a8 mov eax, dword ptr [rcx]
1d4d1aa cmp eax, -1
1d4d1ad je 0x181d4d1cf
1d4d1af test eax, eax
1d4d1b1 je 0x181d4d1bf
1d4d1b3 lock dec dword ptr [rcx]
1d4d1b6 jne 0x181d4d1cf
1d4d1b8 mov rcx, qword ptr [rbp + 0xe8]
1d4d1bf mov edx, 2
1d4d1c4 mov r8d, 8
1d4d1ca call 0x180038930
1d4d1cf mov rax, qword ptr [rbp + 0x808]
1d4d1d6 mov r13, qword ptr [rax + 0x268]
1d4d1dd mov rcx, qword ptr [r13 + 0x18]
1d4d1e1 mov edx, dword ptr [rcx + 0x20]
1d4d1e4 test edx, edx
1d4d1e6 je 0x181d4d213
1d4d1e8 mov r8, qword ptr [rcx + 8]
1d4d1ec xor esi, esi
1d4d1ee xor r9d, r9d
1d4d1f1 nop word ptr cs:[rax + rax]
1d4d200 mov rax, qword ptr [r8 + r9*8]
1d4d204 cmp rax, rcx
1d4d207 jne 0x181d4d217
1d4d209 inc r9
1d4d20c cmp edx, r9d
1d4d20f jne 0x181d4d200
1d4d211 jmp 0x181d4d23e
1d4d213 xor esi, esi
1d4d215 jmp 0x181d4d23e
1d4d217 xor esi, esi
1d4d219 nop dword ptr [rax]
1d4d220 cmp dword ptr [rax + 0x18], 0x100
1d4d227 je 0x181d4d23a
1d4d229 mov rcx, rax
1d4d22c call 0x180263390
1d4d231 nop 
1d4d232 cmp rax, qword ptr [r13 + 0x18]
1d4d236 jne 0x181d4d220
1d4d238 jmp 0x181d4d23e
1d4d23a mov rsi, qword ptr [rax + 0x10]
1d4d23e mov rax, qword ptr [rbp + 0x808]
1d4d245 mov qword ptr [rax + 0x1f8], rsi
1d4d24c lea rcx, [rbp + 0xf0]
1d4d253 mov r8d, 0x110
1d4d259 mov dl, 0xaa
1d4d25b call 0x18770fc20
1d4d260 mov rax, qword ptr [r15]
1d4d263 mov qword ptr [rbp + 0xe8], rax
1d4d26a cmp r15, r14
1d4d26d je 0x181d4d3b3
1d4d273 mov ecx, dword ptr [rax]
1d4d275 dec ecx
1d4d277 cmp ecx, -3
1d4d27a ja 0x181d4d27f
1d4d27c lock inc dword ptr [rax]
1d4d27f mov rax, qword ptr [r12 + 0x20]
1d4d284 mov qword ptr [rbp + 0x110], rax
1d4d28b movups xmm0, xmmword ptr [r12]
1d4d290 movups xmm1, xmmword ptr [r12 + 0x10]
1d4d296 movups xmmword ptr [rbp + 0x100], xmm1
1d4d29d movups xmmword ptr [rbp + 0xf0], xmm0
1d4d2a4 lea r14, [rbp + 0x118]
1d4d2ab mov rcx, r14
1d4d2ae mov rdx, qword ptr [rbp + 0x7e8]
1d4d2b5 call 0x180924be0
1d4d2ba lea rcx, [rbp + 0x140]
1d4d2c1 mov r8d, 0xbc
1d4d2c7 mov rdx, qword ptr [rbp + 0x800]
1d4d2ce call 0x18770f580
1d4d2d3 nop 
1d4d2d4 lea rcx, [rbp + 0x7f8]
1d4d2db call 0x182008b10
1d4d2e0 nop 
1d4d2e1 mov rcx, qword ptr [rbp + 0xe8]
1d4d2e8 mov rax, qword ptr [rbp + 0x7f8]
1d4d2ef mov qword ptr [rbp + 0xe8], rax
1d4d2f6 mov qword ptr [rbp + 0x7f8], rcx
1d4d2fd mov eax, dword ptr [rcx]
1d4d2ff cmp eax, -1
1d4d302 je 0x181d4d324
1d4d304 test eax, eax
1d4d306 je 0x181d4d314
1d4d308 lock dec dword ptr [rcx]
1d4d30b jne 0x181d4d324
1d4d30d mov rcx, qword ptr [rbp + 0x7f8]
1d4d314 mov edx, 2
1d4d319 mov r8d, 8
1d4d31f call 0x180038930
1d4d324 mov rax, qword ptr [rbp + 0x808]
1d4d32b mov r15, qword ptr [rax + 0x268]
1d4d332 mov ecx, 0x2a8
1d4d337 call 0x18754641c
1d4d33c nop 
1d4d33d lea rdx, [rbp + 0xe8]
1d4d344 mov qword ptr [rbp + 0x800], rax
1d4d34b mov rcx, rax
1d4d34e mov r8, qword ptr [rbp + 0x808]
1d4d355 call 0x181e6d200
1d4d35a nop 
1d4d35b mov rcx, r15
1d4d35e mov rdx, qword ptr [rbp + 0x800]
1d4d365 mov r8d, 0x80
1d4d36b call 0x181d84d40
1d4d370 nop 
1d4d371 mov rax, qword ptr [rbp + 0x808]
1d4d378 mov rsi, qword ptr [rax + 0x268]
1d4d37f mov rcx, qword ptr [rsi + 0x18]
1d4d383 mov edx, dword ptr [rcx + 0x20]
1d4d386 test edx, edx
1d4d388 je 0x181d4d3e5
1d4d38a mov r8, qword ptr [rcx + 8]
1d4d38e xor r15d, r15d
1d4d391 xor r9d, r9d
1d4d394 nop word ptr cs:[rax + rax]
1d4d3a0 mov rax, qword ptr [r8 + r9*8]
1d4d3a4 cmp rax, rcx
1d4d3a7 jne 0x181d4d3ea
1d4d3a9 inc r9
1d4d3ac cmp edx, r9d
1d4d3af jne 0x181d4d3a0
1d4d3b1 jmp 0x181d4d40e
1d4d3b3 lea rcx, [rip + 0x71c4056]
1d4d3ba lea rdx, [rip + 0x71c400f]
1d4d3c1 mov r8d, 0x443
1d4d3c7 call 0x180152c20
1d4d3cc mov rax, qword ptr [rbp + 0xe8]
1d4d3d3 mov ecx, dword ptr [rax]
1d4d3d5 dec ecx
1d4d3d7 cmp ecx, -3
1d4d3da jbe 0x181d4d27c
1d4d3e0 jmp 0x181d4d27f
1d4d3e5 xor r15d, r15d
1d4d3e8 jmp 0x181d4d40e
1d4d3ea xor r15d, r15d
1d4d3ed nop dword ptr [rax]
1d4d3f0 cmp dword ptr [rax + 0x18], 0x80
1d4d3f7 je 0x181d4d40a
1d4d3f9 mov rcx, rax
1d4d3fc call 0x180263390
1d4d401 nop 
1d4d402 cmp rax, qword ptr [rsi + 0x18]
1d4d406 jne 0x181d4d3f0
1d4d408 jmp 0x181d4d40e
1d4d40a mov r15, qword ptr [rax + 0x10]
1d4d40e call 0x1800edb40
1d4d413 nop 
1d4d414 mov r12, rax
1d4d417 test rax, rax
1d4d41a je 0x181d4d429
1d4d41c mov rcx, r12
1d4d41f call 0x1876efae0
1d4d424 mov rdx, rax
1d4d427 jmp 0x181d4d42e
1d4d429 mov edx, 0xffffffff
1d4d42e mov rcx, r12
1d4d431 call 0x180027e30
1d4d436 nop 
1d4d437 mov qword ptr [rbp + 0x7f8], rax
1d4d43e lea rdx, [rbp + 0x7f8]
1d4d445 mov rcx, r15
1d4d448 call 0x1805d0750
1d4d44d nop 
1d4d44e mov rcx, qword ptr [rbp + 0x7f8]
1d4d455 mov eax, dword ptr [rcx]
1d4d457 cmp eax, -1
1d4d45a je 0x181d4d47c
1d4d45c test eax, eax
1d4d45e je 0x181d4d46c
1d4d460 lock dec dword ptr [rcx]
1d4d463 jne 0x181d4d47c
1d4d465 mov rcx, qword ptr [rbp + 0x7f8]
1d4d46c mov edx, 2
1d4d471 mov r8d, 8
1d4d477 call 0x180038930
1d4d47c mov rax, qword ptr [rbp + 0x808]
1d4d483 mov r15, qword ptr [rax + 0x268]
1d4d48a mov rcx, qword ptr [r15 + 0x18]
1d4d48e mov edx, dword ptr [rcx + 0x20]
1d4d491 test edx, edx
1d4d493 je 0x181d4d4b3
1d4d495 mov r8, qword ptr [rcx + 8]
1d4d499 xor esi, esi
1d4d49b xor r9d, r9d
1d4d49e nop 
1d4d4a0 mov rax, qword ptr [r8 + r9*8]
1d4d4a4 cmp rax, rcx
1d4d4a7 jne 0x181d4d4b7
1d4d4a9 inc r9
1d4d4ac cmp edx, r9d
1d4d4af jne 0x181d4d4a0
1d4d4b1 jmp 0x181d4d4de
1d4d4b3 xor esi, esi
1d4d4b5 jmp 0x181d4d4de
1d4d4b7 xor esi, esi
1d4d4b9 nop dword ptr [rax]
1d4d4c0 cmp dword ptr [rax + 0x18], 0x80
1d4d4c7 je 0x181d4d4da
1d4d4c9 mov rcx, rax
1d4d4cc call 0x180263390
1d4d4d1 nop 
1d4d4d2 cmp rax, qword ptr [r15 + 0x18]
1d4d4d6 jne 0x181d4d4c0
1d4d4d8 jmp 0x181d4d4de
1d4d4da mov rsi, qword ptr [rax + 0x10]
1d4d4de mov rax, qword ptr [rbp + 0x808]
1d4d4e5 mov qword ptr [rax + 0x1f0], rsi
1d4d4ec mov rsi, qword ptr [rax + 0x268]
1d4d4f3 mov rax, qword ptr [rsi + 0x10]
1d4d4f7 mov qword ptr [rbp + 0x7f8], rax
1d4d4fe mov ecx, dword ptr [rax]
1d4d500 lea edx, [rcx - 1]
1d4d503 cmp edx, -3
1d4d506 ja 0x181d4d50d
1d4d508 lock inc dword ptr [rax]
1d4d50b jmp 0x181d4d515
1d4d50d test ecx, ecx
1d4d50f je 0x181d4dbf8
1d4d515 mov rsi, qword ptr [rbp + 0x7f8]
1d4d51c mov eax, dword ptr [rsi]
1d4d51e cmp eax, 2
1d4d521 jb 0x181d4d587
1d4d523 mov edx, dword ptr [rsi + 4]
1d4d526 movsxd r12, dword ptr [rsi + 8]
1d4d52a lea rcx, [rbp + 0x7f8]
1d4d531 call 0x180038ab0
1d4d536 nop 
1d4d537 mov r15, rax
1d4d53a lea rdx, [rsi + r12*8]
1d4d53e add rdx, 0x10
1d4d542 mov r8, qword ptr [rbp + 0x7f8]
1d4d549 movsxd rax, dword ptr [r8 + 8]
1d4d54d lea rcx, [r8 + rax*8]
1d4d551 add rcx, 0x10
1d4d555 cmp rdx, rcx
1d4d558 je 0x181d4d56c
1d4d55a movsxd r8, dword ptr [r8 + 0xc]
1d4d55e sub r8, rax
1d4d561 jle 0x181d4d56c
1d4d563 shl r8, 3
1d4d567 call 0x18770f580
1d4d56c mov eax, dword ptr [r15]
1d4d56f cmp eax, -1
1d4d572 je 0x181d4d587
1d4d574 test eax, eax
1d4d576 je 0x181d4d57e
1d4d578 lock dec dword ptr [r15]
1d4d57c jne 0x181d4d587
1d4d57e mov rcx, r15
1d4d581 call 0x180038c20
1d4d586 nop 
1d4d587 mov rax, qword ptr [rbp + 0x7f8]
1d4d58e movsxd rcx, dword ptr [rax + 8]
1d4d592 lea r15, [rax + rcx*8]
1d4d596 add r15, 0x10
1d4d59a mov ecx, dword ptr [rax]
1d4d59c cmp ecx, 2
1d4d59f jb 0x181d4d5fe
1d4d5a1 mov edx, dword ptr [rax + 4]
1d4d5a4 lea rcx, [rbp + 0x7f8]
1d4d5ab call 0x180038ab0
1d4d5b0 nop 
1d4d5b1 mov r12, rax
1d4d5b4 mov rdx, qword ptr [rbp + 0x7f8]
1d4d5bb movsxd rax, dword ptr [rdx + 8]
1d4d5bf lea rcx, [rdx + rax*8]
1d4d5c3 add rcx, 0x10
1d4d5c7 cmp r15, rcx
1d4d5ca je 0x181d4d5e1
1d4d5cc movsxd r8, dword ptr [rdx + 0xc]
1d4d5d0 sub r8, rax
1d4d5d3 jle 0x181d4d5e1
1d4d5d5 shl r8, 3
1d4d5d9 mov rdx, r15
1d4d5dc call 0x18770f580
1d4d5e1 mov eax, dword ptr [r12]
1d4d5e5 cmp eax, -1
1d4d5e8 je 0x181d4d5fe
1d4d5ea test eax, eax
1d4d5ec je 0x181d4d5f5
1d4d5ee lock dec dword ptr [r12]
1d4d5f3 jne 0x181d4d5fe
1d4d5f5 mov rcx, r12
1d4d5f8 call 0x180038c20
1d4d5fd nop 
1d4d5fe mov rax, qword ptr [rbp + 0x7f8]
1d4d605 movsxd rcx, dword ptr [rax + 0xc]
1d4d609 lea rsi, [rax + rcx*8]
1d4d60d add rsi, 0x10
1d4d611 lea r12, [rbp + 0x7e0]
1d4d618 cmp r15, rsi
1d4d61b je 0x181d4d678
1d4d61d nop dword ptr [rax]
1d4d620 mov r13, qword ptr [r15]
1d4d623 mov rax, qword ptr [rbp + 0x808]
1d4d62a cmp dword ptr [rax + 0x288], 2
1d4d631 mov rax, qword ptr [rip + 0x7a9c690]
1d4d638 cmove rax, qword ptr [rip + 0x7a9c698]
1d4d640 mov rax, qword ptr [rax]
1d4d643 mov qword ptr [rbp + 0x7e0], rax
1d4d64a mov rcx, r13
1d4d64d mov rdx, r12
1d4d650 call 0x1805c2fe0
1d4d655 nop 
1d4d656 mov rcx, qword ptr [rbp + 0x808]
1d4d65d call 0x1805cbc30
1d4d662 nop 
1d4d663 mov rcx, rax
1d4d666 mov rdx, r13
1d4d669 call 0x1805af0b0
1d4d66e nop 
1d4d66f add r15, 8
1d4d673 cmp r15, rsi
1d4d676 jne 0x181d4d620
1d4d678 mov rcx, qword ptr [rbp + 0x7f8]
1d4d67f mov eax, dword ptr [rcx]
1d4d681 cmp eax, -1
1d4d684 je 0x181d4d69c
1d4d686 test eax, eax
1d4d688 je 0x181d4d696
1d4d68a lock dec dword ptr [rcx]
1d4d68d jne 0x181d4d69c
1d4d68f mov rcx, qword ptr [rbp + 0x7f8]
1d4d696 call 0x180038c20
1d4d69b nop 
1d4d69c mov rcx, r14
1d4d69f call 0x180924db0
1d4d6a4 mov rcx, qword ptr [rbp + 0xe8]
1d4d6ab mov eax, dword ptr [rcx]
1d4d6ad cmp eax, -1
1d4d6b0 lea r14, [rbp + 0x6d0]
1d4d6b7 je 0x181d4d6d9
1d4d6b9 test eax, eax
1d4d6bb je 0x181d4d6c9
1d4d6bd lock dec dword ptr [rcx]
1d4d6c0 jne 0x181d4d6d9
1d4d6c2 mov rcx, qword ptr [rbp + 0xe8]
1d4d6c9 mov edx, 2
1d4d6ce mov r8d, 8
1d4d6d4 call 0x180038930
1d4d6d9 mov rcx, rbx
1d4d6dc call 0x180924db0
1d4d6e1 mov rcx, qword ptr [rbp - 0x30]
1d4d6e5 mov eax, dword ptr [rcx]
1d4d6e7 cmp eax, -1
1d4d6ea je 0x181d4d709
1d4d6ec test eax, eax
1d4d6ee je 0x181d4d6f9
1d4d6f0 lock dec dword ptr [rcx]
1d4d6f3 jne 0x181d4d709
1d4d6f5 mov rcx, qword ptr [rbp - 0x30]
1d4d6f9 mov edx, 2
1d4d6fe mov r8d, 8
1d4d704 call 0x180038930
1d4d709 mov rcx, rdi
1d4d70c call 0x180924db0
1d4d711 mov rcx, qword ptr [rbp + 0x240]
1d4d718 mov eax, dword ptr [rcx]
1d4d71a cmp eax, -1
1d4d71d mov rsi, qword ptr [rbp + 0x808]
1d4d724 je 0x181d4d746
1d4d726 test eax, eax
1d4d728 je 0x181d4d736
1d4d72a lock dec dword ptr [rcx]
1d4d72d jne 0x181d4d746
1d4d72f mov rcx, qword ptr [rbp + 0x240]
1d4d736 mov edx, 2
1d4d73b mov r8d, 8
1d4d741 call 0x180038930
1d4d746 lea rcx, [rbp + 0x4a0]
1d4d74d call 0x180924db0
1d4d752 mov rcx, qword ptr [rbp + 0x470]
1d4d759 mov eax, dword ptr [rcx]
1d4d75b cmp eax, -1
1d4d75e je 0x181d4d780
1d4d760 test eax, eax
1d4d762 je 0x181d4d770
1d4d764 lock dec dword ptr [rcx]
1d4d767 jne 0x181d4d780
1d4d769 mov rcx, qword ptr [rbp + 0x470]
1d4d770 mov edx, 2
1d4d775 mov r8d, 8
1d4d77b call 0x180038930
1d4d780 lea rcx, [rbp + 0x388]
1d4d787 call 0x180924db0
1d4d78c mov rcx, qword ptr [rbp + 0x358]
1d4d793 mov eax, dword ptr [rcx]
1d4d795 cmp eax, -1
1d4d798 je 0x181d4d7ba
1d4d79a test eax, eax
1d4d79c je 0x181d4d7aa
1d4d79e lock dec dword ptr [rcx]
1d4d7a1 jne 0x181d4d7ba
1d4d7a3 mov rcx, qword ptr [rbp + 0x358]
1d4d7aa mov edx, 2
1d4d7af mov r8d, 8
1d4d7b5 call 0x180038930
1d4d7ba lea rcx, [rbp + 0x5b8]
1d4d7c1 call 0x180924db0
1d4d7c6 mov rcx, qword ptr [rbp + 0x588]
1d4d7cd mov eax, dword ptr [rcx]
1d4d7cf cmp eax, -1
1d4d7d2 je 0x181d4d7f4
1d4d7d4 test eax, eax
1d4d7d6 je 0x181d4d7e4
1d4d7d8 lock dec dword ptr [rcx]
1d4d7db jne 0x181d4d7f4
1d4d7dd mov rcx, qword ptr [rbp + 0x588]
1d4d7e4 mov edx, 2
1d4d7e9 mov r8d, 8
1d4d7ef call 0x180038930
1d4d7f4 mov rcx, r14
1d4d7f7 call 0x180924db0
1d4d7fc mov rcx, qword ptr [rbp + 0x6a0]
1d4d803 mov eax, dword ptr [rcx]
1d4d805 cmp eax, -1
1d4d808 je 0x181d4d82a
1d4d80a test eax, eax
1d4d80c je 0x181d4d81a
1d4d80e lock dec dword ptr [rcx]
1d4d811 jne 0x181d4d82a
1d4d813 mov rcx, qword ptr [rbp + 0x6a0]
1d4d81a mov edx, 2
1d4d81f mov r8d, 8
1d4d825 call 0x180038930
1d4d82a mov rcx, rsi
1d4d82d call 0x181d52d80
1d4d832 mov rax, qword ptr [rsi + 0x270]
1d4d839 mov rdi, qword ptr [rax]
1d4d83c mov qword ptr [rbp + 0x800], rax
1d4d843 cmp rdi, rax
1d4d846 je 0x181d4da61
1d4d84c mov r15, qword ptr [rbp + 0x808]
1d4d853 jmp 0x181d4d870
1d4d855 nop word ptr cs:[rax + rax]
1d4d860 mov rdi, rax
1d4d863 cmp rax, qword ptr [rbp + 0x800]
1d4d86a je 0x181d4da61
1d4d870 mov r12, qword ptr [rdi + 0x28]
1d4d874 test r12, r12
1d4d877 je 0x181d4da14
1d4d87d mov r14d, dword ptr [rdi + 0x20]
1d4d881 lea rax, [rip - 0x14790c8]
1d4d888 mov qword ptr [rbp + 0x6a0], rax
1d4d88f mov dword ptr [rbp + 0x6a8], 0
1d4d899 mov ecx, 0x20
1d4d89e call 0x18754641c
1d4d8a3 mov dword ptr [rax], 1
1d4d8a9 lea rcx, [rip + 0xe3c0]
1d4d8b0 mov qword ptr [rax + 8], rcx
1d4d8b4 mov dword ptr [rax + 0x10], r14d
1d4d8b8 mov qword ptr [rax + 0x18], r15
1d4d8bc lea rbx, [rip + 0x7309735]
1d4d8c3 mov qword ptr [rsp + 0x40], rbx
1d4d8c8 mov qword ptr [rsp + 0x28], rax
1d4d8cd mov qword ptr [rsp + 0x38], 0
1d4d8d6 mov dword ptr [rsp + 0x30], 0
1d4d8de mov qword ptr [rsp + 0x20], 0
1d4d8e7 lea rsi, [rbp + 0x210]
1d4d8ee mov rcx, rsi
1d4d8f1 mov rdx, r12
1d4d8f4 lea r13, [rbp + 0x6a0]
1d4d8fb mov r8, r13
1d4d8fe mov r9, r15
1d4d901 call 0x18029dc20
1d4d906 mov rcx, rsi
1d4d909 call 0x1802985f0
1d4d90e mov r12, qword ptr [rdi + 0x28]
1d4d912 lea rax, [rip - 0x1479099]
1d4d919 mov qword ptr [rbp + 0x6a0], rax
1d4d920 mov dword ptr [rbp + 0x6a8], 0
1d4d92a mov ecx, 0x20
1d4d92f call 0x18754641c
1d4d934 mov dword ptr [rax], 1
1d4d93a lea rcx, [rip + 0xe6af]
1d4d941 mov qword ptr [rax + 8], rcx
1d4d945 mov dword ptr [rax + 0x10], r14d
1d4d949 mov qword ptr [rax + 0x18], r15
1d4d94d mov qword ptr [rsp + 0x40], rbx
1d4d952 mov qword ptr [rsp + 0x28], rax
1d4d957 mov qword ptr [rsp + 0x38], 0
1d4d960 mov dword ptr [rsp + 0x30], 0
1d4d968 mov qword ptr [rsp + 0x20], 0
1d4d971 lea rsi, [rbp + 0x218]
1d4d978 mov rcx, rsi
1d4d97b mov rdx, r12
1d4d97e mov r8, r13
1d4d981 mov r9, r15
1d4d984 call 0x18029dc20
1d4d989 mov rcx, rsi
1d4d98c call 0x1802985f0
1d4d991 mov r12, qword ptr [rdi + 0x28]
1d4d995 lea rax, [rip - 0x147917c]
1d4d99c mov qword ptr [rbp + 0x6a0], rax
1d4d9a3 mov dword ptr [rbp + 0x6a8], 0
1d4d9ad mov ecx, 0x20
1d4d9b2 call 0x18754641c
1d4d9b7 mov dword ptr [rax], 1
1d4d9bd lea rcx, [rip + 0xe7dc]
1d4d9c4 mov qword ptr [rax + 8], rcx
1d4d9c8 mov dword ptr [rax + 0x10], r14d
1d4d9cc mov qword ptr [rax + 0x18], r15
1d4d9d0 mov qword ptr [rsp + 0x40], rbx
1d4d9d5 mov qword ptr [rsp + 0x28], rax
1d4d9da mov qword ptr [rsp + 0x38], 0
1d4d9e3 mov dword ptr [rsp + 0x30], 0
1d4d9eb mov qword ptr [rsp + 0x20], 0
1d4d9f4 lea rsi, [rbp + 0x220]
1d4d9fb mov rcx, rsi
1d4d9fe mov rdx, r12
1d4da01 mov r8, r13
1d4da04 mov r9, r15
1d4da07 call 0x18029dc20
1d4da0c mov rcx, rsi
1d4da0f call 0x1802985f0
1d4da14 mov rcx, qword ptr [rdi + 0x10]
1d4da18 cmp byte ptr [rcx + 0x19], 0
1d4da1c je 0x181d4da50
1d4da1e nop 
1d4da20 mov rax, qword ptr [rdi + 8]
1d4da24 cmp byte ptr [rax + 0x19], 0
1d4da28 jne 0x181d4d860
1d4da2e mov rcx, rdi
1d4da31 mov rdi, rax
1d4da34 cmp rcx, qword ptr [rax + 0x10]
1d4da38 je 0x181d4da20
1d4da3a mov rax, rdi
1d4da3d jmp 0x181d4d860
1d4da42 nop word ptr cs:[rax + rax]
1d4da50 mov rax, rcx
1d4da53 mov rcx, qword ptr [rcx]
1d4da56 cmp byte ptr [rcx + 0x19], 0
1d4da5a je 0x181d4da50
1d4da5c jmp 0x181d4d860
1d4da61 mov r14, qword ptr [rbp + 0x808]
1d4da68 mov rdi, qword ptr [r14 + 0x268]
1d4da6f lea rax, [rip - 0x1477946]
1d4da76 mov qword ptr [rbp + 0x6a0], rax
1d4da7d mov ecx, 0x18
1d4da82 call 0x18754641c
1d4da87 mov dword ptr [rax], 1
1d4da8d lea rcx, [rip + 0xe7ac]
1d4da94 mov qword ptr [rax + 8], rcx
1d4da98 mov qword ptr [rax + 0x10], r14
1d4da9c lea rsi, [rip + 0x7309f6d]
1d4daa3 mov qword ptr [rsp + 0x40], rsi
1d4daa8 mov qword ptr [rsp + 0x28], rax
1d4daad mov qword ptr [rsp + 0x38], 0
1d4dab6 mov dword ptr [rsp + 0x30], 0
1d4dabe mov qword ptr [rsp + 0x20], 0
1d4dac7 lea rbx, [rbp + 0x228]
1d4dace lea r8, [rbp + 0x6a0]
1d4dad5 mov rcx, rbx
1d4dad8 mov rdx, rdi
1d4dadb mov r9, r14
1d4dade call 0x18029dc20
1d4dae3 mov rcx, rbx
1d4dae6 call 0x1802985f0
1d4daeb mov rdi, qword ptr [r14 + 0x268]
1d4daf2 lea rax, [rip - 0x1477ab9]
1d4daf9 mov qword ptr [rbp + 0x6a0], rax
1d4db00 mov ecx, 0x18
1d4db05 call 0x18754641c
1d4db0a mov dword ptr [rax], 1
1d4db10 lea rcx, [rip + 0xe759]
1d4db17 mov qword ptr [rax + 8], rcx
1d4db1b mov qword ptr [rax + 0x10], r14
1d4db1f mov qword ptr [rsp + 0x40], rsi
1d4db24 mov qword ptr [rsp + 0x28], rax
1d4db29 mov qword ptr [rsp + 0x38], 0
1d4db32 mov dword ptr [rsp + 0x30], 0
1d4db3a mov qword ptr [rsp + 0x20], 0
1d4db43 lea rbx, [rbp + 0x230]
1d4db4a lea r8, [rbp + 0x6a0]
1d4db51 mov rcx, rbx
1d4db54 mov rdx, rdi
1d4db57 mov r9, r14
1d4db5a call 0x18029dc20
1d4db5f mov rcx, rbx
1d4db62 call 0x1802985f0
1d4db67 mov rdi, qword ptr [r14 + 0x268]
1d4db6e lea rax, [rip - 0x1477bb5]
1d4db75 mov qword ptr [rbp + 0x6a0], rax
1d4db7c mov ecx, 0x18
1d4db81 call 0x18754641c
1d4db86 mov dword ptr [rax], 1
1d4db8c lea rcx, [rip + 0xe70d]
1d4db93 mov qword ptr [rax + 8], rcx
1d4db97 mov qword ptr [rax + 0x10], r14
1d4db9b mov qword ptr [rsp + 0x40], rsi
1d4dba0 mov qword ptr [rsp + 0x28], rax
1d4dba5 mov qword ptr [rsp + 0x38], 0
1d4dbae mov dword ptr [rsp + 0x30], 0
1d4dbb6 mov qword ptr [rsp + 0x20], 0
1d4dbbf lea rbx, [rbp + 0x238]
1d4dbc6 lea r8, [rbp + 0x6a0]
1d4dbcd mov rcx, rbx
1d4dbd0 mov rdx, rdi
1d4dbd3 mov r9, r14
1d4dbd6 call 0x18029dc20
1d4dbdb mov rcx, rbx
1d4dbde call 0x1802985f0
1d4dbe3 nop 
1d4dbe4 add rsp, 0x898
1d4dbeb pop rbx
1d4dbec pop rdi
1d4dbed pop rsi
1d4dbee pop r12
1d4dbf0 pop r13
1d4dbf2 pop r14
1d4dbf4 pop r15
1d4dbf6 pop rbp
1d4dbf7 ret 
1d4dbf8 mov edx, dword ptr [rax + 4]
1d4dbfb lea rcx, [rbp + 0x7f8]
1d4dc02 call 0x180038ab0
1d4dc07 nop 
1d4dc08 mov rax, qword ptr [rsi + 0x10]
1d4dc0c movsxd rcx, dword ptr [rax + 8]
1d4dc10 lea rdx, [rax + rcx*8]
1d4dc14 mov r9, qword ptr [rbp + 0x7f8]
1d4dc1b movsxd r10, dword ptr [r9 + 8]
1d4dc1f lea r8, [r9 + r10*8]
1d4dc23 cmp rdx, r8
1d4dc26 je 0x181d4d515
1d4dc2c movsxd r8, dword ptr [r9 + 0xc]
1d4dc30 sub r8, r10
1d4dc33 jle 0x181d4d515
1d4dc39 lea rdx, [rax + rcx*8]
1d4dc3d add rdx, 0x10
1d4dc41 lea rcx, [r9 + r10*8]
1d4dc45 add rcx, 0x10
1d4dc49 shl r8, 3
1d4dc4d call 0x18770f580
1d4dc52 jmp 0x181d4d515