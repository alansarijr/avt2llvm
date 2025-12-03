source_filename = "test"
target datalayout = "e-p:3 2:3 2-f6 4:3 2:6 4-f8 0:3 2-n8:1 6:3 2-S1 2 8"

@eax = internal unnamed_addr global i3 2 0
@edx = internal unnamed_addr global i3 2 0
@ebx = internal unnamed_addr global i3 2 0

define i3 2 @_init (  )  local_unnamed_addr  { 
dec_label_pc_1 0 0 0:
  %eax.global-to-local = alloca i3 2 ,  align 4
  %tmp2 2 6 = load i3 2 ,  i3 2 *  %eax.global-to-local ,  align 4
  ret i3 2 %tmp2 2 6
 } 

define i3 2 @func_0 (  )  local_unnamed_addr  { 
dec_label_pc_1 0 0 2:
  %ds.global-to-local = alloca i1 6 ,  align 2
  %ebx.global-to-local = alloca i3 2 ,  align 4
  %v0_1 0 0 2 = load i1 6 ,  i1 6 *  %ds.global-to-local ,  align 2
  %v1_1 0 0 3 = sext i1 6 %v0_1 0 0 2 to i3 2
  %v2_1 0 0 3 = call i3 2 @__asm_sti ( i3 2 %v1_1 0 0 3 ) 
  store i3 2 %v2_1 0 0 3 ,  i3 2 *  @eax ,  align 4
  %v0_1 0 0 4 = load i3 2 ,  i3 2 *  %ebx.global-to-local ,  align 4
  %v1_1 0 0 8 = call i3 2 @__x8 6.get_pc_thunk.bx ( i3 2 %v0_1 0 0 4 ) 
  %v0_1 0 0d = load i3 2 ,  i3 2 *  @ebx ,  align 4
  %v1_1 0 0d = add i3 2 %v0_1 0 0d ,  1 2 2 3 5
  store i3 2 %v1_1 0 0d ,  i3 2 *  %ebx.global-to-local ,  align 4
  %v1_1 0 1 3 = add i3 2 %v0_1 0 0d ,  1 2 2 6 3
  %v2_1 0 1 3 = inttoptr i3 2 %v1_1 0 1 3 to i3 2 * 
  %v3_1 0 1 3 = load i3 2 ,  i3 2 *  %v2_1 0 1 3 ,  align 4
  store i3 2 %v0_1 0 0 4 ,  i3 2 *  %ebx.global-to-local ,  align 4
  ret i3 2 %v3_1 0 1 3

; uselistorder directives
  uselistorder i3 2 *  %ebx.global-to-local ,   {  1 ,  2 ,  0  } 
 } 

define i3 2 @func_1 ( i3 2 %arg1 ,  i3 2 %arg2 ,  i3 2 %arg3 ,  i3 2 %arg4 ,  i3 2 %arg5 )  local_unnamed_addr  { 
dec_label_pc_1 0 4 0:
  %v0_1 0 4 0 = load i3 2 ,  i3 2 *  @eax ,  align 4
  ret i3 2 %v0_1 0 4 0
 } 

define i3 2 @func_2 ( i3 2 %arg1 )  local_unnamed_addr  { 
dec_label_pc_1 0 5 0:
  %v0_1 0 5 0 = load i3 2 ,  i3 2 *  @eax ,  align 4
  ret i3 2 %v0_1 0 5 0
 } 

define i3 2 @func_3 ( i3 2 %arg1 )  local_unnamed_addr  { 
dec_label_pc_1 0 6 0:
  %v0_1 0 6 0 = load i3 2 ,  i3 2 *  @eax ,  align 4
  ret i3 2 %v0_1 0 6 0
 } 

define i3 2 @_start (  )  local_unnamed_addr  { 
dec_label_pc_1 0 7 0:
  %eax.global-to-local = alloca i3 2 ,  align 4
  %tmp2 2 6 = load i3 2 ,  i3 2 *  %eax.global-to-local ,  align 4
  ret i3 2 %tmp2 2 6
 } 

define i3 2 @func_4 (  )  local_unnamed_addr  { 
dec_label_pc_1 0 7 2:
  %ds.global-to-local = alloca i1 6 ,  align 2
  %edx.global-to-local = alloca i3 2 ,  align 4
  %esi.global-to-local = alloca i3 2 ,  align 4
  %stack_var_-4 = alloca i3 2 ,  align 4
  %stack_var_2 = alloca i3 2 ,  align 4
  %v0_1 0 7 2 = load i1 6 ,  i1 6 *  %ds.global-to-local ,  align 2
  %v1_1 0 7 3 = sext i1 6 %v0_1 0 7 2 to i3 2
  %v2_1 0 7 3 = call i3 2 @__asm_sti ( i3 2 %v1_1 0 7 3 ) 
  store i3 2 %v2_1 0 7 3 ,  i3 2 *  @eax ,  align 4
  %v3_1 0 7 6 = sext i1 6 %v0_1 0 7 2 to i3 2
  store i3 2 %v3_1 0 7 6 ,  i3 2 *  %esi.global-to-local ,  align 4
  %v5_1 0 7 6 = ptrtoint i3 2 *  %stack_var_2 to i3 2
  store i3 2 %v2_1 0 7 3 ,  i3 2 *  %stack_var_-4 ,  align 4
  %v4_1 0 7c = ptrtoint i3 2 *  %stack_var_-4 to i3 2
  %v0_1 0 7e = load i3 2 ,  i3 2 *  %edx.global-to-local ,  align 4
  %v3_1 0 7f = call i3 2 @func_5 ( i3 2 %v0_1 0 7e ,  i3 2 %v4_1 0 7c ,  i3 2 %v2_1 0 7 3 ) 
  store i3 2 %v3_1 0 7f ,  i3 2 *  @eax ,  align 4
  %v0_1 0 8 4 = load i3 2 ,  i3 2 *  @ebx ,  align 4
  %v0_1 0 8f = load i3 2 ,  i3 2 *  %esi.global-to-local ,  align 4
  %v1_1 0 9 0 = add i3 2 %v0_1 0 8 4 ,  1 2 1 4 8
  %v2_1 0 9 0 = inttoptr i3 2 %v1_1 0 9 0 to i3 2 * 
  %v3_1 0 9 0 = load i3 2 ,  i3 2 *  %v2_1 0 9 0 ,  align 4
  %v5_1 0 9 6 = call i3 2 @func_1 ( i3 2 %v3_1 0 9 0 ,  i3 2 %v0_1 0 8f ,  i3 2 %v5_1 0 7 6 ,  i3 2 0 ,  i3 2 0 ) 
  %v0_1 0 9b = call i3 2 @__asm_hlt (  ) 
  ret i3 2 %v0_1 0 9b
 } 

define i3 2 @func_5 ( i3 2 %arg1 ,  i3 2 %arg2 ,  i3 2 %arg3 )  local_unnamed_addr  { 
dec_label_pc_1 0 9c:
  store i3 2 %arg1 ,  i3 2 *  @ebx ,  align 4
  %v0_1 0 9f = load i3 2 ,  i3 2 *  @eax ,  align 4
  ret i3 2 %v0_1 0 9f
 } 

define i3 2 @__x8 6.get_pc_thunk.bx ( i3 2 %arg1 )  local_unnamed_addr  { 
dec_label_pc_1 0a0:
  store i3 2 %arg1 ,  i3 2 *  @ebx ,  align 4
  %v0_1 0a3 = load i3 2 ,  i3 2 *  @eax ,  align 4
  ret i3 2 %v0_1 0a3
 } 

define i3 2 @deregister_tm_clones (  )  local_unnamed_addr  { 
dec_label_pc_1 0b0:
  %v0_1 0b0 = call i3 2 @__x8 6.get_pc_thunk.dx (  ) 
  %v0_1 0b5 = load i3 2 ,  i3 2 *  @edx ,  align 4
  %v1_1 0bb = add i3 2 %v0_1 0b5 ,  1 2 1 1 5
  ret i3 2 %v1_1 0bb
 } 

define i3 2 @register_tm_clones (  )  local_unnamed_addr  { 
dec_label_pc_1 1 3 2:
  %v0_1 0f0 = call i3 2 @__x8 6.get_pc_thunk.dx (  ) 
  ret i3 2 0

; uselistorder directives
  uselistorder i3 2  (  )  *  @__x8 6.get_pc_thunk.dx ,   {  1 ,  0  } 
 } 

define i3 2 @__do_global_dtors_aux (  )  local_unnamed_addr  { 
dec_label_pc_1 1 4 0:
  %eax.global-to-local = alloca i3 2 ,  align 4
  %tmp2 2 6 = load i3 2 ,  i3 2 *  %eax.global-to-local ,  align 4
  ret i3 2 %tmp2 2 6
 } 

define i3 2 @func_6 (  )  local_unnamed_addr  { 
dec_label_pc_1 1 4 2:
  %ds.global-to-local = alloca i1 6 ,  align 2
  %eax.global-to-local = alloca i3 2 ,  align 4
  %ebx.global-to-local = alloca i3 2 ,  align 4
  %stack_var_-1 0 = alloca i3 2 ,  align 4
  %v0_1 1 4 2 = load i1 6 ,  i1 6 *  %ds.global-to-local ,  align 2
  %v1_1 1 4 3 = sext i1 6 %v0_1 1 4 2 to i3 2
  %v2_1 1 4 3 = call i3 2 @__asm_sti ( i3 2 %v1_1 1 4 3 ) 
  store i3 2 %v2_1 1 4 3 ,  i3 2 *  @eax ,  align 4
  %v0_1 1 4 7 = load i3 2 ,  i3 2 *  %ebx.global-to-local ,  align 4
  store i3 2 %v0_1 1 4 7 ,  i3 2 *  %stack_var_-1 0 ,  align 4
  %v1_1 1 4 8 = call i3 2 @__x8 6.get_pc_thunk.bx ( i3 2 %v0_1 1 4 7 ) 
  store i3 2 %v1_1 1 4 8 ,  i3 2 *  %eax.global-to-local ,  align 4
  %v0_1 1 4d = load i3 2 ,  i3 2 *  @ebx ,  align 4
  %v1_1 1 4d = add i3 2 %v0_1 1 4d ,  1 1 9 1 5
  store i3 2 %v1_1 1 4d ,  i3 2 *  %ebx.global-to-local ,  align 4
  %v1_1 1 5 6 = add i3 2 %v0_1 1 4d ,  1 1 9 6 3
  %v2_1 1 5 6 = inttoptr i3 2 %v1_1 1 5 6 to i8 * 
  %v3_1 1 5 6 = load i8 ,  i8 *  %v2_1 1 5 6 ,  align 1
  %v1 0_1 1 5 6 = icmp eq i8 %v3_1 1 5 6 ,  0
  %v1_1 1 5d = icmp eq i1 %v1 0_1 1 5 6 ,  false
  br i1 %v1_1 1 5d ,  label %dec_label_pc_1 1 8 6 ,  label %dec_label_pc_1 1 5f

dec_label_pc_1 1 5f:                                ; preds = %dec_label_pc_1 1 4 2
  %v1_1 1 5f = add i3 2 %v0_1 1 4d ,  1 1 9 3 9
  %v2_1 1 5f = inttoptr i3 2 %v1_1 1 5f to i3 2 * 
  %v3_1 1 5f = load i3 2 ,  i3 2 *  %v2_1 1 5f ,  align 4
  store i3 2 %v3_1 1 5f ,  i3 2 *  @eax ,  align 4
  %v1_1 1 6 5 = icmp eq i3 2 %v3_1 1 5f ,  0
  br i1 %v1_1 1 6 5 ,  label %dec_label_pc_1 1 7a ,  label %dec_label_pc_1 1 6 9

dec_label_pc_1 1 6 9:                                ; preds = %dec_label_pc_1 1 5f
  %v1_1 1 6c = add i3 2 %v0_1 1 4d ,  1 1 9 5 9
  %v2_1 1 6c = inttoptr i3 2 %v1_1 1 6c to i3 2 * 
  %v3_1 1 6c = load i3 2 ,  i3 2 *  %v2_1 1 6c ,  align 4
  %v1_1 1 7 2 = call i3 2 @func_3 ( i3 2 %v3_1 1 6c ) 
  store i3 2 %v1_1 1 7 2 ,  i3 2 *  @eax ,  align 4
  br label %dec_label_pc_1 1 7a

dec_label_pc_1 1 7a:                                ; preds = %dec_label_pc_1 1 6 9 ,  %dec_label_pc_1 1 5f
  %v0_1 1 7a = call i3 2 @deregister_tm_clones (  ) 
  store i3 2 %v0_1 1 7a ,  i3 2 *  %eax.global-to-local ,  align 4
  %v0_1 1 7f = load i3 2 ,  i3 2 *  %ebx.global-to-local ,  align 4
  %v1_1 1 7f = add i3 2 %v0_1 1 7f ,  4 8
  %v2_1 1 7f = inttoptr i3 2 %v1_1 1 7f to i8 * 
  store i8 1 ,  i8 *  %v2_1 1 7f ,  align 1
  %v0_1 1 8a.pre = load i3 2 ,  i3 2 *  %eax.global-to-local ,  align 4
  br label %dec_label_pc_1 1 8 6

dec_label_pc_1 1 8 6:                                ; preds = %dec_label_pc_1 1 7a ,  %dec_label_pc_1 1 4 2
  %v0_1 1 8a = phi i3 2  [  %v0_1 1 8a.pre ,  %dec_label_pc_1 1 7a  ]  ,   [  %v1_1 1 4 8 ,  %dec_label_pc_1 1 4 2  ] 
  %v3_1 1 8 6 = load i3 2 ,  i3 2 *  %stack_var_-1 0 ,  align 4
  store i3 2 %v3_1 1 8 6 ,  i3 2 *  %ebx.global-to-local ,  align 4
  ret i3 2 %v0_1 1 8a

; uselistorder directives
  uselistorder i3 2 *  %ebx.global-to-local ,   {  1 ,  2 ,  3 ,  0  } 
  uselistorder i3 2 *  @ebx ,   {  0 ,  4 ,  1 ,  2 ,  3  } 
 } 

define i3 2 @frame_dummy (  )  local_unnamed_addr  { 
dec_label_pc_1 1 9 0:
  %eax.global-to-local = alloca i3 2 ,  align 4
  %tmp2 2 6 = load i3 2 ,  i3 2 *  %eax.global-to-local ,  align 4
  ret i3 2 %tmp2 2 6
 } 

define i3 2 @func_7 (  )  local_unnamed_addr  { 
dec_label_pc_1 1 9 2:
  %ds.global-to-local = alloca i1 6 ,  align 2
  %v0_1 1 9 2 = load i1 6 ,  i1 6 *  %ds.global-to-local ,  align 2
  %v1_1 1 9 3 = sext i1 6 %v0_1 1 9 2 to i3 2
  %v2_1 1 9 3 = call i3 2 @__asm_sti ( i3 2 %v1_1 1 9 3 ) 
  store i3 2 %v2_1 1 9 3 ,  i3 2 *  @eax ,  align 4
  %v0_1 1 9 4 = call i3 2 @register_tm_clones (  ) 
  ret i3 2 %v0_1 1 9 4
 } 

define i3 2 @__x8 6.get_pc_thunk.dx (  )  local_unnamed_addr  { 
dec_label_pc_1 1 9 9:
  %v0_1 1 9c = load i3 2 ,  i3 2 *  @eax ,  align 4
  ret i3 2 %v0_1 1 9c
 } 

define i3 2 @main ( i3 2 %argc ,  i8 *  *  %argv )  local_unnamed_addr  { 
dec_label_pc_1 1 9d:
  %ebx.global-to-local = alloca i3 2 ,  align 4
  %stack_var_4 = alloca i3 2 ,  align 4
  %v2_1 1 9d = ptrtoint i3 2 *  %stack_var_4 to i3 2
  %v0_1 1aa = load i3 2 ,  i3 2 *  %ebx.global-to-local ,  align 4
  %v3_1 1ac = call i3 2 @__x8 6.get_pc_thunk.ax ( i3 2 %v2_1 1 9d ,  i3 2 %v0_1 1aa ,  i3 2 %argc ) 
  %v1_1 1b1 = add i3 2 %v3_1 1ac ,  1 1 8 1 5
  store i3 2 %v1_1 1b1 ,  i3 2 *  @eax ,  align 4
  %v1_1 1b9 = add i3 2 %v3_1 1ac ,  3 6 7 1
  store i3 2 %v1_1 1b1 ,  i3 2 *  %ebx.global-to-local ,  align 4
  %v1_1 1c2 = call i3 2 @func_2 ( i3 2 %v1_1 1b9 ) 
  store i3 2 %v0_1 1aa ,  i3 2 *  %ebx.global-to-local ,  align 4
  ret i3 2 0

; uselistorder directives
  uselistorder i3 2 *  %ebx.global-to-local ,   {  1 ,  2 ,  0  } 
 } 

define i3 2 @__x8 6.get_pc_thunk.ax ( i3 2 %arg1 ,  i3 2 %arg2 ,  i3 2 %arg3 )  local_unnamed_addr  { 
dec_label_pc_1 1d9:
  ret i3 2 %arg1
 } 

define i3 2 @_fini (  )  local_unnamed_addr  { 
dec_label_pc_1 1e0:
  %eax.global-to-local = alloca i3 2 ,  align 4
  %tmp2 2 6 = load i3 2 ,  i3 2 *  %eax.global-to-local ,  align 4
  ret i3 2 %tmp2 2 6
 } 

define i3 2 @func_8 (  )  local_unnamed_addr  { 
dec_label_pc_1 1e2:
  %ds.global-to-local = alloca i1 6 ,  align 2
  %ebx.global-to-local = alloca i3 2 ,  align 4
  %v0_1 1e2 = load i1 6 ,  i1 6 *  %ds.global-to-local ,  align 2
  %v1_1 1e3 = sext i1 6 %v0_1 1e2 to i3 2
  %v2_1 1e3 = call i3 2 @__asm_sti ( i3 2 %v1_1 1e3 ) 
  store i3 2 %v2_1 1e3 ,  i3 2 *  @eax ,  align 4
  %v0_1 1e4 = load i3 2 ,  i3 2 *  %ebx.global-to-local ,  align 4
  %v1_1 1e8 = call i3 2 @__x8 6.get_pc_thunk.bx ( i3 2 %v0_1 1e4 ) 
  store i3 2 %v0_1 1e4 ,  i3 2 *  %ebx.global-to-local ,  align 4
  ret i3 2 %v1_1 1e8

; uselistorder directives
  uselistorder i3 2 *  %ebx.global-to-local ,   {  1 ,  0  } 
  uselistorder i3 2  ( i3 2 )  *  @__x8 6.get_pc_thunk.bx ,   {  2 ,  1 ,  0  } 
  uselistorder i3 2 0 ,   {  0 ,  4 ,  1 ,  2 ,  3 ,  5 ,  6 ,  7  } 
  uselistorder i3 2 *  @eax ,   {  7 ,  1 4 ,  9 ,  6 ,  1 1 ,  1 2 ,  5 ,  1 0 ,  1 ,  1 3 ,  4 ,  2 ,  8 ,  0 ,  3  } 
  uselistorder i3 2  ( i3 2 )  *  @__asm_sti ,   {  4 ,  3 ,  2 ,  1 ,  0  } 
  uselistorder i3 2 1 ,   {  2 ,  1 ,  1 3 ,  1 7 ,  0 ,  3 ,  1 4 ,  1 8 ,  4 ,  5 ,  6 ,  1 5 ,  2 0 ,  1 9 ,  8 ,  9 ,  7 ,  1 6 ,  1 0 ,  1 1 ,  1 2  } 
 } 

declare i3 2 @__asm_sti ( i3 2 )  local_unnamed_addr

declare i3 2 @__asm_hlt (  )  local_unnamed_addr
