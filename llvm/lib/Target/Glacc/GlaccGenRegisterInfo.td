class GlaccRegBasic<bits<16> hwEnc, int dwreg, string n, list<Register> subRegs = [], list<SubRegIndex> subRegIndices = [], list<string> altNames = []> : Register<n, altNames>, DwarfRegNum<[ dwreg ]> {
    let Namespace = "Glacc";

    let HWEncoding = hwEnc;

    let SubRegs = subRegs;
    let SubRegIndices = subRegIndices
}

let Namespace = "Glacc" in {
    def SubRegIndexByte : SubRegIndex<8,  0>;
    def SubRegIndexWord : SubRegIndex<16, 0>;
}

multiclass GlaccReg<int index, string name, string altName> {
    def name#"B" : GlaccRegBasic<index, index, name, [], [], [ altName#"B" ]>;
    def name#"W" : GlaccRegBasic<index, index, name, [ !cast<Register>(name#"B") ], [ SubRegIndexByte ], [ altName#"W" ]>;
    def name     : GlaccRegBasic<index, index, name, [ !cast<Register>(name#"W") ], [ SubRegIndexWord ], [ altName ]>;
}

let Namespace = "Glacc" in {
    defm R0  : GlaccReg<0,  "R0" >;
    defm R1  : GlaccReg<1,  "R1" >;
    defm R2  : GlaccReg<2,  "R2" >;
    defm R3  : GlaccReg<3,  "R3" >;
    defm R4  : GlaccReg<4,  "R4" >;
    defm R5  : GlaccReg<5,  "R5" >;
    defm R6  : GlaccReg<6,  "R6" >;
    defm R7  : GlaccReg<7,  "R7" >;
    defm R8  : GlaccReg<8,  "R8" >;
    defm R9  : GlaccReg<9,  "R9" >;
    defm R10 : GlaccReg<10, "R10">;
    defm R11 : GlaccReg<11, "LR", "R11">;
    defm R12 : GlaccReg<12, "SP", "R12">;
    defm R13 : GlaccReg<13, "FL", "R13">;
    defm R14 : GlaccReg<14, "PC", "R14">;
}

def GlaccRegs<list<ValueType> regTypes, int alignment, dag regList> : RegisterClass<"Glacc", regTypes, alignment, regList>;
def RegByte : GlaccRegs<[ i8  ], 8 , (sequence "R%uB", 0, 10)>;
def RegWord : GlaccRegs<[ i16 ], 16, (sequence "R%uW", 0, 10)>;
def RegLong : GlaccRegs<[ i32 ], 32, (sequence "R%u",  0, 10)>;
