[
  {
    "class": "weshot::LongScreenShoter",
    "strings": [
      "weshot::LongScreenShoter"
    ],
    "stringdata_rva": "0xb3ac1e8",
    "static_metaobject_rva": "0x9056b10",
    "static_metacall_rva": "0xaf20",
    "parent_metaobject_rva": "0x8ff5258",
    "methods": []
  }
]
[
  {
    "class": "weshot::WeShotLongScreenshotmenu",
    "strings": [
      "weshot::WeShotLongScreenshotmenu",
      "signal_edit",
      "",
      "signal_save",
      "signal_close",
      "signal_copy"
    ],
    "stringdata_rva": "0xb3ac900",
    "static_metaobject_rva": "0x90570d0",
    "static_metacall_rva": "0x8d4a20",
    "parent_metaobject_rva": "0x906e1b8",
    "methods": [
      {
        "index": 0,
        "name": "signal_edit",
        "flags": 6,
        "parameters": [
          43
        ]
      },
      {
        "index": 1,
        "name": "signal_save",
        "flags": 6,
        "parameters": [
          43
        ]
      },
      {
        "index": 2,
        "name": "signal_close",
        "flags": 6,
        "parameters": [
          43
        ]
      },
      {
        "index": 3,
        "name": "signal_copy",
        "flags": 6,
        "parameters": [
          43
        ]
      }
    ]
  }
]
FUNCTION 0x1d3ee20 0x1d40469 size 5705
0x1d3ee20 push rbp 
0x1d3ee21 push r15 
0x1d3ee23 push r14 
0x1d3ee25 push r13 
0x1d3ee27 push r12 
0x1d3ee29 push rsi 
0x1d3ee2a push rdi 
0x1d3ee2b push rbx 
0x1d3ee2c sub rsp, 0x3f8 
0x1d3ee33 lea rbp, [rsp + 0x80] 
0x1d3ee3b movapd xmmword ptr [rbp + 0x360], xmm7 
0x1d3ee43 movaps xmmword ptr [rbp + 0x350], xmm6 
0x1d3ee4a mov qword ptr [rbp + 0x348], 0xfffffffffffffffe 
0x1d3ee55 mov rsi, r9 
0x1d3ee58 mov rdi, r8 
0x1d3ee5b mov qword ptr [rbp + 0x308], rdx 
0x1d3ee62 mov rbx, rcx 
0x1d3ee65 mov rdx, qword ptr [rbp + 0x3e0] 
0x1d3ee6c xor r8d, r8d 
0x1d3ee6f call 0x1805b8170 
0x1d3ee74 nop  
0x1d3ee75 lea rax, [rip + 0x763897c] ; 0x93777f8 
0x1d3ee7c mov qword ptr [rbx], rax 
0x1d3ee7f lea rax, [rip + 0x7638af2] ; 0x9377978 
0x1d3ee86 mov qword ptr [rbx + 0x10], rax 
0x1d3ee8a lea rcx, [rbx + 0x30] 
0x1d3ee8e mov qword ptr [rbp + 0x1d0], rcx 
0x1d3ee95 mov rdx, qword ptr [rbp + 0x308] 
0x1d3ee9c mov qword ptr [rbp + 0x340], rbx 
0x1d3eea3 call 0x180530090 
0x1d3eea8 nop  
0x1d3eea9 movups xmm0, xmmword ptr [rsi] 
0x1d3eeac mov rdx, qword ptr [rbp + 0x340] 
0x1d3eeb3 movups xmmword ptr [rdx + 0x50], xmm0 
0x1d3eeb7 movdqa xmm0, xmmword ptr [rip + 0x7215ce1] ; 0x8f54ba0 
0x1d3eebf movdqu xmmword ptr [rdx + 0x60], xmm0 
0x1d3eec4 lea rax, [rdx + 0x90] 
0x1d3eecb mov qword ptr [rbp + 0x1d8], rax 
0x1d3eed2 pxor xmm0, xmm0 
0x1d3eed6 movdqu xmmword ptr [rdx + 0x70], xmm0 
0x1d3eedb movdqu xmmword ptr [rdx + 0x80], xmm0 
0x1d3eee3 lea rax, [rip + 0x955bc66] ; 0xb29ab50 
0x1d3eeea mov qword ptr [rdx + 0x90], rax 
0x1d3eef1 lea rax, [rdx + 0xb8] 
0x1d3eef8 mov qword ptr [rbp + 0x1e0], rax 
0x1d3eeff lea rax, [rdx + 0xc8] 
0x1d3ef06 mov qword ptr [rbp + 0x1e8], rax 
0x1d3ef0d lea rcx, [rdx + 0xe0] 
0x1d3ef14 movdqu xmmword ptr [rdx + 0x98], xmm0 
0x1d3ef1c movdqu xmmword ptr [rdx + 0xa8], xmm0 
0x1d3ef24 movdqu xmmword ptr [rdx + 0xb8], xmm0 
0x1d3ef2c movdqu xmmword ptr [rdx + 0xc8], xmm0 
0x1d3ef34 mov qword ptr [rdx + 0xd8], 0 
0x1d3ef3f mov qword ptr [rbp + 0x1f0], rcx 
0x1d3ef46 call 0x18052f980 
0x1d3ef4b nop  
0x1d3ef4c mov rax, qword ptr [rbp + 0x340] 
0x1d3ef53 mov dword ptr [rax + 0x100], 1 
0x1d3ef5d lea rcx, [rax + 0x108] 
0x1d3ef64 mov qword ptr [rbp + 0x1f8], rcx 
0x1d3ef6b xor edx, edx 
0x1d3ef6d call 0x180659590 
0x1d3ef72 nop  
0x1d3ef73 mov rax, qword ptr [rbp + 0x340] 
0x1d3ef7a lea rcx, [rax + 0x118] 
0x1d3ef81 mov qword ptr [rbp + 0x200], rcx 
0x1d3ef88 xor edx, edx 
0x1d3ef8a call 0x180659590 
0x1d3ef8f nop  
0x1d3ef90 mov rax, qword ptr [rbp + 0x340] 
0x1d3ef97 lea rcx, [rax + 0x128] 
0x1d3ef9e mov qword ptr [rbp + 0x208], rcx 
0x1d3efa5 xor edx, edx 
0x1d3efa7 call 0x180659590 
0x1d3efac nop  
0x1d3efad pxor xmm0, xmm0 
0x1d3efb1 mov rax, qword ptr [rbp + 0x340] 
0x1d3efb8 movdqu xmmword ptr [rax + 0x147], xmm0 
0x1d3efc0 movdqu xmmword ptr [rax + 0x138], xmm0 
0x1d3efc8 lea rdx, [rip + 0x7639011] ; 0x9377fe0 
0x1d3efcf lea r8, [rip + 0x7639032] ; 0x9378008 
0x1d3efd6 lea rcx, [rbp + 0x240] 
0x1d3efdd mov r9d, 0x31 
0x1d3efe3 call 0x1801a1a80 
0x1d3efe8 nop  
0x1d3efe9 mov rax, qword ptr [rbp + 0x340] 
0x1d3eff0 lea rcx, [rax + 0x158] 
0x1d3eff7 lea rdx, [rbp + 0x240] 
0x1d3effe mov qword ptr [rbp + 0x228], rcx 
0x1d3f005 call 0x1809293d0 
0x1d3f00a nop  
0x1d3f00b call 0x184276090 
0x1d3f010 nop  
0x1d3f011 mov qword ptr [rbp + 0x248], 0 
0x1d3f01c mov qword ptr [rbp + 0x250], 0xa 
0x1d3f027 mov qword ptr [rbp + 0x258], 0xf 
0x1d3f032 movabs rax, 0x3338312e302e3031 
0x1d3f03c mov qword ptr [rbp + 0x240], rax 
0x1d3f043 mov word ptr [rbp + 0x248], 0x3336 
0x1d3f04c call 0x180045d10 
0x1d3f051 nop  
0x1d3f052 mov rdx, qword ptr [rax] 
0x1d3f055 mov rcx, rax 
0x1d3f058 call qword ptr [rdx + 8] 
0x1d3f05b nop  
0x1d3f05c add rax, 0x130 
0x1d3f062 lea rdx, [rbp + 0x240] 
0x1d3f069 mov rcx, rax 
0x1d3f06c call 0x1826e5040 
0x1d3f071 nop  
0x1d3f072 mov ebx, eax 
0x1d3f074 mov rax, qword ptr [rbp + 0x258] 
0x1d3f07b cmp rax, 0x10 
0x1d3f07f jb 0x181d3f0b9 
0x1d3f081 mov rcx, qword ptr [rbp + 0x240] 
0x1d3f088 lea rdx, [rax + 1] 
0x1d3f08c cmp rdx, 0x1000 
0x1d3f093 jb 0x181d3f0b4 
0x1d3f095 mov r8, qword ptr [rcx - 8] 
0x1d3f099 add rcx, -8 
0x1d3f09d sub rcx, r8 
0x1d3f0a0 cmp rcx, 0x20 
0x1d3f0a4 jae 0x181d40463 
0x1d3f0aa add rax, 0x28 
0x1d3f0ae mov rdx, rax 
0x1d3f0b1 mov rcx, r8 
0x1d3f0b4 call 0x187546460 
0x1d3f0b9 test ebx, ebx 
0x1d3f0bb jg 0x181d3f1fd 
0x1d3f0c1 test byte ptr [rip + 0x9e6b779], 1 ; 0xbbaa841 
0x1d3f0c8 jne 0x181d3f1fd 
0x1d3f0ce mov ecx, 2 
0x1d3f0d3 call 0x18006cde0 
0x1d3f0d8 test eax, eax 
0x1d3f0da je 0x181d3f1f0 
0x1d3f0e0 lea rbx, [rbp + 0x310] 
0x1d3f0e7 mov rcx, rbx 
0x1d3f0ea call 0x18006cf10 
0x1d3f0ef nop  
0x1d3f0f0 cmp qword ptr [rbp + 0x328], 0x10 
0x1d3f0f8 jb 0x181d3f101 
0x1d3f0fa mov rbx, qword ptr [rbp + 0x310] 
0x1d3f101 lea rax, [rip + 0x7638fa8] ; 0x93780b0 
0x1d3f108 mov qword ptr [rsp + 0x20], rax 
0x1d3f10d mov qword ptr [rsp + 0x38], 0 
0x1d3f116 mov byte ptr [rsp + 0x30], 0 
0x1d3f11b mov dword ptr [rsp + 0x28], 0x38 
0x1d3f123 lea r9, [rip + 0x7638ede] ; 0x9378008 
0x1d3f12a lea rcx, [rbp + 0x240] 
0x1d3f131 mov edx, 2 
0x1d3f136 mov r8, rbx 
0x1d3f139 call 0x18006d270 
0x1d3f13e nop  
0x1d3f13f pxor xmm0, xmm0 
0x1d3f143 movdqa xmmword ptr [rbp + 0x150], xmm0 
0x1d3f14b movdqa xmmword ptr [rbp + 0x140], xmm0 
0x1d3f153 movdqa xmmword ptr [rbp + 0x130], xmm0 
0x1d3f15b movdqa xmmword ptr [rbp + 0x120], xmm0 
0x1d3f163 movdqa xmmword ptr [rbp + 0x110], xmm0 
0x1d3f16b movdqa xmmword ptr [rbp + 0x100], xmm0 
0x1d3f173 movdqa xmmword ptr [rbp + 0xf0], xmm0 
0x1d3f17b movdqa xmmword ptr [rbp + 0xe0], xmm0 
0x1d3f183 lea rdx, [rip + 0x7638f86] ; 0x9378110 
0x1d3f18a lea rcx, [rbp + 0x240] 
0x1d3f191 lea r8, [rbp + 0xe0] 
0x1d3f198 call 0x18006d810 
0x1d3f19d nop  
0x1d3f19e lea rcx, [rbp + 0x240] 
0x1d3f1a5 call 0x18006d370 
0x1d3f1aa mov rax, qword ptr [rbp + 0x328] 
0x1d3f1b1 cmp rax, 0x10 
0x1d3f1b5 jb 0x181d3f1f0 
0x1d3f1b7 mov rcx, qword ptr [rbp + 0x310] 
0x1d3f1be lea rdx, [rax + 1] 
0x1d3f1c2 cmp rdx, 0x1000 
0x1d3f1c9 jb 0x181d3f1ea 
0x1d3f1cb mov r8, qword ptr [rcx - 8] 
0x1d3f1cf add rcx, -8 
0x1d3f1d3 sub rcx, r8 
0x1d3f1d6 cmp rcx, 0x20 
0x1d3f1da jae 0x181d40463 
0x1d3f1e0 add rax, 0x28 
0x1d3f1e4 mov rdx, rax 
0x1d3f1e7 mov rcx, r8 
0x1d3f1ea call 0x187546460 
0x1d3f1ef nop  
0x1d3f1f0 call 0x1842748f0 
0x1d3f1f5 nop  
0x1d3f1f6 mov byte ptr [rip + 0x9e6b644], 1 ; 0xbbaa841 
0x1d3f1fd movaps xmm6, xmmword ptr [rip + 0x71d19ac] ; 0x8f10bb0 
0x1d3f204 movaps xmmword ptr [rbp + 0x210], xmm6 
0x1d3f20b lea rcx, [rbp + 0x210] 
0x1d3f212 call 0x184274780 
0x1d3f217 nop  
0x1d3f218 mov rcx, qword ptr [rbp + 0x340] 
0x1d3f21f mov edx, 0x40c01 
0x1d3f224 call 0x1805cf3a0 
0x1d3f229 nop  
0x1d3f22a mov rcx, qword ptr [rbp + 0x340] 
0x1d3f231 mov edx, 0x78 
0x1d3f236 mov r8b, 1 
0x1d3f239 call 0x1805b88a0 
0x1d3f23e nop  
0x1d3f23f mov rcx, qword ptr [rbp + 0x340] 
0x1d3f246 mov rdx, rdi 
0x1d3f249 call 0x1805caaa0 
0x1d3f24e nop  
0x1d3f24f movaps xmmword ptr [rbp + 0xf0], xmm6 
0x1d3f256 movaps xmmword ptr [rbp + 0xe0], xmm6 
0x1d3f25d lea rdx, [rbp + 0x240] 
0x1d3f264 mov rcx, qword ptr [rbp + 0x308] 
0x1d3f26b call 0x180530b30 
0x1d3f270 nop  
0x1d3f271 lea rcx, [rbp + 0xe0] 
0x1d3f278 lea rdx, [rbp + 0x240] 
0x1d3f27f call 0x18052fb30 
0x1d3f284 nop  
0x1d3f285 mov rcx, qword ptr [rbp + 0x308] 
0x1d3f28c call 0x180530c90 
0x1d3f291 nop  
0x1d3f292 lea rcx, [rbp + 0xe0] 
0x1d3f299 movdqa xmm1, xmm0 
0x1d3f29d call 0x180530cb0 
0x1d3f2a2 nop  
0x1d3f2a3 mov dword ptr [rbp + 0x240], 9 
0x1d3f2ad lea rax, [rip + 0x76386fc] ; 0x93779b0 '#88000000'
0x1d3f2b4 mov qword ptr [rbp + 0x248], rax 
0x1d3f2bb lea rcx, [rbp + 0x310] 
0x1d3f2c2 lea rdx, [rbp + 0x240] 
0x1d3f2c9 call 0x180c32240 
0x1d3f2ce nop  
0x1d3f2cf lea rcx, [rbp + 0xe0] 
0x1d3f2d6 lea rdx, [rbp + 0x310] 
0x1d3f2dd call 0x180531340 
0x1d3f2e2 nop  
0x1d3f2e3 mov ecx, 0x30 
0x1d3f2e8 call 0x18754641c 
0x1d3f2ed nop  
0x1d3f2ee mov qword ptr [rbp + 0x330], rax 
0x1d3f2f5 mov rcx, rax 
0x1d3f2f8 mov rbx, qword ptr [rbp + 0x340] 
0x1d3f2ff mov rdx, rbx 
0x1d3f302 xor r8d, r8d 
0x1d3f305 call 0x18141db60 
0x1d3f30a nop  
0x1d3f30b mov rcx, qword ptr [rbp + 0x330] 
0x1d3f312 mov qword ptr [rbx + 0x70], rcx 
0x1d3f316 mov rax, qword ptr [rbx + 0x28] 
0x1d3f31a mov qword ptr [rbp + 0x240], 0 
0x1d3f325 movq xmm0, qword ptr [rax + 0x1c] 
0x1d3f32a movq xmm1, qword ptr [rax + 0x14] 
0x1d3f32f psubd xmm0, xmm1 
0x1d3f333 movq qword ptr [rbp + 0x248], xmm0 
0x1d3f33b lea rdx, [rbp + 0x240] 
0x1d3f342 call 0x1805caaa0 
0x1d3f347 nop  
0x1d3f348 mov rax, qword ptr [rbp + 0x340] 
0x1d3f34f add rax, 0x70 
0x1d3f353 mov rcx, qword ptr [rax] 
0x1d3f356 lea rdx, [rbp + 0xe0] 
0x1d3f35d call 0x18141e550 
0x1d3f362 nop  
0x1d3f363 mov ecx, 0x30 
0x1d3f368 call 0x18754641c 
0x1d3f36d nop  
0x1d3f36e mov qword ptr [rbp + 0x330], rax 
0x1d3f375 mov rcx, rax 
0x1d3f378 mov rdx, qword ptr [rbp + 0x340] 
0x1d3f37f xor r8d, r8d 
0x1d3f382 call 0x1805b8170 
0x1d3f387 nop  
0x1d3f388 mov rbx, qword ptr [rbp + 0x330] 
0x1d3f38f mov rcx, rbx 
0x1d3f392 mov edx, 0xc0b 
0x1d3f397 call 0x1805cf3a0 
0x1d3f39c nop  
0x1d3f39d mov rcx, rbx 
0x1d3f3a0 mov edx, 0x78 
0x1d3f3a5 mov r8b, 1 
0x1d3f3a8 call 0x1805b88a0 
0x1d3f3ad nop  
0x1d3f3ae mov rax, qword ptr [rbp + 0x340] 
0x1d3f3b5 mov qword ptr [rax + 0xa0], rbx 
0x1d3f3bc call 0x180175e40 
0x1d3f3c1 nop  
0x1d3f3c2 mov rdx, qword ptr [rbp + 0x340] 
0x1d3f3c9 mov rcx, qword ptr [rdx + 0xa0] 
0x1d3f3d0 cmp eax, 4 
0x1d3f3d3 jne 0x181d3f462 
0x1d3f3d9 mov qword ptr [rdx + 0xa8], rcx 
0x1d3f3e0 mov ecx, 0x30 
0x1d3f3e5 call 0x18754641c 
0x1d3f3ea nop  
0x1d3f3eb mov qword ptr [rbp + 0x330], rax 
0x1d3f3f2 mov rcx, rax 
0x1d3f3f5 mov rdx, qword ptr [rbp + 0x340] 
0x1d3f3fc xor r8d, r8d 
0x1d3f3ff call 0x1805b8170 
0x1d3f404 nop  
0x1d3f405 mov rdi, qword ptr [rbp + 0x330] 
0x1d3f40c mov rcx, rdi 
0x1d3f40f mov edx, 0xc0b 
0x1d3f414 call 0x1805cf3a0 
0x1d3f419 nop  
0x1d3f41a mov rcx, rdi 
0x1d3f41d mov edx, 0x78 
0x1d3f422 mov r8b, 1 
0x1d3f425 call 0x1805b88a0 
0x1d3f42a nop  
0x1d3f42b mov rax, qword ptr [rbp + 0x340] 
0x1d3f432 mov qword ptr [rax + 0xb0], rdi 
0x1d3f439 mov rcx, qword ptr [rax + 0xa8] 
0x1d3f440 mov rax, qword ptr [rcx] 
0x1d3f443 mov dl, 1 
0x1d3f445 call qword ptr [rax + 0x58] 
0x1d3f448 nop  
0x1d3f449 mov rax, qword ptr [rbp + 0x340] 
0x1d3f450 mov rcx, qword ptr [rax + 0xb0] 
0x1d3f457 mov rax, qword ptr [rcx] 
0x1d3f45a mov dl, 1 
0x1d3f45c call qword ptr [rax + 0x58] 
0x1d3f45f nop  
0x1d3f460 jmp 0x181d3f490 
0x1d3f462 mov qword ptr [rdx + 0xb0], rcx 
0x1d3f469 mov qword ptr [rdx + 0xa8], rcx 
0x1d3f470 mov rdx, rdi 
0x1d3f473 call 0x1805caaa0 
0x1d3f478 nop  
0x1d3f479 mov rax, qword ptr [rbp + 0x340] 
0x1d3f480 mov rcx, qword ptr [rax + 0xa0] 
0x1d3f487 mov rax, qword ptr [rcx] 
0x1d3f48a mov dl, 1 
0x1d3f48c call qword ptr [rax + 0x58] 
0x1d3f48f nop  
0x1d3f490 mov rax, qword ptr [rbp + 0x340] 
0x1d3f497 lea rcx, [rax + 0x10] 
0x1d3f49b mov rax, qword ptr [rcx] 
0x1d3f49e mov edx, 0xc 
0x1d3f4a3 call qword ptr [rax + 0x18] 
0x1d3f4a6 nop  
0x1d3f4a7 cvtsi2sd xmm7, eax 
0x1d3f4ab mulsd xmm7, qword ptr [rip + 0x727be7d] ; 0x8fbb330 
0x1d3f4b3 mov eax, dword ptr [rsi] 
0x1d3f4b5 mov ecx, dword ptr [rsi + 4] 
0x1d3f4b8 mov r8d, ecx 
0x1d3f4bb sub r8d, dword ptr [rbp + 0x214] 
0x1d3f4c2 mov edx, eax 
0x1d3f4c4 sub edx, dword ptr [rbp + 0x210] 
0x1d3f4ca cvtsi2sd xmm0, r8d 
0x1d3f4cf divsd xmm0, xmm7 
0x1d3f4d3 pxor xmm1, xmm1 
0x1d3f4d7 ucomisd xmm0, xmm1 
0x1d3f4db jae 0x181d3f50b 
0x1d3f4dd movsd xmm1, qword ptr [rip + 0x72156b3] ; 0x8f54b98 
0x1d3f4e5 addsd xmm1, xmm0 
0x1d3f4e9 cvttsd2si r8d, xmm1 
0x1d3f4ee cvttpd2dq xmm1, xmm1 
0x1d3f4f2 cvtdq2pd xmm1, xmm1 
0x1d3f4f6 subsd xmm0, xmm1 
0x1d3f4fa addsd xmm0, qword ptr [rip + 0x721568e] ; 0x8f54b90 
0x1d3f502 cvttsd2si edi, xmm0 
0x1d3f506 add edi, r8d 
0x1d3f509 jmp 0x181d3f517 
0x1d3f50b addsd xmm0, qword ptr [rip + 0x721567d] ; 0x8f54b90 
0x1d3f513 cvttsd2si edi, xmm0 
0x1d3f517 mov r14, qword ptr [rbp + 0x340] 
0x1d3f51e xorps xmm0, xmm0 
0x1d3f521 cvtsi2sd xmm0, edx 
0x1d3f525 divsd xmm0, xmm7 
0x1d3f529 xorpd xmm1, xmm1 
0x1d3f52d ucomisd xmm0, xmm1 
0x1d3f531 jae 0x181d3f55f 
0x1d3f533 movsd xmm1, qword ptr [rip + 0x721565d] ; 0x8f54b98 
0x1d3f53b addsd xmm1, xmm0 
0x1d3f53f cvttsd2si edx, xmm1 
0x1d3f543 cvttpd2dq xmm1, xmm1 
0x1d3f547 cvtdq2pd xmm1, xmm1 
0x1d3f54b subsd xmm0, xmm1 
0x1d3f54f addsd xmm0, qword ptr [rip + 0x7215639] ; 0x8f54b90 
0x1d3f557 cvttsd2si ebx, xmm0 
0x1d3f55b add ebx, edx 
0x1d3f55d jmp 0x181d3f56b 
0x1d3f55f addsd xmm0, qword ptr [rip + 0x7215629] ; 0x8f54b90 
0x1d3f567 cvttsd2si ebx, xmm0 
0x1d3f56b mov r15d, dword ptr [rsi + 8] 
0x1d3f56f mov esi, dword ptr [rsi + 0xc] 
0x1d3f572 sub esi, ecx 
0x1d3f574 inc esi 
0x1d3f576 sub r15d, eax 
0x1d3f579 movapd xmm0, xmmword ptr [rip + 0x720b16f] ; 0x8f4a6f0 
0x1d3f581 andpd xmm0, xmm7 
0x1d3f585 movsd xmm1, qword ptr [rip + 0x720b3f3] ; 0x8f4a980 
0x1d3f58d ucomisd xmm1, xmm0 
0x1d3f591 jb 0x181d3f5ac 
0x1d3f593 lea rcx, [rip + 0x763863e] ; 0x9377bd8 '!qFuzzyIsNull(c)'
0x1d3f59a lea rdx, [rip + 0x76385f7] ; 0x9377b98 'E:\\x\\x_rel_t7_1\\out\\qt_win_release\\include\\QtCore\\qsize.h'
0x1d3f5a1 mov r8d, 0xca 
0x1d3f5a7 call 0x180152c20 
0x1d3f5ac inc r15d 
0x1d3f5af xorps xmm0, xmm0 
0x1d3f5b2 cvtsi2sd xmm0, esi 
0x1d3f5b6 divsd xmm0, xmm7 
0x1d3f5ba xorpd xmm1, xmm1 
0x1d3f5be ucomisd xmm0, xmm1 
0x1d3f5c2 jae 0x181d3f5f0 
0x1d3f5c4 movsd xmm1, qword ptr [rip + 0x72155cc] ; 0x8f54b98 
0x1d3f5cc addsd xmm1, xmm0 
0x1d3f5d0 cvttsd2si ecx, xmm1 
0x1d3f5d4 cvttpd2dq xmm1, xmm1 
0x1d3f5d8 cvtdq2pd xmm1, xmm1 
0x1d3f5dc subsd xmm0, xmm1 
0x1d3f5e0 addsd xmm0, qword ptr [rip + 0x72155a8] ; 0x8f54b90 
0x1d3f5e8 cvttsd2si eax, xmm0 
0x1d3f5ec add eax, ecx 
0x1d3f5ee jmp 0x181d3f5fc 
0x1d3f5f0 addsd xmm0, qword ptr [rip + 0x7215598] ; 0x8f54b90 
0x1d3f5f8 cvttsd2si eax, xmm0 
0x1d3f5fc xorps xmm0, xmm0 
0x1d3f5ff cvtsi2sd xmm0, r15d 
0x1d3f604 divsd xmm0, xmm7 
0x1d3f608 xorpd xmm1, xmm1 
0x1d3f60c ucomisd xmm0, xmm1 
0x1d3f610 jae 0x181d3f63e 
0x1d3f612 movsd xmm1, qword ptr [rip + 0x721557e] ; 0x8f54b98 
0x1d3f61a addsd xmm1, xmm0 
0x1d3f61e cvttsd2si edx, xmm1 
0x1d3f622 cvttpd2dq xmm1, xmm1 
0x1d3f626 cvtdq2pd xmm1, xmm1 
0x1d3f62a subsd xmm0, xmm1 
0x1d3f62e addsd xmm0, qword ptr [rip + 0x721555a] ; 0x8f54b90 
0x1d3f636 cvttsd2si ecx, xmm0 
0x1d3f63a add ecx, edx 
0x1d3f63c jmp 0x181d3f64a 
0x1d3f63e addsd xmm0, qword ptr [rip + 0x721554a] ; 0x8f54b90 
0x1d3f646 cvttsd2si ecx, xmm0 
0x1d3f64a lea edx, [rbx + rcx] 
0x1d3f64d dec edx 
0x1d3f64f lea eax, [rdi + rax - 1] 
0x1d3f653 mov dword ptr [r14 + 0x60], ebx 
0x1d3f657 mov dword ptr [r14 + 0x64], edi 
0x1d3f65b mov dword ptr [r14 + 0x68], edx 
0x1d3f65f xorps xmm0, xmm0 
0x1d3f662 cvtsi2sd xmm0, ecx 
0x1d3f666 mulsd xmm0, qword ptr [rip + 0x741bc62] ; 0x915b2d0 
0x1d3f66e mov dword ptr [r14 + 0x6c], eax 
0x1d3f672 xorpd xmm1, xmm1 
0x1d3f676 ucomisd xmm0, xmm1 
0x1d3f67a jae 0x181d3f6a8 
0x1d3f67c movsd xmm1, qword ptr [rip + 0x7215514] ; 0x8f54b98 
0x1d3f684 addsd xmm1, xmm0 
0x1d3f688 cvttsd2si eax, xmm1 
0x1d3f68c cvttpd2dq xmm1, xmm1 
0x1d3f690 cvtdq2pd xmm1, xmm1 
0x1d3f694 subsd xmm0, xmm1 
0x1d3f698 addsd xmm0, qword ptr [rip + 0x72154f0] ; 0x8f54b90 
0x1d3f6a0 cvttsd2si ebx, xmm0 
0x1d3f6a4 add ebx, eax 
0x1d3f6a6 jmp 0x181d3f6b4 
0x1d3f6a8 addsd xmm0, qword ptr [rip + 0x72154e0] ; 0x8f54b90 
0x1d3f6b0 cvttsd2si ebx, xmm0 
0x1d3f6b4 movaps xmmword ptr [rbp + 0x240], xmm6 
0x1d3f6bb lea rdi, [rbp + 0x240] 
0x1d3f6c2 mov rcx, r14 
0x1d3f6c5 mov rdx, rdi 
0x1d3f6c8 call 0x181d42540 
0x1d3f6cd nop  
0x1d3f6ce mov r8, qword ptr [rbp + 0x340] 
0x1d3f6d5 lea rsi, [r8 + 0x60] 
0x1d3f6d9 mov eax, dword ptr [r8 + 0x68] 
0x1d3f6dd lea ecx, [rbx + rax] 
0x1d3f6e0 add ecx, 0x18 
0x1d3f6e3 xor eax, eax 
0x1d3f6e5 cmp ecx, dword ptr [rbp + 0x248] 
0x1d3f6eb jle 0x181d3f705 
0x1d3f6ed mov ecx, dword ptr [rbp + 0x240] 
0x1d3f6f3 mov edx, 0xffffffe7 
0x1d3f6f8 sub edx, ebx 
0x1d3f6fa sub ecx, dword ptr [rsi] 
0x1d3f6fc xor eax, eax 
0x1d3f6fe cmp edx, ecx 
0x1d3f700 setl al 
0x1d3f703 inc eax 
0x1d3f705 mov dword ptr [r8 + 0x100], eax 
0x1d3f70c call 0x180175e40 
0x1d3f711 nop  
0x1d3f712 cmp eax, 4 
0x1d3f715 jne 0x181d3f741 
0x1d3f717 mov rcx, qword ptr [rbp + 0x340] 
0x1d3f71e mov rdx, qword ptr [rcx + 0xa8] 
0x1d3f725 call 0x181d40f90 
0x1d3f72a nop  
0x1d3f72b mov rcx, qword ptr [rbp + 0x340] 
0x1d3f732 mov rdx, qword ptr [rcx + 0xb0] 
0x1d3f739 call 0x181d40f90 
0x1d3f73e nop  
0x1d3f73f jmp 0x181d3f755 
0x1d3f741 mov rcx, qword ptr [rbp + 0x340] 
0x1d3f748 mov rdx, qword ptr [rcx + 0xa0] 
0x1d3f74f call 0x181d40f90 
0x1d3f754 nop  
0x1d3f755 mov ecx, 0x180 
0x1d3f75a call 0x18754641c 
0x1d3f75f nop  
0x1d3f760 mov rbx, qword ptr [rbp + 0x340] 
0x1d3f767 mov r8, qword ptr [rbx + 0xa8] 
0x1d3f76e mov rcx, qword ptr [rip + 0x7aaa58b] ; 0x97e9d00 
0x1d3f775 movdqu xmm0, xmmword ptr [rcx] 
0x1d3f779 movdqu xmm1, xmmword ptr [rcx + 0x10] 
0x1d3f77e movdqa xmmword ptr [rbp + 0xc0], xmm1 
0x1d3f786 movdqa xmmword ptr [rbp + 0xb0], xmm0 
0x1d3f78e lea rdx, [rbp + 0xb0] 
0x1d3f795 mov qword ptr [rbp + 0x330], rax 
0x1d3f79c mov rcx, rax 
0x1d3f79f call 0x184279d90 
0x1d3f7a4 nop  
0x1d3f7a5 lea r12, [rbx + 0x98] 
0x1d3f7ac mov rcx, qword ptr [rbp + 0x330] 
0x1d3f7b3 mov qword ptr [r12], rcx 
0x1d3f7b7 call 0x1805c1080 
0x1d3f7bc nop  
0x1d3f7bd mov rbx, qword ptr [r12] 
0x1d3f7c1 lea r15, [rip + 0x19a8] ; 0x1d41170 
0x1d3f7c8 mov qword ptr [rbp + 0x240], r15 
0x1d3f7cf mov dword ptr [rbp + 0x248], 0 
0x1d3f7d9 lea rax, [rip - 0x146acb0] ; 0x8d4b30 
0x1d3f7e0 mov qword ptr [rbp + 0x310], rax 
0x1d3f7e7 mov dword ptr [rbp + 0x318], 0 
0x1d3f7f1 mov ecx, 0x20 
0x1d3f7f6 call 0x18754641c 
0x1d3f7fb nop  
0x1d3f7fc mov qword ptr [rax + 0x10], r15 
0x1d3f800 mov dword ptr [rax + 0x18], 0 
0x1d3f807 mov dword ptr [rax], 1 
0x1d3f80d lea r15, [rip - 0x1b9cb94] ; 0x1a2c80 
0x1d3f814 mov qword ptr [rax + 8], r15 
0x1d3f818 lea r13, [rip + 0x73178b1] ; 0x90570d0 
0x1d3f81f mov qword ptr [rsp + 0x40], r13 
0x1d3f824 mov qword ptr [rsp + 0x28], rax 
0x1d3f829 mov qword ptr [rsp + 0x20], rdi 
0x1d3f82e mov qword ptr [rsp + 0x38], 0 
0x1d3f837 mov dword ptr [rsp + 0x30], 0 
0x1d3f83f lea rcx, [rbp + 0x160] 
0x1d3f846 lea r8, [rbp + 0x310] 
0x1d3f84d mov rdx, rbx 
0x1d3f850 mov r9, qword ptr [rbp + 0x340] 
0x1d3f857 call 0x18029dc20 
0x1d3f85c nop  
0x1d3f85d lea rcx, [rbp + 0x160] 
0x1d3f864 call 0x1802985f0 
0x1d3f869 mov rbx, qword ptr [r12] 
0x1d3f86d lea r14, [rip + 0x1eac] ; 0x1d41720 
0x1d3f874 mov qword ptr [rbp + 0x240], r14 
0x1d3f87b mov dword ptr [rbp + 0x248], 0 
0x1d3f885 lea rax, [rip - 0x146ad3c] ; 0x8d4b50 
0x1d3f88c mov qword ptr [rbp + 0x310], rax 
0x1d3f893 mov dword ptr [rbp + 0x318], 0 
0x1d3f89d mov ecx, 0x20 
0x1d3f8a2 call 0x18754641c 
0x1d3f8a7 nop  
0x1d3f8a8 mov qword ptr [rax + 0x10], r14 
0x1d3f8ac mov dword ptr [rax + 0x18], 0 
0x1d3f8b3 mov dword ptr [rax], 1 
0x1d3f8b9 mov qword ptr [rax + 8], r15 
0x1d3f8bd mov qword ptr [rsp + 0x40], r13 
0x1d3f8c2 mov qword ptr [rsp + 0x28], rax 
0x1d3f8c7 mov qword ptr [rsp + 0x20], rdi 
0x1d3f8cc mov qword ptr [rsp + 0x38], 0 
0x1d3f8d5 mov dword ptr [rsp + 0x30], 0 
0x1d3f8dd lea rcx, [rbp + 0x168] 
0x1d3f8e4 lea r8, [rbp + 0x310] 
0x1d3f8eb mov rdx, rbx 
0x1d3f8ee mov r9, qword ptr [rbp + 0x340] 
0x1d3f8f5 call 0x18029dc20 
0x1d3f8fa nop  
0x1d3f8fb lea rcx, [rbp + 0x168] 
0x1d3f902 call 0x1802985f0 
0x1d3f907 mov rbx, qword ptr [r12] 
0x1d3f90b lea r14, [rip + 0x230e] ; 0x1d41c20 
0x1d3f912 mov qword ptr [rbp + 0x240], r14 
0x1d3f919 mov dword ptr [rbp + 0x248], 0 
0x1d3f923 lea rax, [rip - 0x146adba] ; 0x8d4b70 
0x1d3f92a mov qword ptr [rbp + 0x310], rax 
0x1d3f931 mov dword ptr [rbp + 0x318], 0 
0x1d3f93b mov ecx, 0x20 
0x1d3f940 call 0x18754641c 
0x1d3f945 nop  
0x1d3f946 mov qword ptr [rax + 0x10], r14 
0x1d3f94a mov dword ptr [rax + 0x18], 0 
0x1d3f951 mov dword ptr [rax], 1 
0x1d3f957 mov qword ptr [rax + 8], r15 
0x1d3f95b mov qword ptr [rsp + 0x40], r13 
0x1d3f960 mov qword ptr [rsp + 0x28], rax 
0x1d3f965 mov qword ptr [rsp + 0x20], rdi 
0x1d3f96a mov qword ptr [rsp + 0x38], 0 
0x1d3f973 mov dword ptr [rsp + 0x30], 0 
0x1d3f97b lea rcx, [rbp + 0x170] 
0x1d3f982 lea r8, [rbp + 0x310] 
0x1d3f989 mov rdx, rbx 
0x1d3f98c mov r9, qword ptr [rbp + 0x340] 
0x1d3f993 call 0x18029dc20 
...
FUNCTION 0x1d43490 0x1d44258 size 3528
0x1d43490 push rbp 
0x1d43491 push r15 
0x1d43493 push r14 
0x1d43495 push r13 
0x1d43497 push r12 
0x1d43499 push rsi 
0x1d4349a push rdi 
0x1d4349b push rbx 
0x1d4349c sub rsp, 0x2e8 
0x1d434a3 lea rbp, [rsp + 0x80] 
0x1d434ab movaps xmmword ptr [rbp + 0x250], xmm6 
0x1d434b2 mov qword ptr [rbp + 0x248], 0xfffffffffffffffe 
0x1d434bd mov rsi, rcx 
0x1d434c0 movzx ebx, byte ptr [rcx + 0x154] 
0x1d434c7 mov ecx, 2 
0x1d434cc call 0x18006cde0 
0x1d434d1 cmp bl, 1 
0x1d434d4 jne 0x181d435e1 
0x1d434da test eax, eax 
0x1d434dc je 0x181d44237 
0x1d434e2 lea rsi, [rbp + 0x60] 
0x1d434e6 mov rcx, rsi 
0x1d434e9 call 0x18006cf10 
0x1d434ee cmp qword ptr [rbp + 0x78], 0x10 
0x1d434f3 jb 0x181d434f9 
0x1d434f5 mov rsi, qword ptr [rbp + 0x60] 
0x1d434f9 lea rax, [rip + 0x7634ca8] ; 0x93781a8 
0x1d43500 mov qword ptr [rsp + 0x20], rax 
0x1d43505 mov qword ptr [rsp + 0x38], 0 
0x1d4350e mov byte ptr [rsp + 0x30], 0 
0x1d43513 mov dword ptr [rsp + 0x28], 0x166 
0x1d4351b lea r9, [rip + 0x7634ae6] ; 0x9378008 
0x1d43522 lea rcx, [rbp + 0x120] 
0x1d43529 mov edx, 2 
0x1d4352e mov r8, rsi 
0x1d43531 call 0x18006d270 
0x1d43536 nop  
0x1d43537 xorps xmm0, xmm0 
0x1d4353a movaps xmmword ptr [rbp + 0x220], xmm0 
0x1d43541 movaps xmmword ptr [rbp + 0x210], xmm0 
0x1d43548 movaps xmmword ptr [rbp + 0x200], xmm0 
0x1d4354f movaps xmmword ptr [rbp + 0x1f0], xmm0 
0x1d43556 movaps xmmword ptr [rbp + 0x1e0], xmm0 
0x1d4355d movaps xmmword ptr [rbp + 0x1d0], xmm0 
0x1d43564 movaps xmmword ptr [rbp + 0x1c0], xmm0 
0x1d4356b movaps xmmword ptr [rbp + 0x1b0], xmm0 
0x1d43572 lea rdx, [rip + 0x7634d2f] ; 0x93782a8 
0x1d43579 lea rcx, [rbp + 0x120] 
0x1d43580 lea r8, [rbp + 0x1b0] 
0x1d43587 call 0x18006d810 
0x1d4358c nop  
0x1d4358d lea rcx, [rbp + 0x120] 
0x1d43594 call 0x18006d370 
0x1d43599 mov rax, qword ptr [rbp + 0x78] 
0x1d4359d cmp rax, 0x10 
0x1d435a1 jb 0x181d44237 
0x1d435a7 mov rcx, qword ptr [rbp + 0x60] 
0x1d435ab lea rdx, [rax + 1] 
0x1d435af cmp rdx, 0x1000 
0x1d435b6 jb 0x181d435d7 
0x1d435b8 mov r8, qword ptr [rcx - 8] 
0x1d435bc add rcx, -8 
0x1d435c0 sub rcx, r8 
0x1d435c3 cmp rcx, 0x20 
0x1d435c7 jae 0x181d44252 
0x1d435cd add rax, 0x28 
0x1d435d1 mov rdx, rax 
0x1d435d4 mov rcx, r8 
0x1d435d7 call 0x187546460 
0x1d435dc jmp 0x181d44237 
0x1d435e1 test eax, eax 
0x1d435e3 je 0x181d438c8 
0x1d435e9 lea rdi, [rbp + 0xb0] 
0x1d435f0 mov rcx, rdi 
0x1d435f3 call 0x18006cf10 
0x1d435f8 cmp qword ptr [rbp + 0xc8], 0x10 
0x1d43600 jb 0x181d43609 
0x1d43602 mov rdi, qword ptr [rbp + 0xb0] 
0x1d43609 lea rax, [rip + 0x7634b98] ; 0x93781a8 
0x1d43610 mov qword ptr [rsp + 0x20], rax 
0x1d43615 mov qword ptr [rsp + 0x38], 0 
0x1d4361e mov byte ptr [rsp + 0x30], 0 
0x1d43623 mov dword ptr [rsp + 0x28], 0x169 
0x1d4362b lea r9, [rip + 0x76349d6] ; 0x9378008 
0x1d43632 lea rcx, [rbp + 0x120] 
0x1d43639 mov edx, 2 
0x1d4363e mov r8, rdi 
0x1d43641 call 0x18006d270 
0x1d43646 nop  
0x1d43647 lea rcx, [rsi + 0x10] 
0x1d4364b mov rax, qword ptr [rsi + 0x10] 
0x1d4364f mov edx, 0xc 
0x1d43654 call qword ptr [rax + 0x18] 
0x1d43657 nop  
0x1d43658 cvtsi2sd xmm3, eax 
0x1d4365c mulsd xmm3, qword ptr [rip + 0x7277ccc] ; 0x8fbb330 
0x1d43664 mov qword ptr [rbp + 0x60], 0 
0x1d4366c lea rdi, [rbp + 0x68] 
0x1d43670 lea r8, [rip + 0x7213721] ; 0x8f56d98 '%.2f'
0x1d43677 mov edx, 0x41 
0x1d4367c mov rcx, rdi 
0x1d4367f movq r9, xmm3 
0x1d43684 call 0x18005ec60 
0x1d43689 mov qword ptr [rbp + 0x60], rdi 
0x1d4368d mov edx, dword ptr [rsi + 0x5c] 
0x1d43690 sub edx, dword ptr [rsi + 0x54] 
0x1d43693 inc edx 
0x1d43695 mov qword ptr [rbp + 0xd0], 0 
0x1d436a0 mov ecx, 8 
0x1d436a5 lea rax, [rip + 0x71cdbc4] ; 0x8f11270 'ZYXWVUTSRQPONMLKJIHGFEDCBA9876543210123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ'
0x1d436ac mov r8d, edx 
0x1d436af nop  
0x1d436b0 movsxd r9, r8d 
0x1d436b3 imul r8, r9, 0x66666667 
0x1d436ba mov r10, r8 
0x1d436bd shr r10, 0x3f 
0x1d436c1 sar r8, 0x22 
0x1d436c5 add r8d, r10d 
0x1d436c8 lea r10d, [r8 + r8] 
0x1d436cc lea r10d, [r10 + r10*4] 
0x1d436d0 neg r10d 
0x1d436d3 add r10d, r9d 
0x1d436d6 add r10d, 0x23 
0x1d436da movsxd r10, r10d 
0x1d436dd movzx r10d, byte ptr [r10 + rax] 
0x1d436e2 mov byte ptr [rbp + rcx + 0xd0], r10b 
0x1d436ea inc rcx 
0x1d436ed add r9d, 9 
0x1d436f1 cmp r9d, 0x12 
0x1d436f5 ja 0x181d436b0 
0x1d436f7 test edx, edx 
0x1d436f9 jns 0x181d43706 
0x1d436fb mov byte ptr [rbp + rcx + 0xd0], 0x2d 
0x1d43703 inc rcx 
0x1d43706 lea rdx, [rbp + 0xd8] 
0x1d4370d mov byte ptr [rbp + rcx + 0xd0], 0 
0x1d43715 cmp rcx, 0xa 
0x1d43719 jl 0x181d4374c 
0x1d4371b add rcx, rbp 
0x1d4371e add rcx, 0xd0 
0x1d43725 dec rcx 
0x1d43728 lea r8, [rbp + 0xd9] 
0x1d4372f nop  
0x1d43730 movzx r9d, byte ptr [rcx] 
0x1d43734 movzx r10d, byte ptr [r8 - 1] 
0x1d43739 mov byte ptr [rcx], r10b 
0x1d4373c mov byte ptr [r8 - 1], r9b 
0x1d43740 dec rcx 
0x1d43743 cmp r8, rcx 
0x1d43746 lea r8, [r8 + 1] 
0x1d4374a jb 0x181d43730 
0x1d4374c mov qword ptr [rbp + 0xd0], rdx 
0x1d43753 mov edx, dword ptr [rsi + 0x58] 
0x1d43756 sub edx, dword ptr [rsi + 0x50] 
0x1d43759 inc edx 
0x1d4375b mov qword ptr [rbp - 0x30], 0 
0x1d43763 mov ecx, 8 
0x1d43768 mov r8d, edx 
0x1d4376b nop dword ptr [rax + rax] 
0x1d43770 movsxd r9, r8d 
0x1d43773 imul r8, r9, 0x66666667 
0x1d4377a mov r10, r8 
0x1d4377d shr r10, 0x3f 
0x1d43781 sar r8, 0x22 
0x1d43785 add r8d, r10d 
0x1d43788 lea r10d, [r8 + r8] 
0x1d4378c lea r10d, [r10 + r10*4] 
0x1d43790 neg r10d 
0x1d43793 add r10d, r9d 
0x1d43796 add r10d, 0x23 
0x1d4379a movsxd r10, r10d 
0x1d4379d movzx r10d, byte ptr [r10 + rax] 
0x1d437a2 mov byte ptr [rbp + rcx - 0x30], r10b 
0x1d437a7 inc rcx 
0x1d437aa add r9d, 9 
0x1d437ae cmp r9d, 0x12 
0x1d437b2 ja 0x181d43770 
0x1d437b4 test edx, edx 
0x1d437b6 jns 0x181d437c0 
0x1d437b8 mov byte ptr [rbp + rcx - 0x30], 0x2d 
0x1d437bd inc rcx 
0x1d437c0 lea rax, [rbp - 0x28] 
0x1d437c4 mov byte ptr [rbp + rcx - 0x30], 0 
0x1d437c9 cmp rcx, 0xa 
0x1d437cd jl 0x181d437fc 
0x1d437cf add rcx, rbp 
0x1d437d2 add rcx, -0x30 
0x1d437d6 dec rcx 
0x1d437d9 lea rdx, [rbp - 0x27] 
0x1d437dd nop dword ptr [rax] 
0x1d437e0 movzx r8d, byte ptr [rcx] 
0x1d437e4 movzx r9d, byte ptr [rdx - 1] 
0x1d437e9 mov byte ptr [rcx], r9b 
0x1d437ec mov byte ptr [rdx - 1], r8b 
0x1d437f0 dec rcx 
0x1d437f3 cmp rdx, rcx 
0x1d437f6 lea rdx, [rdx + 1] 
0x1d437fa jb 0x181d437e0 
0x1d437fc mov qword ptr [rbp - 0x30], rax 
0x1d43800 xorps xmm0, xmm0 
0x1d43803 movups xmmword ptr [rbp + 0x218], xmm0 
0x1d4380a movups xmmword ptr [rbp + 0x208], xmm0 
0x1d43811 movups xmmword ptr [rbp + 0x1f8], xmm0 
0x1d43818 movups xmmword ptr [rbp + 0x1e8], xmm0 
0x1d4381f movups xmmword ptr [rbp + 0x1d8], xmm0 
0x1d43826 movups xmmword ptr [rbp + 0x1c8], xmm0 
0x1d4382d mov qword ptr [rbp + 0x228], 0 
0x1d43838 lea rax, [rbp - 0x30] 
0x1d4383c mov qword ptr [rbp + 0x1b0], rax 
0x1d43843 lea rax, [rbp + 0xd0] 
0x1d4384a mov qword ptr [rbp + 0x1b8], rax 
0x1d43851 lea rax, [rbp + 0x60] 
0x1d43855 mov qword ptr [rbp + 0x1c0], rax 
0x1d4385c lea rdx, [rip + 0x76349ad] ; 0x9378210 
0x1d43863 lea rcx, [rbp + 0x120] 
0x1d4386a lea r8, [rbp + 0x1b0] 
0x1d43871 call 0x18006d810 
0x1d43876 nop  
0x1d43877 lea rcx, [rbp + 0x120] 
0x1d4387e call 0x18006d370 
0x1d43883 mov rax, qword ptr [rbp + 0xc8] 
0x1d4388a cmp rax, 0x10 
0x1d4388e jb 0x181d438c8 
0x1d43890 mov rcx, qword ptr [rbp + 0xb0] 
0x1d43897 lea rdx, [rax + 1] 
0x1d4389b cmp rdx, 0x1000 
0x1d438a2 jb 0x181d438c3 
0x1d438a4 mov r8, qword ptr [rcx - 8] 
0x1d438a8 add rcx, -8 
0x1d438ac sub rcx, r8 
0x1d438af cmp rcx, 0x20 
0x1d438b3 jae 0x181d44252 
0x1d438b9 add rax, 0x28 
0x1d438bd mov rdx, rax 
0x1d438c0 mov rcx, r8 
0x1d438c3 call 0x187546460 
0x1d438c8 mov ecx, 0x20 
0x1d438cd call 0x18754641c 
0x1d438d2 nop  
0x1d438d3 mov qword ptr [rbp + 0x240], rax 
0x1d438da mov rcx, rax 
0x1d438dd call 0x18052f980 
0x1d438e2 nop  
0x1d438e3 mov rax, qword ptr [rbp + 0x240] 
0x1d438ea mov qword ptr [rip + 0x9e66f6f], rax ; 0xbbaa860 
0x1d438f1 mov ecx, 0x20 
0x1d438f6 call 0x18754641c 
0x1d438fb nop  
0x1d438fc mov qword ptr [rbp + 0x240], rax 
0x1d43903 mov rcx, rax 
0x1d43906 call 0x18052f980 
0x1d4390b nop  
0x1d4390c mov rax, qword ptr [rbp + 0x240] 
0x1d43913 mov qword ptr [rip + 0x9e66f4e], rax ; 0xbbaa868 
0x1d4391a mov ecx, 2 
0x1d4391f call 0x18006cde0 
0x1d43924 test eax, eax 
0x1d43926 je 0x181d43a4f 
0x1d4392c lea rdi, [rbp + 0xd0] 
0x1d43933 mov rcx, rdi 
0x1d43936 call 0x18006cf10 
0x1d4393b cmp qword ptr [rbp + 0xe8], 0x10 
0x1d43943 jb 0x181d4394c 
0x1d43945 mov rdi, qword ptr [rbp + 0xd0] 
0x1d4394c lea rax, [rip + 0x7634855] ; 0x93781a8 
0x1d43953 mov qword ptr [rsp + 0x20], rax 
0x1d43958 mov qword ptr [rsp + 0x38], 0 
0x1d43961 mov byte ptr [rsp + 0x30], 0 
0x1d43966 mov dword ptr [rsp + 0x28], 0x189 
0x1d4396e lea r9, [rip + 0x7634693] ; 0x9378008 
0x1d43975 lea rcx, [rbp + 0x120] 
0x1d4397c mov edx, 2 
0x1d43981 mov r8, rdi 
0x1d43984 call 0x18006d270 
0x1d43989 nop  
0x1d4398a lea rax, [rip + 0x763406f] ; 0x9377a00 'grab_target_rect'
0x1d43991 mov qword ptr [rbp + 0x60], rax 
0x1d43995 mov byte ptr [rbp + 0x68], 0 
0x1d43999 xorps xmm0, xmm0 
0x1d4399c movups xmmword ptr [rbp + 0x218], xmm0 
0x1d439a3 movups xmmword ptr [rbp + 0x208], xmm0 
0x1d439aa movups xmmword ptr [rbp + 0x1f8], xmm0 
0x1d439b1 movups xmmword ptr [rbp + 0x1e8], xmm0 
0x1d439b8 movups xmmword ptr [rbp + 0x1d8], xmm0 
0x1d439bf movups xmmword ptr [rbp + 0x1c8], xmm0 
0x1d439c6 movups xmmword ptr [rbp + 0x1b8], xmm0 
0x1d439cd mov qword ptr [rbp + 0x228], 0 
0x1d439d8 lea rax, [rbp + 0x60] 
0x1d439dc mov qword ptr [rbp + 0x1b0], rax 
0x1d439e3 lea rdx, [rip + 0x763491e] ; 0x9378308 
0x1d439ea lea rcx, [rbp + 0x120] 
0x1d439f1 lea r8, [rbp + 0x1b0] 
0x1d439f8 call 0x18006d810 
0x1d439fd nop  
0x1d439fe lea rcx, [rbp + 0x120] 
0x1d43a05 call 0x18006d370 
0x1d43a0a mov rax, qword ptr [rbp + 0xe8] 
0x1d43a11 cmp rax, 0x10 
0x1d43a15 jb 0x181d43a4f 
0x1d43a17 mov rcx, qword ptr [rbp + 0xd0] 
0x1d43a1e lea rdx, [rax + 1] 
0x1d43a22 cmp rdx, 0x1000 
0x1d43a29 jb 0x181d43a4a 
0x1d43a2b mov r8, qword ptr [rcx - 8] 
0x1d43a2f add rcx, -8 
0x1d43a33 sub rcx, r8 
0x1d43a36 cmp rcx, 0x20 
0x1d43a3a jae 0x181d44252 
0x1d43a40 add rax, 0x28 
0x1d43a44 mov rdx, rax 
0x1d43a47 mov rcx, r8 
0x1d43a4a call 0x187546460 
0x1d43a4f mov ecx, 0x78 
0x1d43a54 call 0x18754641c 
0x1d43a59 xorps xmm6, xmm6 
0x1d43a5c movaps xmmword ptr [rax], xmm6 
0x1d43a5f movaps xmmword ptr [rax + 0x10], xmm6 
0x1d43a63 movaps xmmword ptr [rax + 0x20], xmm6 
0x1d43a67 movaps xmmword ptr [rax + 0x30], xmm6 
0x1d43a6b movaps xmmword ptr [rax + 0x40], xmm6 
0x1d43a6f movaps xmmword ptr [rax + 0x50], xmm6 
0x1d43a73 movaps xmmword ptr [rax + 0x60], xmm6 
0x1d43a77 mov qword ptr [rax + 0x70], 0 
0x1d43a7f mov qword ptr [rbp + 0x240], rax 
0x1d43a86 mov rcx, rax 
0x1d43a89 xor edx, edx 
0x1d43a8b call 0x1802937e0 
0x1d43a90 nop  
0x1d43a91 lea rax, [rip + 0x7634160] ; 0x9377bf8 
0x1d43a98 mov rdx, qword ptr [rbp + 0x240] 
0x1d43a9f mov qword ptr [rdx], rax 
0x1d43aa2 lea rcx, [rdx + 0x28] 
0x1d43aa6 movups xmmword ptr [rdx + 0x10], xmm6 
0x1d43aaa mov dword ptr [rdx + 0x20], 0 
0x1d43ab1 mov qword ptr [rbp + 0x238], rcx 
0x1d43ab8 call 0x18052f980 
0x1d43abd nop  
0x1d43abe mov rcx, qword ptr [rbp + 0x240] 
0x1d43ac5 add rcx, 0x48 
0x1d43ac9 call 0x18052f980 
0x1d43ace nop  
0x1d43acf mov rdi, qword ptr [rbp + 0x240] 
0x1d43ad6 mov word ptr [rdi + 0x68], 0 
0x1d43adc mov qword ptr [rdi + 0x70], 0 
0x1d43ae4 mov qword ptr [rsi + 0x138], rdi 
0x1d43aeb mov rcx, rsi 
0x1d43aee call 0x1805c0190 
0x1d43af3 mov qword ptr [rdi + 0x70], rax 
0x1d43af7 mov rcx, qword ptr [rsi + 0x138] 
0x1d43afe lea r15, [rsi + 0x108] 
0x1d43b05 mov rdx, r15 
0x1d43b08 call 0x1802950e0 
0x1d43b0d lea rcx, [rip + 0x7633f04] ; 0x9377a18 'longscreenshoter_opencvworker_thread'
0x1d43b14 mov edx, 0x24 
0x1d43b19 call 0x180027e30 
0x1d43b1e mov qword ptr [rbp + 0x120], rax 
0x1d43b25 lea rdx, [rbp + 0x120] 
0x1d43b2c mov rcx, r15 
0x1d43b2f call 0x180294a80 
0x1d43b34 nop  
0x1d43b35 mov rcx, qword ptr [rbp + 0x120] 
0x1d43b3c mov eax, dword ptr [rcx] 
0x1d43b3e cmp eax, -1 
0x1d43b41 je 0x181d43b63 
0x1d43b43 test eax, eax 
0x1d43b45 je 0x181d43b53 
0x1d43b47 lock dec dword ptr [rcx] 
0x1d43b4a jne 0x181d43b63 
0x1d43b4c mov rcx, qword ptr [rbp + 0x120] 
0x1d43b53 mov edx, 2 
0x1d43b58 mov r8d, 8 
0x1d43b5e call 0x180038930 
0x1d43b63 mov ecx, 0x38 
0x1d43b68 call 0x18754641c 
0x1d43b6d xorps xmm0, xmm0 
0x1d43b70 movaps xmmword ptr [rax], xmm0 
0x1d43b73 movaps xmmword ptr [rax + 0x10], xmm0 
0x1d43b77 movaps xmmword ptr [rax + 0x20], xmm0 
0x1d43b7b mov qword ptr [rax + 0x30], 0 
0x1d43b83 mov qword ptr [rbp + 0x240], rax 
0x1d43b8a mov rcx, rax 
0x1d43b8d xor edx, edx 
0x1d43b8f call 0x1802937e0 
0x1d43b94 nop  
0x1d43b95 lea rax, [rip + 0x763411c] ; 0x9377cb8 
0x1d43b9c mov rdx, qword ptr [rbp + 0x240] 
0x1d43ba3 mov qword ptr [rdx], rax 
0x1d43ba6 movaps xmm0, xmmword ptr [rip + 0x7210ff3] ; 0x8f54ba0 
0x1d43bad movups xmmword ptr [rdx + 0x10], xmm0 
0x1d43bb1 mov qword ptr [rdx + 0x20], 0 
0x1d43bb9 mov rcx, rdx 
0x1d43bbc add rcx, 0x28 
0x1d43bc0 lea rax, [rip + 0x9556f89] ; 0xb29ab50 
0x1d43bc7 mov qword ptr [rdx + 0x28], rax 
0x1d43bcb mov byte ptr [rdx + 0x30], 0 
0x1d43bcf mov qword ptr [rsi + 0x140], rdx 
0x1d43bd6 lea rdx, [rsi + 0x90] 
0x1d43bdd call 0x1808f3470 
0x1d43be2 mov rax, qword ptr [rsi + 0x140] 
0x1d43be9 movups xmm0, xmmword ptr [rsi + 0x50] 
0x1d43bed movups xmmword ptr [rax + 0x10], xmm0 
0x1d43bf1 mov rdi, qword ptr [rsi + 0x140] 
0x1d43bf8 mov rcx, rsi 
0x1d43bfb call 0x1805c0190 
0x1d43c00 mov qword ptr [rdi + 0x20], rax 
0x1d43c04 mov rcx, qword ptr [rsi + 0x140] 
0x1d43c0b lea rdi, [rsi + 0x118] 
0x1d43c12 mov rdx, rdi 
0x1d43c15 call 0x1802950e0 
0x1d43c1a lea rcx, [rip + 0x7633e1f] ; 0x9377a40 'longscreenshoter_grab_thread'
0x1d43c21 mov edx, 0x1c 
0x1d43c26 call 0x180027e30 
0x1d43c2b mov qword ptr [rbp + 0x120], rax 
0x1d43c32 lea rdx, [rbp + 0x120] 
0x1d43c39 mov rcx, rdi 
0x1d43c3c call 0x180294a80 
0x1d43c41 nop  
0x1d43c42 mov rcx, qword ptr [rbp + 0x120] 
0x1d43c49 mov eax, dword ptr [rcx] 
0x1d43c4b cmp eax, -1 
0x1d43c4e je 0x181d43c70 
0x1d43c50 test eax, eax 
0x1d43c52 je 0x181d43c60 
0x1d43c54 lock dec dword ptr [rcx] 
0x1d43c57 jne 0x181d43c70 
0x1d43c59 mov rcx, qword ptr [rbp + 0x120] 
0x1d43c60 mov edx, 2 
0x1d43c65 mov r8d, 8 
0x1d43c6b call 0x180038930 
0x1d43c70 mov ecx, 0x50 
0x1d43c75 call 0x18754641c 
0x1d43c7a xorps xmm0, xmm0 
0x1d43c7d movaps xmmword ptr [rax], xmm0 
0x1d43c80 movaps xmmword ptr [rax + 0x10], xmm0 
0x1d43c84 movaps xmmword ptr [rax + 0x20], xmm0 
0x1d43c88 movaps xmmword ptr [rax + 0x30], xmm0 
0x1d43c8c movaps xmmword ptr [rax + 0x40], xmm0 
0x1d43c90 mov qword ptr [rbp + 0x240], rax 
0x1d43c97 mov rcx, rax 
0x1d43c9a xor edx, edx 
0x1d43c9c call 0x1802937e0 
0x1d43ca1 nop  
0x1d43ca2 lea rax, [rip + 0x76340cf] ; 0x9377d78 
0x1d43ca9 mov rcx, qword ptr [rbp + 0x240] 
0x1d43cb0 mov qword ptr [rcx], rax 
0x1d43cb3 add rcx, 0x10 
0x1d43cb7 call 0x18052f980 
0x1d43cbc nop  
0x1d43cbd mov rdi, qword ptr [rbp + 0x240] 
0x1d43cc4 mov qword ptr [rdi + 0x48], 0 
0x1d43ccc xorps xmm0, xmm0 
0x1d43ccf movups xmmword ptr [rdi + 0x30], xmm0 
0x1d43cd3 mov qword ptr [rdi + 0x3e], 0 
0x1d43cdb mov qword ptr [rsi + 0x148], rdi 
0x1d43ce2 mov rcx, rsi 
0x1d43ce5 call 0x1805c0190 
0x1d43cea mov qword ptr [rdi + 0x48], rax 
0x1d43cee mov rcx, qword ptr [rsi + 0x148] 
0x1d43cf5 lea rdi, [rsi + 0x128] 
0x1d43cfc mov rdx, rdi 
0x1d43cff call 0x1802950e0 
0x1d43d04 lea rcx, [rip + 0x7633d55] ; 0x9377a60 'longscreenshoter_splice_thread'
0x1d43d0b mov edx, 0x1e 
0x1d43d10 call 0x180027e30 
0x1d43d15 mov qword ptr [rbp + 0x120], rax 
0x1d43d1c lea r14, [rbp + 0x120] 
0x1d43d23 mov rcx, rdi 
0x1d43d26 mov rdx, r14 
0x1d43d29 call 0x180294a80 
0x1d43d2e nop  
0x1d43d2f mov qword ptr [rbp + 0x240], rdi 
0x1d43d36 mov rcx, qword ptr [rbp + 0x120] 
0x1d43d3d mov eax, dword ptr [rcx] 
0x1d43d3f cmp eax, -1 
0x1d43d42 je 0x181d43d64 
0x1d43d44 test eax, eax 
0x1d43d46 je 0x181d43d54 
0x1d43d48 lock dec dword ptr [rcx] 
0x1d43d4b jne 0x181d43d64 
0x1d43d4d mov rcx, qword ptr [rbp + 0x120] 
0x1d43d54 mov edx, 2 
0x1d43d59 mov r8d, 8 
0x1d43d5f call 0x180038930 
0x1d43d64 mov r12, qword ptr [rsi + 0x138] 
0x1d43d6b lea rbx, [rip + 0xa2e] ; 0x1d447a0 
0x1d43d72 mov qword ptr [rbp + 0x120], rbx 
0x1d43d79 lea rdi, [rip - 0x16e9d30] ; 0x65a050 
0x1d43d80 mov qword ptr [rbp + 0x1b0], rdi 
0x1d43d87 mov ecx, 0x18 
0x1d43d8c call 0x18754641c 
0x1d43d91 mov dword ptr [rax], 1 
0x1d43d97 lea rcx, [rip - 0x141341e] ; 0x930980 
0x1d43d9e mov qword ptr [rax + 8], rcx 
0x1d43da2 mov qword ptr [rax + 0x10], rbx 
0x1d43da6 lea rbx, [rip + 0x72c186b] ; 0x9005618 
0x1d43dad mov qword ptr [rsp + 0x40], rbx 
0x1d43db2 mov qword ptr [rsp + 0x28], rax 
0x1d43db7 mov qword ptr [rsp + 0x20], r14 
0x1d43dbc mov qword ptr [rsp + 0x38], 0 
0x1d43dc5 mov dword ptr [rsp + 0x30], 0 
0x1d43dcd lea r13, [rbp + 0x20] 
0x1d43dd1 lea r8, [rbp + 0x1b0] 
0x1d43dd8 mov rcx, r13 
0x1d43ddb mov qword ptr [rbp + 0x238], r15 
0x1d43de2 mov rdx, r15 
0x1d43de5 mov r9, r12 
0x1d43de8 call 0x18029dc20 
0x1d43ded mov rcx, r13 
0x1d43df0 call 0x1802985f0 
0x1d43df5 mov r12, qword ptr [rsi + 0x140] 
0x1d43dfc lea r13, [rip + 0x9cd] ; 0x1d447d0 
0x1d43e03 mov qword ptr [rbp + 0x120], r13 
0x1d43e0a mov qword ptr [rbp + 0x1b0], rdi 
0x1d43e11 mov ecx, 0x18 
0x1d43e16 call 0x18754641c 
0x1d43e1b mov dword ptr [rax], 1 
0x1d43e21 lea rcx, [rip - 0x14134a8] ; 0x930980 
0x1d43e28 mov qword ptr [rax + 8], rcx 
0x1d43e2c mov qword ptr [rax + 0x10], r13 
0x1d43e30 mov qword ptr [rsp + 0x40], rbx 
0x1d43e35 mov qword ptr [rsp + 0x28], rax 
0x1d43e3a mov qword ptr [rsp + 0x20], r14 
0x1d43e3f mov qword ptr [rsp + 0x38], 0 
0x1d43e48 mov dword ptr [rsp + 0x30], 0 
0x1d43e50 lea r13, [rbp + 0x28] 
0x1d43e54 lea r8, [rbp + 0x1b0] 
0x1d43e5b mov rcx, r13 
0x1d43e5e lea rdx, [rsi + 0x118] 
0x1d43e65 mov r9, r12 
0x1d43e68 call 0x18029dc20 
0x1d43e6d mov rcx, r13 
0x1d43e70 call 0x1802985f0 
0x1d43e75 mov r15, qword ptr [rsi + 0x138] 
0x1d43e7c lea rdi, [rip - 0x1d38f63] ; 0xaf20 
0x1d43e83 mov qword ptr [rbp + 0x120], rdi 
0x1d43e8a mov dword ptr [rbp + 0x128], 0 
0x1d43e94 lea rax, [rip - 0x1470feb] ; 0x8d2eb0 
0x1d43e9b mov qword ptr [rbp + 0x1b0], rax 
0x1d43ea2 mov ecx, 0x20 
0x1d43ea7 call 0x18754641c 
0x1d43eac mov qword ptr [rax + 0x10], rdi 
0x1d43eb0 mov dword ptr [rax + 0x18], 0 
0x1d43eb7 mov dword ptr [rax], 1 
0x1d43ebd lea rcx, [rip - 0x1ba1244] ; 0x1a2c80 
0x1d43ec4 mov qword ptr [rax + 8], rcx 
0x1d43ec8 lea rbx, [rip + 0x73129f1] ; 0x90568c0 
0x1d43ecf mov qword ptr [rsp + 0x40], rbx 
0x1d43ed4 mov qword ptr [rsp + 0x28], rax 
0x1d43ed9 mov qword ptr [rsp + 0x20], r14 
0x1d43ede mov qword ptr [rsp + 0x38], 0 
0x1d43ee7 mov dword ptr [rsp + 0x30], 0 
0x1d43eef lea r12, [rbp + 0x30] 
0x1d43ef3 lea r8, [rbp + 0x1b0] 
0x1d43efa mov rcx, r12 
0x1d43efd mov rdx, r15 
0x1d43f00 mov r9, rsi 
0x1d43f03 call 0x18029dc20 
0x1d43f08 mov rcx, r12 
0x1d43f0b call 0x1802985f0 
0x1d43f10 mov r15, qword ptr [rsi + 0x138] 
0x1d43f17 mov r12, qword ptr [rsi + 0x148] 
0x1d43f1e lea r13, [rip + 0xaeb] ; 0x1d44a10 
0x1d43f25 mov qword ptr [rbp + 0x120], r13 
0x1d43f2c lea rax, [rip - 0x14711f3] ; 0x8d2d40 
0x1d43f33 mov qword ptr [rbp + 0x1b0], rax 
0x1d43f3a mov ecx, 0x18 
0x1d43f3f call 0x18754641c 
0x1d43f44 mov dword ptr [rax], 1 
0x1d43f4a lea rcx, [rip + 0x3caf] ; 0x1d47c00 
0x1d43f51 mov qword ptr [rax + 8], rcx 
0x1d43f55 mov qword ptr [rax + 0x10], r13 
0x1d43f59 mov qword ptr [rsp + 0x40], rbx 
0x1d43f5e mov qword ptr [rsp + 0x28], rax 
0x1d43f63 mov qword ptr [rsp + 0x20], r14 
0x1d43f68 mov qword ptr [rsp + 0x38], 0 
0x1d43f71 mov dword ptr [rsp + 0x30], 0 
0x1d43f79 lea r13, [rbp + 0x38] 
0x1d43f7d lea r8, [rbp + 0x1b0] 
0x1d43f84 mov rcx, r13 
0x1d43f87 mov rdx, r15 
0x1d43f8a mov r9, r12 
0x1d43f8d call 0x18029dc20 
0x1d43f92 mov rcx, r13 
0x1d43f95 call 0x1802985f0 
0x1d43f9a mov r15, qword ptr [rsi + 0x138] 
0x1d43fa1 mov r12, qword ptr [rsi + 0x148] 
0x1d43fa8 lea r13, [rip + 0xad1] ; 0x1d44a80 
0x1d43faf mov qword ptr [rbp + 0x120], r13 
0x1d43fb6 lea rax, [rip - 0x147120d] ; 0x8d2db0 
0x1d43fbd mov qword ptr [rbp + 0x1b0], rax 
0x1d43fc4 mov ecx, 0x18 
0x1d43fc9 call 0x18754641c 
0x1d43fce mov dword ptr [rax], 1 
0x1d43fd4 lea rcx, [rip + 0x3cd5] ; 0x1d47cb0 
0x1d43fdb mov qword ptr [rax + 8], rcx 
0x1d43fdf mov qword ptr [rax + 0x10], r13 
0x1d43fe3 mov qword ptr [rsp + 0x40], rbx 
0x1d43fe8 mov qword ptr [rsp + 0x28], rax 
0x1d43fed mov qword ptr [rsp + 0x20], r14 
0x1d43ff2 mov qword ptr [rsp + 0x38], 0 
...
