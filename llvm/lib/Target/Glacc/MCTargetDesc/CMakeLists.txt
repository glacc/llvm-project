add_llvm_component_library(LLVMGlaccDesc
    GlaccMCTargetDesc.cpp

    LINK_COMPONENTS
    MC
    Support
    GlaccInfo

    ADD_TO_COMPONENT
    Glacc
)