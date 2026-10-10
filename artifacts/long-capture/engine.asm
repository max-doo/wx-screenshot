AESNI-CBC+SHA1 stitch for x86_64, CRYPTOGAMS by <appro@openssl.org>
AESNI-CBC+SHA256 stitch for x86_64, CRYPTOGAMS by <appro@openssl.org>
floorVal -= step(stitchData.xyxy, floorVal) * stitchData.xyxy;
half2 stitchData = %s;
half4(%s(%s, noiseVec, stitchData), %s(%s, noiseVec, stitchData),%s(%s, noiseVec, stitchData), %s(%s, noiseVec, stitchData))
long_screenshot
longscreenshot_menu_view_style
longscreenshot_toolbar_button_size
longscreenshot_use_grabwindow
longscreenshoter_grab_thread
longscreenshoter_opencvworker_thread
longscreenshoter_splice_thread
stitchData
stitchData *= half2(2.0);
wechat_longscreenshot
wechat_longscreenshot_
weshot::LongScreenShoter
weshot::WeShotLongScreenshotmenu
FUNCTION 0x1d43370 0x1d43430 size 192
0x1d43370 push rbp 
0x1d43371 push rsi 
0x1d43372 push rdi 
0x1d43373 sub rsp, 0x80 
0x1d4337a lea rbp, [rsp + 0x80] 
0x1d43382 mov qword ptr [rbp - 8], 0xfffffffffffffffe 
0x1d4338a mov rsi, rcx 
0x1d4338d mov ecx, 0x168 
0x1d43392 call 0x18754641c 
0x1d43397 mov qword ptr [rbp - 0x10], rax 
0x1d4339b call 0x1806afd70 
0x1d433a0 nop  
0x1d433a1 mov rdi, rax 
0x1d433a4 movups xmm0, xmmword ptr [rsi + 0x30] 
0x1d433a8 movaps xmmword ptr [rbp - 0x30], xmm0 
0x1d433ac movups xmm0, xmmword ptr [rsi + 0x20] 
0x1d433b0 movaps xmmword ptr [rbp - 0x20], xmm0 
0x1d433b4 lea rcx, [rbp - 0x50] 
0x1d433b8 mov rdx, rsi 
0x1d433bb call 0x180530090 
0x1d433c0 nop  
0x1d433c1 mov qword ptr [rsp + 0x20], rdi 
0x1d433c6 lea rdx, [rbp - 0x50] 
0x1d433ca lea r8, [rbp - 0x20] 
0x1d433ce lea r9, [rbp - 0x30] 
0x1d433d2 mov rcx, qword ptr [rbp - 0x10] 
0x1d433d6 call 0x181d3ee20 
0x1d433db nop  
0x1d433dc movzx eax, byte ptr [rsi + 0x40] 
0x1d433e0 mov rdi, qword ptr [rbp - 0x10] 
0x1d433e4 mov byte ptr [rdi + 0x156], al 
0x1d433ea mov rcx, rdi 
0x1d433ed call 0x1805cbe20 
0x1d433f2 mov rcx, rdi 
0x1d433f5 call 0x181d43490 
0x1d433fa movzx eax, byte ptr [rdi + 0x154] 
0x1d43401 xor al, 1 
0x1d43403 mov byte ptr [rip + 0x9e67439], al ; 0xbbaa842 
0x1d43409 cmp byte ptr [rsi + 0x41], 1 
0x1d4340d jne 0x181d43425 
0x1d4340f mov rcx, rdi 
0x1d43412 call 0x1805bafc0 
0x1d43417 mov edx, 2 
0x1d4341c mov rcx, rax 
0x1d4341f call 0x1800762a0 
0x1d43424 nop  
0x1d43425 add rsp, 0x80 
0x1d4342c pop rdi 
0x1d4342d pop rsi 
0x1d4342e pop rbp 
0x1d4342f ret  
FUNCTION 0x1d47bb0 0x1d47bf3 size 67
0x1d47bb0 push rsi 
0x1d47bb1 sub rsp, 0x20 
0x1d47bb5 cmp ecx, 1 
0x1d47bb8 je 0x181d47be2 
0x1d47bba test ecx, ecx 
0x1d47bbc jne 0x181d47bdc 
0x1d47bbe test rdx, rdx 
0x1d47bc1 je 0x181d47bdc 
0x1d47bc3 lea rcx, [rdx + 0x10] 
0x1d47bc7 mov rsi, rdx 
0x1d47bca call 0x180530300 
0x1d47bcf mov rcx, rsi 
0x1d47bd2 add rsp, 0x20 
0x1d47bd6 pop rsi 
0x1d47bd7 jmp 0x187546458 
0x1d47bdc add rsp, 0x20 
0x1d47be0 pop rsi 
0x1d47be1 ret  
0x1d47be2 add rdx, 0x10 
0x1d47be6 mov rcx, rdx 
0x1d47be9 add rsp, 0x20 
0x1d47bed pop rsi 
0x1d47bee jmp 0x181d43370 
