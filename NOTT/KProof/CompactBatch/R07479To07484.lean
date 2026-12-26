module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07479
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,5,13],1)
def packet : Insertion.Rows.Replay.Packet := ⟨180000000000,1800310901053680,[1,1,1,2,1,3,1,4,1,4,2,10,1,5,3,18],[[43299959701968000000,0,0,1],[86380683142752000000,0,1,2],[163824932574000000000,1,4],[427817070109800000000,1,5],[11103325124224500000000,11,1],[518168422800000000,1,0],[518168422800000000,1,1],[518168422800000000,1,2],[518168422800000000,1,3],[1,33,1,1,11103325124224500000000],[1,34,1,1,433029679844755500000000],[1,33,3,1,11103325124224500000000],[1,34,3,0,5551662562112250000000],[1,33,5,1,11103325124224500000000],[1,34,5,0,11103325124224500000000],[1,33,7,1,22206650248449000000000],[1,34,7,0,7402216749483000000000],[1,33,13,1,11103325124224500000000],[1,34,13,0,11103325124224500000000],[1,33,15,1,33309975372673500000000],[1,34,15,0,8327493843168375000000],[1,33,21,1,11103325124224500000000],[1,34,21,0,11103325124224500000000],[1,33,23,1,33309975372673500000000],[1,34,23,0,8327493843168375000000],[1,33,29,1,22206650248449000000000],[1,34,29,0,11103325124224500000000],[1,33,31,1,88826600993796000000000],[1,34,31,0,8882660099379600000000],[1,33,45,1,11103325124224500000000],[1,34,45,0,11103325124224500000000],[1,33,47,1,44413300496898000000000],[1,34,47,0,8882660099379600000000],[1,33,61,1,33309975372673500000000],[1,34,61,0,11103325124224500000000],[1,33,63,1,166549876863367500000000],[1,34,63,0,9252770936853750000000]]⟩
def row : Evidence := ⟨key, packet, [⟨1,40,[14,15]⟩,⟨2,17,[]⟩,⟨3,9,[1]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,5,13],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07479

namespace NOTTKernel.R07480
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,5,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨420000000000,4200474193311480,[1,1,1,2,1,3,1,4,1,4,2,10,4,14],[[102034676612232000000,0,0,1],[194390722999956000000,0,1,2],[24447408351870000000,0,4,5],[1137825446473800000000,1,5],[21939210198265500000000,11,1],[790322185800000000,1,0],[790322185800000000,1,1],[790322185800000000,1,2],[790322185800000000,1,3],[790322185800000000,1,4],[1,33,1,1,21939210198265500000000],[1,34,1,1,855629197732354500000000],[1,33,3,1,21939210198265500000000],[1,34,3,0,10969605099132750000000],[1,33,5,1,21939210198265500000000],[1,34,5,0,21939210198265500000000],[1,33,7,1,43878420396531000000000],[1,34,7,0,14626140132177000000000],[1,33,13,1,21939210198265500000000],[1,34,13,0,21939210198265500000000],[1,33,15,1,65817630594796500000000],[1,34,15,0,16454407648699125000000],[1,33,21,1,21939210198265500000000],[1,34,21,0,21939210198265500000000],[1,33,23,1,65817630594796500000000],[1,34,23,0,16454407648699125000000],[1,33,29,1,43878420396531000000000],[1,34,29,0,21939210198265500000000],[1,33,31,1,175513681586124000000000],[1,34,31,0,17551368158612400000000],[1,33,47,1,65817630594796500000000],[1,34,47,0,16454407648699125000000],[1,33,63,1,241331312180920500000000],[1,34,63,0,17237950870065750000000]]⟩
def row : Evidence := ⟨key, packet, [⟨1,38,[14,15,16]⟩,⟨2,16,[]⟩,⟨3,9,[]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,5,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07480

namespace NOTTKernel.R07481
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,5,21],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052765612398,[],[[317074825845000000,3,1,2,1],[34146258707750000,7,3,4],[31795425271830000000,1,5],[243877612325000000000,5,4,5],[87942687330000000,1,0],[87942687330000000,1,1],[87942687330000000,1,2],[87942687330000000,1,3],[87942687330000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨2,20,[]⟩,⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,5,21],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07481

namespace NOTTKernel.R07482
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,5,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041459610042,[],[[300669728142000000,3,1,2,1],[34966513592900000,7,3,4],[30136072164270000000,1,5],[489954077870000000000,5,4,5],[69099350070000000,1,0],[69099350070000000,1,1],[69099350070000000,1,2],[69099350070000000,1,3],[69099350070000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨2,11,[]⟩,⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,5,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07482

namespace NOTTKernel.R07483
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,5,29],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035989056721,[],[[314657736075400000,3,1,2,1],[34267113196230000,7,3,4],[31525755368740000000,1,5],[280133958870000000000,5,4,5],[59981761200000000,1,0],[59981761200000000,1,1],[59981761200000000,1,2],[59981761200000000,1,3],[59981761200000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨2,20,[]⟩,⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,5,29],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07483

namespace NOTTKernel.R07484
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,5,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033137650631,[],[[284017507121700000,3,1,2,1],[35799124643910000,7,3,4],[28456980129900000000,1,5],[739737393173000000000,5,4,5],[55229417720000000,1,0],[55229417720000000,1,1],[55229417720000000,1,2],[55229417720000000,1,3],[55229417720000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,4,[]⟩,⟨2,11,[]⟩,⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,5,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07484
