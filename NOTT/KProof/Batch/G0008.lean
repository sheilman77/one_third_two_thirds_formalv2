module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00146
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,7,11],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10049003105141,[],[[114406025383400000,4,1,2],[44279698730830000,7,2,3],[22221521207320000000,1,5],[2213984936542000000000,5,3,5],[81671841900000000,1,0],[81671841900000000,1,1],[81671841900000000,1,2],[81671841900000000,1,3],[81671841900000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,7,11],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00146

namespace NOTTKernel.R00147
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,7,13],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043959898098,[],[[116745047779200000,4,1,2],[44162747611040000,7,2,3],[22154640302350000000,1,5],[2208137380552000000000,5,3,5],[73266496830000000,1,0],[73266496830000000,1,1],[73266496830000000,1,2],[73266496830000000,1,3],[73266496830000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,7,13],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00147

namespace NOTTKernel.R00148
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,7,15],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042102678533,[],[[135566823119900000,4,1,2],[43221658844000000,7,2,3],[21681000552890000000,1,5],[2161082942200000000000,5,3,5],[70171130890000000,1,0],[70171130890000000,1,1],[70171130890000000,1,2],[70171130890000000,1,3],[70171130890000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,7,15],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00148

namespace NOTTKernel.R00149
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,7,23],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003279625559,[],[[44810883456100000,0,1,2],[542974127509600000,0,2,3],[377091600005200000,0,3,4],[17561694514500000,4,1,2],[1761635494050000000,1,5],[5466042600000000,1,0],[5466042600000000,1,1],[5466042600000000,1,2],[5466042600000000,1,3],[5466042600000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,28,[24]⟩,⟨2,25,[21]⟩,⟨3,12,[8]⟩,⟨5,12,[]⟩,⟨7,6,[1]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,7,23],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00149

namespace NOTTKernel.R00150
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,0,7,31],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038671657296,[],[[129962359889400000,4,1,2],[43501882005530000,7,2,3],[25413984466190000000,1,5],[1815235030150000000000,5,3,5],[64452762160000000,1,0],[64452762160000000,1,1],[64452762160000000,1,2],[64452762160000000,1,3],[64452762160000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,0,7,31],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00150
