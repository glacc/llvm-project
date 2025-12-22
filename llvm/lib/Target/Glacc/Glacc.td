include "llvm/Target/Target.td"

// feature set
def FeatureGlaccBasic : SubtargetFeature<"glacc-basic", "CPUFeature", "Basic", "Is basic features supported">;

// register file description
include "GlaccRegisterInfo.td"

include "GlaccSchedule.td"

class Proc<string name, list<SubtargetFeature> features> : ProcessorModel<name, GenericGlaccModel, features>

def : Proc<"basic", [ FeatureGlaccBasic ]>;

// instruction descriptions
include "GlaccInstrInfo.td"
