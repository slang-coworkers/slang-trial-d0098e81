// The LLVM compile unit records the compiler command line in its `flags`. It must name the
// options the compilation used, not only a short list of flags.

//TEST:SIMPLE(filecheck=CHECK): -target llvm-host-ir -emit-cpu-via-llvm -whole-program -g2 -O0 -fp-mode fast

// CHECK: DICompileUnit({{.*}} flags: "
// CHECK-SAME: -g2
// CHECK-SAME: -O0
// CHECK-SAME: -fp-mode fast

export int add(int a, int b)
{
    return a + b;
}
