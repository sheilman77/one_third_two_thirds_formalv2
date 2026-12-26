module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00332
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,15,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1228208566605087254247870,[],[[28828905326395747831155500000,0,5,6],[4632113579529605252557640000,7,5,6],[381334378829200000,24,6,1214711769170000,8602688867880647],[19281139193155322035410000000,1,0],[19281139193155322035410000000,1,1],[19281139193155322035410000000,1,2],[19281139193155322035410000000,1,3],[19281139193155322035410000000,1,4],[19281139193155322035410000000,1,5],[19281139193155322035410000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,15,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00332

namespace NOTTKernel.R00333
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,15,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047961312546,[],[[227799018161800000,3,4,5,4],[40339737985220000,7,5,6],[368803601986000000,6,6],[68516160780000000,1,0],[68516160780000000,1,1],[68516160780000000,1,2],[68516160780000000,1,3],[68516160780000000,1,4],[68516160780000000,1,5],[68516160780000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,15,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00333

namespace NOTTKernel.R00334
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,15,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1223743811497170229657850,[],[[5768884545069510563519260000,7,5,6],[120401969534500000,24,4,242942353834000,1389018637534253],[501001630365300000,24,6,1214711769170000,8602688867880647],[12902917610243185225500000000,1,0],[12902917610243185225500000000,1,1],[12902917610243185225500000000,1,2],[12902917610243185225500000000,1,3],[12902917610243185225500000000,1,4],[12902917610243185225500000000,1,5],[12902917610243185225500000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,15,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00334

namespace NOTTKernel.R00335
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,15,2],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1221478171269637522086983,[],[[5807167449648813026325580000,7,5,6],[108423286262000000,24,4,242942353834000,1389018637534253],[500245763030200000,24,6,1214711769170000,8602688867880647],[9666288713767888695690000000,1,0],[9666288713767888695690000000,1,1],[9666288713767888695690000000,1,2],[9666288713767888695690000000,1,3],[9666288713767888695690000000,1,4],[9666288713767888695690000000,1,5],[9666288713767888695690000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,53,[1,2,3,4,5,6,7,9,11,12,15,16,18,20,21,22,24,26,27,28,29,31,32,34,35,36,37,39,40,42,43,44,45,47,49,50,51]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,15,2],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00335

namespace NOTTKernel.R00336
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,15,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1220317829411335075008703,[],[[17354038074481650564555900000,4,4,5],[5205856942126524827656790000,7,5,6],[428567259678700000,24,6,1214711769170000,8602688867880647],[8008657487448005473980000000,1,0],[8008657487448005473980000000,1,1],[8008657487448005473980000000,1,2],[8008657487448005473980000000,1,3],[8008657487448005473980000000,1,4],[8008657487448005473980000000,1,5],[8008657487448005473980000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,31,[2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30]⟩,⟨63,46,[1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,15,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00336

namespace NOTTKernel.R00337
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,15,5],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218888766106708038075941,[],[[23876872772451641868164800000,4,4,5],[4802170722333186523486410000,7,5,6],[408101725688300000,24,6,1214711769170000,8602688867880647],[5967138481011482965630000000,1,0],[5967138481011482965630000000,1,1],[5967138481011482965630000000,1,2],[5967138481011482965630000000,1,3],[5967138481011482965630000000,1,4],[5967138481011482965630000000,1,5],[5967138481011482965630000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,4,[1,2,3]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,15,5],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00337
