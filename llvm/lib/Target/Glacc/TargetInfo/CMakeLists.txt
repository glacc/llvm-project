add_llvm_component_library(LLVMGlaccInfo
  GlaccTargetInfo.cpp

  LINK_COMPONENTS
  MC
  Support

  ADD_TO_COMPONENT
  Glacc
)
