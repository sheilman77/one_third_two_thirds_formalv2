import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,63,191],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10056052877878,[],[[50000000000000000,7,6,7],[250000000000000000000,26,8,20,177],[62280975420000000,1,0],[62280975420000000,1,1],[62280975420000000,1,2],[62280975420000000,1,3],[62280975420000000,1,4],[62280975420000000,1,5],[62280975420000000,1,6],[62280975420000000,1,7],[62280975420000000,1,8]]⟩
def wire : List Int := ([9,1,-42940746313361,14,0,0,0,5056052877878,0,0,1,1,1,5049824780336,0,1,0,6228097542,2,1,1,5049824780336,0,1,0,6228097542,3,2,1,5043596682794,0,2,2,12456195084,1,12456195084,5,2,1,5043596682794,0,1,1,12456195084,7,3,1,5037368585252] ++ ([0,2,5,18684292626,3,18684292626,15,4,1,5031140487710,0,1,7,24912390168,31,5,1,5024912390168,0,1,15,31140487710,63,6,1,6261434292626,0,1,31,-7419131414748,127,7,1,12456195084,0,1,63,43742846682794,191,7,1,11255206195084,0,1,63,-34956403317206,255,8] ++ [1,5006228097542,0,2,191,49991824780336,127,-39950175219664,447,8,1,6248978097542,0,1,191,40049824780336,511,9,1,0,0,2,447,56240802877878,255,45056052877878]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,191,255,447,511],14,511,-42940746313361,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5056052877878,0,41523014389390,[],[0,1,2,3,5,7,15,31,63,127,191,255,447,511]⟩] (HAppend.hAppend [⟨1,5049824780336,0,41516786291848,[(0, 6228097542)],[1,3,5,7,15,31,63,127,191,255,447,511]⟩] [⟨2,5049824780336,0,41516786291848,[(0, 6228097542)],[2,3,7,15,31,63,127,191,255,447,511]⟩])) (HAppend.hAppend [⟨3,5043596682794,0,41504330096764,[(2, 12456195084),(1, 12456195084)],[3,7,15,31,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5043596682794,0,41504330096764,[(1, 12456195084)],[5,7,15,31,63,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5037368585252,0,41485645804138,[(5, 18684292626),(3, 18684292626)],[7,15,31,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,5031140487710,0,41460733413970,[(7, 24912390168)],[15,31,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5024912390168,0,41429592926260,[(15, 31140487710)],[31,63,127,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,6261434292626,0,48848724341008,[(31, -7419131414748)],[63,127,191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨9,12456195084,0,5105877658214,[(63, 43742846682794)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨10,11255206195084,0,95047877658214,[(63, -34956403317206)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨11,5006228097542,0,45056052877878,[(191, 49991824780336),(127, -39950175219664)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨12,6248978097542,0,56240802877878,[(191, 40049824780336)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,0,0,0,[(447, 56240802877878),(255, 45056052877878)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,63,127,191,255,447]⟩
def initial : Sparse.Cells := [(13, 9, 58425162684261),(12, 3, -135519104405547),(11, 6, -245114458811094),(10, 3, -255668578746555),(9, 3, -19570828746555),(8, 3, -150799368794937),(7, 3, -128541974550693),(6, 3, -128635396013823),(5, 3, -128710133184327),(4, 1, -42922062020735),(3, 2, -85844124041470),(2, 1, -42934518215819),(1, 1, -42934518215819),(0, 1, -42940746313361)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08021

namespace NOTTKernel.R08021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08021

namespace NOTTKernel.R08021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08021

namespace NOTTKernel.R08021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08021

namespace NOTTKernel.R08021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08021

namespace NOTTKernel.R08021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08021

namespace NOTTKernel.R08021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,63,191],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08021
