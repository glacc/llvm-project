#include "GlaccTargetInfo.h"
#include "llvm/IR/Module.h"
#include "llvm/MC/TargetRegistry.h"

using namespace llvm;

extern "C" void LLVMInitializeGlaccTargetInfo()
{
    RegisterTarget<Triple::glacc, false> X
    (
        TheGlaccTarget, "Glacc", "Glacc's custom ISA", "Glacc"
    );
}
