#ifndef LLVM_LIB_TARGET_GLACC_MCTARGETDESC_GLACCMCTARGETDESC_H
#define LLVM_LIB_TARGET_GLACC_MCTARGETDESC_GLACCMCTARGETDESC_H

#include "llvm/Support/DataTypes.h"

#include <memory>

namespace llvm
{
    class Target;
    class Triple;

    extern Target TheGlaccTarget;
}

#define GET_REGINFO_ENUM
#include "GlaccGenRegisterInfo.inc"

#define GET_INSTRINFO_ENUM
#include "GlaccGenInstrInfo.inc"

#define GET_SUBTARGETINFO_ENUM
#include "GlaccGenSubtargetInfo.inc"

#endif
