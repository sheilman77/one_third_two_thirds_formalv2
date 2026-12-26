import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01214
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,191],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10067404564027,[],[[50000000000000000,7,6,7],[2334019165320000000000,5,7,8],[133299041734000000000,26,8,20,177],[74893960030000000,1,0],[74893960030000000,1,1],[74893960030000000,1,2],[74893960030000000,1,3],[74893960030000000,1,4],[74893960030000000,1,5],[74893960030000000,1,6],[74893960030000000,1,7],[74893960030000000,1,8]]⟩
def wire : List Int := (([9,4,-22356873424198,24,0,0,0,2733385398707,0,0,1,1,1,2725896002704,0,1,0,7489396003,2,1,1,2725896002704,0,1,0,7489396003,3,2,1,2718406606701,0,2,2,14978792006,1,14978792006,5,2,1,2718406606701,0,1,1,14978792006,7,3,1,2710917210698] ++ [0,2,5,22468188009,3,22468188009,9,2,1,2718406606701,0,1,1,14978792006,11,3,1,2710917210698,0,2,9,22468188009,3,22468188009,13,3,1,2710917210698,0,2,9,22468188009,5,22468188009,15,4,1,2703427814695,0,3,13,29957584012,11,29957584012,7,29957584012,23,4]) ++ ([1,2703427814695,0,1,7,29957584012,31,5,1,6272707584012,0,2,23,-17846398846585,15,-17846398846585,39,4,1,2703427814695,0,1,7,29957584012,47,5,1,2695938418692,0,2,39,37446980015,15,37446980015,55,5,1,2695938418692,0,2,39,37446980015,23,37446980015,63,6,1,6265218188009] ++ ([0,3,55,-21415678615902,47,-21415678615902,31,44936376018,95,6,1,22468188009,0,1,31,37501436376018,127,7,1,14978792006,0,2,95,52425772021,63,43751675772021,159,6,1,6597179857369,0,1,31,-1946833640142,191,7,1,6589690461366,0,2,159,52425772021,63,-2271305913499,223,7,1,346940461366] ++ [0,2,159,43751675772021,95,-2271305913499,255,8,1,339451065363,0,3,223,59915168024,191,50001915168024,127,-2595778186856,447,8,1,6250239396003,0,1,191,2715608522904,511,9,1,0,0,2,447,56252154564027,255,3055059588267])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,447,511],24,511,-22356873424198,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2733385398707,0,20241638662895,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,447,511]⟩] [⟨1,2725896002704,0,20234149266892,[(0, 7489396003)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,2725896002704,0,20234149266892,[(0, 7489396003)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend [⟨3,2718406606701,0,20219170474886,[(2, 14978792006),(1, 14978792006)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2718406606701,0,20219170474886,[(1, 14978792006)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2710917210698,0,20196702286877,[(5, 22468188009),(3, 22468188009)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2718406606701,0,20219170474886,[(1, 14978792006)],[9,11,13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2710917210698,0,20196702286877,[(9, 22468188009),(3, 22468188009)],[11,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2710917210698,0,20196702286877,[(9, 22468188009),(5, 22468188009)],[13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2703427814695,0,20166744702865,[(13, 29957584012),(11, 29957584012),(7, 29957584012)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2703427814695,0,20166744702865,[(7, 29957584012)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,6272707584012,0,38013143549450,[(23, -17846398846585),(15, -17846398846585)],[31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2703427814695,0,22832725537545,[(7, 29957584012)],[39,47,55,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2695938418692,0,22795278557530,[(39, 37446980015),(15, 37446980015)],[47,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,2695938418692,0,22795278557530,[(39, 37446980015),(23, 37446980015)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,6265218188009,0,44210957173432,[(55, -21415678615902),(47, -21415678615902),(31, 44936376018)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,22468188009,0,511707173432,[(31, 37501436376018)],[95,127,223,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,14978792006,0,459281401411,[(95, 52425772021),(63, 43751675772021)],[127,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,6597179857369,0,46866650528312,[(31, -1946833640142)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,6589690461366,0,53056974756291,[(159, 52425772021),(63, -2271305913499)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,346940461366,0,3114974756291,[(159, 43751675772021),(95, -2271305913499)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,339451065363,0,3055059588267,[(223, 59915168024),(191, 50001915168024),(127, -2595778186856)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨22,6250239396003,0,56252154564027,[(191, 2715608522904)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 56252154564027),(255, 3055059588267)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(23, 139, 1015575037667403),(22, 39, -1603079931135350),(21, 100, 119314981979000),(20, 22, -35439624298188),(19, 39, -1708988663528606),(18, 11, -462827331459845),(17, 39, 13585793843714),(16, 11, -28896361282085),(15, 28, -1183141449983020),(14, 6, -133467194904918),(13, 11, -244689857325683),(12, 3, -66845938392504),(11, 11, -441412161418283),(10, 3, -66845938392504),(9, 8, -178255835713344),(8, 2, -44623874096360),(7, 3, -66935811144540),(6, 1, -22334405236189),(5, 3, -66935811144540),(4, 1, -22334405236189),(3, 2, -44668810472378),(2, 1, -22349384028195),(1, 1, -22349384028195),(0, 1, -22356873424198)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01214

namespace NOTTKernel.R01214
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01214

namespace NOTTKernel.R01214
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01214

namespace NOTTKernel.R01214
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01214

namespace NOTTKernel.R01214
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01214

namespace NOTTKernel.R01214
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01214

namespace NOTTKernel.R01214
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,191],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01214
