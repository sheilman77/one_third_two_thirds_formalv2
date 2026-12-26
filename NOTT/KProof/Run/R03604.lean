import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,15,31],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002185688224,[],[[341017703190400000,0,1,2],[459364720904800000,0,2,3],[168065164034000000,0,5,6],[315524118707000000,27,7958],[3122411750000000,1,0],[3122411750000000,1,1],[3122411750000000,1,2],[3122411750000000,1,3],[3122411750000000,1,4],[3122411750000000,1,5],[3122411750000000,1,6]]⟩
def wire : List Int := (([7,6,-5754365837146,18,0,0,0,317709806932,-1893144712242,0,1,1,0,317397565757,-1893144712242,1,0,312241175,2,1,1,317397565757,0,1,0,312241175,3,2,1,317085324582,0,2,2,624482350,1,624482350,5,2,1,317085324582,-1893144712242,1,1,3410801514254,7,3,1,316773083407] ++ [0,2,5,936723525,3,936723525,9,2,1,317085324582,-1893144712242,1,1,4594271691398,11,3,1,316773083407,0,2,9,936723525,3,4594583932573,13,3,1,316773083407,-1893144712242,2,9,3411113755429,5,936723525,15,4,1,316460842232,0,3,13,1248964700,11,1248964700,7,1248964700,21,3]) ++ ([1,316773083407,-1893144712242,1,5,936723525,23,4,1,316460842232,0,2,21,1248964700,7,1248964700,29,4,1,316460842232,-1893144712242,2,21,1248964700,13,1248964700,31,5,1,316148601057,0,3,29,1561205875,23,1561205875,15,1561205875,47,5,1,316148601057,0,1,15,1561205875,63,6] ++ [1,315836359882,0,2,47,1873447050,31,1873447050,95,6,1,312241175,0,1,31,3575669799632,127,7,1,0,0,2,95,2185688225,63,2210854519174]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,95,127],18,127,-5754365837146,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,317709806932,-1893144712242,2217411583849,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,95,127]⟩] [⟨1,317397565757,-1893144712242,2217099342674,[(0, 312241175)],[1,3,5,7,9,11,13,15,21,23,29,31,47,63,95,127]⟩]) (HAppend.hAppend [⟨2,317397565757,0,2217099342674,[(0, 312241175)],[2,3,7,11,15,23,31,47,63,95,127]⟩] [⟨3,317085324582,0,2216474860324,[(2, 624482350),(1, 624482350)],[3,7,11,15,23,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,317085324582,-1893144712242,2216474860324,[(1, 3410801514254)],[5,7,13,15,21,23,29,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,316773083407,0,2215538136799,[(5, 936723525),(3, 936723525)],[7,15,23,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,317085324582,-1893144712242,2216474860324,[(1, 4594271691398)],[9,11,13,15,29,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,316773083407,0,2215538136799,[(9, 936723525),(3, 4594583932573)],[11,15,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,316773083407,-1893144712242,2215538136799,[(9, 3411113755429),(5, 936723525)],[13,15,29,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,316460842232,0,2214289172099,[(13, 1248964700),(11, 1248964700),(7, 1248964700)],[15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,316773083407,-1893144712242,2215538136799,[(5, 936723525)],[21,23,29,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,316460842232,0,2214289172099,[(21, 1248964700),(7, 1248964700)],[23,31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,316460842232,-1893144712242,2214289172099,[(21, 1248964700),(13, 1248964700)],[29,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,316148601057,0,2212727966224,[(29, 1561205875),(23, 1561205875),(15, 1561205875)],[31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,316148601057,0,2212727966224,[(15, 1561205875)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,315836359882,0,2210854519174,[(47, 1873447050),(31, 1873447050)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,312241175,0,2185688225,[(31, 3575669799632)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(95, 2185688225),(63, 2210854519174)],[127]⟩])))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,47,63,95]⟩
def initial : Sparse.Cells := [(17, 38, 15177075732057),(16, 15, 17639466002137),(15, 23, -53344829534457),(14, 8, -17392337824264),(13, 15, -35995580992343),(12, 3, -8108986108154),(11, 4, -16184619637776),(10, 1, -4235460070434),(9, 8, -17404827471264),(8, 2, -3877272931820),(7, 3, -3476535543144),(6, 1, -3052926616815),(5, 3, -13847300138384),(4, 1, -4236396793959),(3, 2, -11506858227242),(2, 1, -5754053595971),(1, 1, -7647198308213),(0, 1, -7647510549388)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,60,[]⟩,⟨3,29,[]⟩]
def batchB002 : List Choice := [⟨5,31,[]⟩,⟨7,12,[]⟩,⟨9,1,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,9,[]⟩,⟨23,2,[]⟩,⟨29,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R03604

namespace NOTTKernel.R03604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03604

namespace NOTTKernel.R03604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03604

namespace NOTTKernel.R03604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03604

namespace NOTTKernel.R03604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03604

namespace NOTTKernel.R03604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03604

namespace NOTTKernel.R03604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R03604

namespace NOTTKernel.R03604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,15,31],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03604
