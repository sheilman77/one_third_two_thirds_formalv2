module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07567
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,5,19],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046267432120,[],[[50000000000000000,7,3,4],[2245043818767000000000,5,4,6],[137747809061650000000,25,6,20,157],[66096331600000000,1,0],[66096331600000000,1,1],[66096331600000000,1,2],[66096331600000000,1,3],[66096331600000000,1,4],[66096331600000000,1,5],[66096331600000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,7,[1]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,5,19],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07567

namespace NOTTKernel.R07568
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,5,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042827882937,[],[[50000000000000000,7,3,4],[2190880911973000000000,5,4,6],[140455954401350000000,25,6,20,157],[61182689910000000,1,0],[61182689910000000,1,1],[61182689910000000,1,2],[61182689910000000,1,3],[61182689910000000,1,4],[61182689910000000,1,5],[61182689910000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,5,[]⟩,⟨7,0,[]⟩,⟨15,5,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,5,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07568

namespace NOTTKernel.R07569
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,5,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027984764395,[],[[50000000000000000,7,3,4],[1750704534344000000000,5,4,6],[162464773282800000000,25,6,20,157],[39978234850000000,1,0],[39978234850000000,1,1],[39978234850000000,1,2],[39978234850000000,1,3],[39978234850000000,1,4],[39978234850000000,1,5],[39978234850000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,7,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,5,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07569

namespace NOTTKernel.R07570
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,5,37],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10061539909283,[],[[57429938822200000,4,4,5],[2489447248741000000000,5,5,6],[4446806114295000,12,3,5],[124472362437050000000,25,6,20,157],[87914156120000000,1,0],[87914156120000000,1,1],[87914156120000000,1,2],[87914156120000000,1,3],[87914156120000000,1,4],[87914156120000000,1,5],[87914156120000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,5,37],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07570

namespace NOTTKernel.R07571
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,5,39],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10059873898245,[],[[57820893111900000,4,4,5],[2489375410891000000000,5,5,6],[4443040247099000,12,3,5],[124468770544550000000,25,6,20,157],[85534140350000000,1,0],[85534140350000000,1,1],[85534140350000000,1,2],[85534140350000000,1,3],[85534140350000000,1,4],[85534140350000000,1,5],[85534140350000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,5,39],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07571

namespace NOTTKernel.R07572
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,5,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10049042308475,[],[[76245680660200000,4,4,5],[1883225001505000000000,5,5,6],[4265563481040000,12,3,5],[154437735542600000000,25,6,20,157],[70060440680000000,1,0],[70060440680000000,1,1],[70060440680000000,1,2],[70060440680000000,1,3],[70060440680000000,1,4],[70060440680000000,1,5],[70060440680000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,5,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07572
