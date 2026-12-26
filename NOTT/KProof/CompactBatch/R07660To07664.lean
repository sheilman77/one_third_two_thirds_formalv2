module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07660
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,5,37],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10070854603008,[],[[10526980651410000,7,4,5],[2500000000000000000000,5,5,6],[3947301934859000,12,3,5],[125000000000000000000,25,6,20,157],[101220861440000000,1,0],[101220861440000000,1,1],[101220861440000000,1,2],[101220861440000000,1,3],[101220861440000000,1,4],[101220861440000000,1,5],[101220861440000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,5,37],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07660

namespace NOTTKernel.R07661
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,5,39],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10068968388706,[],[[10526980651410000,7,4,5],[2500000000000000000000,5,5,6],[3947301934859000,12,3,5],[125000000000000000000,25,6,20,157],[98526269580000000,1,0],[98526269580000000,1,1],[98526269580000000,1,2],[98526269580000000,1,3],[98526269580000000,1,4],[98526269580000000,1,5],[98526269580000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,5,39],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07661

namespace NOTTKernel.R07662
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,5,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10056526789319,[],[[8899826325990000,7,4,5],[1990439609457000000000,5,5,6],[4110017367401000,12,3,5],[150478019527150000000,25,6,20,157],[80752556170000000,1,0],[80752556170000000,1,1],[80752556170000000,1,2],[80752556170000000,1,3],[80752556170000000,1,4],[80752556170000000,1,5],[80752556170000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,5,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07662

namespace NOTTKernel.R07663
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,5,55],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10061748438605,[],[[5882768195400000,7,4,5],[1331812760313000000000,5,5,6],[4411723180460000,12,3,5],[183409361984350000000,25,6,20,157],[88212055150000000,1,0],[88212055150000000,1,1],[88212055150000000,1,2],[88212055150000000,1,3],[88212055150000000,1,4],[88212055150000000,1,5],[88212055150000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,5,55],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07663

namespace NOTTKernel.R07664
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,5,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055695092369,[],[[10676396465780000,7,4,5],[1991395789638000000000,5,5,6],[3932360353422000,12,3,5],[150430210518100000000,25,6,20,157],[79564417670000000,1,0],[79564417670000000,1,1],[79564417670000000,1,2],[79564417670000000,1,3],[79564417670000000,1,4],[79564417670000000,1,5],[79564417670000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,5,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07664
