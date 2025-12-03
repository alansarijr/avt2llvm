source_filename = "test"
target datalayout = "e-p:32:32-f64:32:64-f80:32-n8:16:32-S128"

@eax = internal unnamed_addr global i32 0
@edx = internal unnamed_addr global i32 0
@ebx = internal unnamed_addr global i32 0

define i32 @_init() local_unnamed_addr {
dec_label_pc_1000:
  %eax.global-to-local = alloca i32, align 4
  %tmp226 = load i32, i32* %eax.global-to-local, align 4
  ret i32 %tmp226
}

define i32 @function_1002() local_unnamed_addr {
dec_label_pc_1002:
  %ds.global-to-local = alloca i16, align 2
  %ebx.global-to-local = alloca i32, align 4
  %v0_1002 = load i16, i16* %ds.global-to-local, align 2
  %v1_1003 = sext i16 %v0_1002 to i32
  %v2_1003 = call i32 @__asm_sti(i32 %v1_1003)
  store i32 %v2_1003, i32* @eax, align 4
  %v0_1004 = load i32, i32* %ebx.global-to-local, align 4
  %v1_1008 = call i32 @__x86.get_pc_thunk.bx(i32 %v0_1004)
  %v0_100d = load i32, i32* @ebx, align 4
  %v1_100d = add i32 %v0_100d, 12235
  store i32 %v1_100d, i32* %ebx.global-to-local, align 4
  %v1_1013 = add i32 %v0_100d, 12263
  %v2_1013 = inttoptr i32 %v1_1013 to i32*
  %v3_1013 = load i32, i32* %v2_1013, align 4
  store i32 %v0_1004, i32* %ebx.global-to-local, align 4
  ret i32 %v3_1013

; uselistorder directives
  uselistorder i32* %ebx.global-to-local, { 1, 2, 0 }
}

define i32 @function_1040(i32 %arg1, i32 %arg2, i32 %arg3, i32 %arg4, i32 %arg5) local_unnamed_addr {
dec_label_pc_1040:
  %v0_1040 = load i32, i32* @eax, align 4
  ret i32 %v0_1040
}

define i32 @function_1050(i32 %arg1) local_unnamed_addr {
dec_label_pc_1050:
  %v0_1050 = load i32, i32* @eax, align 4
  ret i32 %v0_1050
}

define i32 @function_1060(i32 %arg1) local_unnamed_addr {
dec_label_pc_1060:
  %v0_1060 = load i32, i32* @eax, align 4
  ret i32 %v0_1060
}

define i32 @_start() local_unnamed_addr {
dec_label_pc_1070:
  %eax.global-to-local = alloca i32, align 4
  %tmp226 = load i32, i32* %eax.global-to-local, align 4
  ret i32 %tmp226
}

define i32 @function_1072() local_unnamed_addr {
dec_label_pc_1072:
  %ds.global-to-local = alloca i16, align 2
  %edx.global-to-local = alloca i32, align 4
  %esi.global-to-local = alloca i32, align 4
  %stack_var_-4 = alloca i32, align 4
  %stack_var_2 = alloca i32, align 4
  %v0_1072 = load i16, i16* %ds.global-to-local, align 2
  %v1_1073 = sext i16 %v0_1072 to i32
  %v2_1073 = call i32 @__asm_sti(i32 %v1_1073)
  store i32 %v2_1073, i32* @eax, align 4
  %v3_1076 = sext i16 %v0_1072 to i32
  store i32 %v3_1076, i32* %esi.global-to-local, align 4
  %v5_1076 = ptrtoint i32* %stack_var_2 to i32
  store i32 %v2_1073, i32* %stack_var_-4, align 4
  %v4_107c = ptrtoint i32* %stack_var_-4 to i32
  %v0_107e = load i32, i32* %edx.global-to-local, align 4
  %v3_107f = call i32 @function_109c(i32 %v0_107e, i32 %v4_107c, i32 %v2_1073)
  store i32 %v3_107f, i32* @eax, align 4
  %v0_1084 = load i32, i32* @ebx, align 4
  %v0_108f = load i32, i32* %esi.global-to-local, align 4
  %v1_1090 = add i32 %v0_1084, 12148
  %v2_1090 = inttoptr i32 %v1_1090 to i32*
  %v3_1090 = load i32, i32* %v2_1090, align 4
  %v5_1096 = call i32 @function_1040(i32 %v3_1090, i32 %v0_108f, i32 %v5_1076, i32 0, i32 0)
  %v0_109b = call i32 @__asm_hlt()
  ret i32 %v0_109b
}

define i32 @function_109c(i32 %arg1, i32 %arg2, i32 %arg3) local_unnamed_addr {
dec_label_pc_109c:
  store i32 %arg1, i32* @ebx, align 4
  %v0_109f = load i32, i32* @eax, align 4
  ret i32 %v0_109f
}

define i32 @__x86.get_pc_thunk.bx(i32 %arg1) local_unnamed_addr {
dec_label_pc_10a0:
  store i32 %arg1, i32* @ebx, align 4
  %v0_10a3 = load i32, i32* @eax, align 4
  ret i32 %v0_10a3
}

define i32 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10b0:
  %v0_10b0 = call i32 @__x86.get_pc_thunk.dx()
  %v0_10b5 = load i32, i32* @edx, align 4
  %v1_10bb = add i32 %v0_10b5, 12115
  ret i32 %v1_10bb
}

define i32 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1132:
  %v0_10f0 = call i32 @__x86.get_pc_thunk.dx()
  ret i32 0

; uselistorder directives
  uselistorder i32 ()* @__x86.get_pc_thunk.dx, { 1, 0 }
}

define i32 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1140:
  %eax.global-to-local = alloca i32, align 4
  %tmp226 = load i32, i32* %eax.global-to-local, align 4
  ret i32 %tmp226
}

define i32 @function_1142() local_unnamed_addr {
dec_label_pc_1142:
  %ds.global-to-local = alloca i16, align 2
  %eax.global-to-local = alloca i32, align 4
  %ebx.global-to-local = alloca i32, align 4
  %stack_var_-10 = alloca i32, align 4
  %v0_1142 = load i16, i16* %ds.global-to-local, align 2
  %v1_1143 = sext i16 %v0_1142 to i32
  %v2_1143 = call i32 @__asm_sti(i32 %v1_1143)
  store i32 %v2_1143, i32* @eax, align 4
  %v0_1147 = load i32, i32* %ebx.global-to-local, align 4
  store i32 %v0_1147, i32* %stack_var_-10, align 4
  %v1_1148 = call i32 @__x86.get_pc_thunk.bx(i32 %v0_1147)
  store i32 %v1_1148, i32* %eax.global-to-local, align 4
  %v0_114d = load i32, i32* @ebx, align 4
  %v1_114d = add i32 %v0_114d, 11915
  store i32 %v1_114d, i32* %ebx.global-to-local, align 4
  %v1_1156 = add i32 %v0_114d, 11963
  %v2_1156 = inttoptr i32 %v1_1156 to i8*
  %v3_1156 = load i8, i8* %v2_1156, align 1
  %v10_1156 = icmp eq i8 %v3_1156, 0
  %v1_115d = icmp eq i1 %v10_1156, false
  br i1 %v1_115d, label %dec_label_pc_1186, label %dec_label_pc_115f

dec_label_pc_115f:                                ; preds = %dec_label_pc_1142
  %v1_115f = add i32 %v0_114d, 11939
  %v2_115f = inttoptr i32 %v1_115f to i32*
  %v3_115f = load i32, i32* %v2_115f, align 4
  store i32 %v3_115f, i32* @eax, align 4
  %v1_1165 = icmp eq i32 %v3_115f, 0
  br i1 %v1_1165, label %dec_label_pc_117a, label %dec_label_pc_1169

dec_label_pc_1169:                                ; preds = %dec_label_pc_115f
  %v1_116c = add i32 %v0_114d, 11959
  %v2_116c = inttoptr i32 %v1_116c to i32*
  %v3_116c = load i32, i32* %v2_116c, align 4
  %v1_1172 = call i32 @function_1060(i32 %v3_116c)
  store i32 %v1_1172, i32* @eax, align 4
  br label %dec_label_pc_117a

dec_label_pc_117a:                                ; preds = %dec_label_pc_1169, %dec_label_pc_115f
  %v0_117a = call i32 @deregister_tm_clones()
  store i32 %v0_117a, i32* %eax.global-to-local, align 4
  %v0_117f = load i32, i32* %ebx.global-to-local, align 4
  %v1_117f = add i32 %v0_117f, 48
  %v2_117f = inttoptr i32 %v1_117f to i8*
  store i8 1, i8* %v2_117f, align 1
  %v0_118a.pre = load i32, i32* %eax.global-to-local, align 4
  br label %dec_label_pc_1186

dec_label_pc_1186:                                ; preds = %dec_label_pc_117a, %dec_label_pc_1142
  %v0_118a = phi i32 [ %v0_118a.pre, %dec_label_pc_117a ], [ %v1_1148, %dec_label_pc_1142 ]
  %v3_1186 = load i32, i32* %stack_var_-10, align 4
  store i32 %v3_1186, i32* %ebx.global-to-local, align 4
  ret i32 %v0_118a

; uselistorder directives
  uselistorder i32* %ebx.global-to-local, { 1, 2, 3, 0 }
  uselistorder i32* @ebx, { 0, 4, 1, 2, 3 }
}

define i32 @frame_dummy() local_unnamed_addr {
dec_label_pc_1190:
  %eax.global-to-local = alloca i32, align 4
  %tmp226 = load i32, i32* %eax.global-to-local, align 4
  ret i32 %tmp226
}

define i32 @function_1192() local_unnamed_addr {
dec_label_pc_1192:
  %ds.global-to-local = alloca i16, align 2
  %v0_1192 = load i16, i16* %ds.global-to-local, align 2
  %v1_1193 = sext i16 %v0_1192 to i32
  %v2_1193 = call i32 @__asm_sti(i32 %v1_1193)
  store i32 %v2_1193, i32* @eax, align 4
  %v0_1194 = call i32 @register_tm_clones()
  ret i32 %v0_1194
}

define i32 @__x86.get_pc_thunk.dx() local_unnamed_addr {
dec_label_pc_1199:
  %v0_119c = load i32, i32* @eax, align 4
  ret i32 %v0_119c
}

define i32 @main(i32 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_119d:
  %ebx.global-to-local = alloca i32, align 4
  %stack_var_4 = alloca i32, align 4
  %v2_119d = ptrtoint i32* %stack_var_4 to i32
  %v0_11aa = load i32, i32* %ebx.global-to-local, align 4
  %v3_11ac = call i32 @__x86.get_pc_thunk.ax(i32 %v2_119d, i32 %v0_11aa, i32 %argc)
  %v1_11b1 = add i32 %v3_11ac, 11815
  store i32 %v1_11b1, i32* @eax, align 4
  %v1_11b9 = add i32 %v3_11ac, 3671
  store i32 %v1_11b1, i32* %ebx.global-to-local, align 4
  %v1_11c2 = call i32 @function_1050(i32 %v1_11b9)
  store i32 %v0_11aa, i32* %ebx.global-to-local, align 4
  ret i32 0

; uselistorder directives
  uselistorder i32* %ebx.global-to-local, { 1, 2, 0 }
}

define i32 @__x86.get_pc_thunk.ax(i32 %arg1, i32 %arg2, i32 %arg3) local_unnamed_addr {
dec_label_pc_11d9:
  ret i32 %arg1
}

define i32 @_fini() local_unnamed_addr {
dec_label_pc_11e0:
  %eax.global-to-local = alloca i32, align 4
  %tmp226 = load i32, i32* %eax.global-to-local, align 4
  ret i32 %tmp226
}

define i32 @function_11e2() local_unnamed_addr {
dec_label_pc_11e2:
  %ds.global-to-local = alloca i16, align 2
  %ebx.global-to-local = alloca i32, align 4
  %v0_11e2 = load i16, i16* %ds.global-to-local, align 2
  %v1_11e3 = sext i16 %v0_11e2 to i32
  %v2_11e3 = call i32 @__asm_sti(i32 %v1_11e3)
  store i32 %v2_11e3, i32* @eax, align 4
  %v0_11e4 = load i32, i32* %ebx.global-to-local, align 4
  %v1_11e8 = call i32 @__x86.get_pc_thunk.bx(i32 %v0_11e4)
  store i32 %v0_11e4, i32* %ebx.global-to-local, align 4
  ret i32 %v1_11e8

; uselistorder directives
  uselistorder i32* %ebx.global-to-local, { 1, 0 }
  uselistorder i32 (i32)* @__x86.get_pc_thunk.bx, { 2, 1, 0 }
  uselistorder i32 0, { 0, 4, 1, 2, 3, 5, 6, 7 }
  uselistorder i32* @eax, { 7, 14, 9, 6, 11, 12, 5, 10, 1, 13, 4, 2, 8, 0, 3 }
  uselistorder i32 (i32)* @__asm_sti, { 4, 3, 2, 1, 0 }
  uselistorder i32 1, { 2, 1, 13, 17, 0, 3, 14, 18, 4, 5, 6, 15, 20, 19, 8, 9, 7, 16, 10, 11, 12 }
}

declare i32 @__asm_sti(i32) local_unnamed_addr

declare i32 @__asm_hlt() local_unnamed_addr
