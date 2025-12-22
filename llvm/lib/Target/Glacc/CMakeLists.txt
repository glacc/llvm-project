add_llvm_component_group(Glacc)

set(LLVM_TARGET_DEFINITIONS Glacc.td)



add_llvm_target(GlaccCodeGen
  GlaccTargetMachine.cpp

  LINK_COMPONENTS
  Analysis
  AsmPrinter
  CodeGen
  Core
  MC
  GlaccDesc
  GlaccInfo
  SelectionDAG
  Support
  Target
  GlobalISel

  ADD_TO_COMPONENT
  Glacc
  )

add_subdirectory(TargetInfo)
add_subdirectory(MCTargetDesc)
