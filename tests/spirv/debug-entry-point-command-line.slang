// The command line that DebugEntryPoint records must describe the options the compilation used,
// spelled the way slangc spells them: the requested debug level and format rather than a fixed
// `-g2`, and options of every kind rather than a short list of flags.

//TEST:SIMPLE(filecheck=CHECK): -target spirv-asm -lang slang -profile glsl_460 -g3 -gdwarf -O0 -minimum-slang-optimization -line-directive-mode glsl
//TEST:SIMPLE(filecheck=KINDS): -target spirv-asm -g2 -std 2026 -fp-mode fast -denorm-mode-fp32 ftz -bindless-space-index 3 -fvk-u-shift 2 all -fvk-bind-globals 1 2 -Wno-30081 -Wall -trace-coverage-counter-width 32 -Xdxc -Zi -llvm-cpu "a b" -DFOO=1

// CHECK: [[ARGS:%[0-9]+]] = OpString "-target spirv
// CHECK-SAME: -lang slang
// CHECK-SAME: -g3
// CHECK-SAME: -gdwarf
// CHECK-SAME: -O0
// CHECK-SAME: -minimum-slang-optimization
// CHECK-SAME: -line-directive-mode glsl
// CHECK-SAME: -profile glsl_460
// CHECK-SAME: -stage compute -entry main"
// CHECK: DebugEntryPoint {{.*}} [[ARGS]]

// KINDS: [[ARGS:%[0-9]+]] = OpString "-target spirv
// KINDS-SAME: -Xdxc -Zi
// KINDS-SAME: -g2
// KINDS-SAME: -std 2026
// KINDS-SAME: -denorm-mode-fp32 ftz
// KINDS-SAME: -bindless-space-index 3
// KINDS-SAME: -fvk-u-shift 2 all
// KINDS-SAME: -fvk-bind-globals 1 2
// KINDS-SAME: -Wno-30081
// KINDS-SAME: -Wall
// KINDS-SAME: -trace-coverage-counter-width 32
// slang-test passes `"a b"` on with its quotes, so the operand holds a space and quotes. It is
// written in quotes with its own quotes escaped, `"\"a b\""`, which the disassembly escapes again.
// KINDS-SAME: -llvm-cpu \"\\\"a b\\\"\"
// KINDS-SAME: -DFOO=1
// KINDS-SAME: -fp-mode fast
// KINDS-SAME: -stage compute -entry main"
// KINDS: DebugEntryPoint {{.*}} [[ARGS]]

[shader("compute")]
[numthreads(1, 1, 1)]
void main() {}
