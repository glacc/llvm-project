class GlaccSchedModel : SchedMachineModel {
    let IssueWidth        = 1;
    let MicroOpBufferSize = 0;
    let LoadLatency       = 4;
    let HighLatency       = 8;

    let PostRAScheduler = 1;

    let CompleteModel = 0;
}

def GenericGlaccModel : GlaccSchedModel;
