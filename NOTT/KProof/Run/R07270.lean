import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07270
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039184039233,[],[[40160560288580000,7,7,8],[357518927024200000,26,6,5000,37427],[209817466801050000000,26,8,20,177],[43537821370000000,1,0],[43537821370000000,1,1],[43537821370000000,1,2],[43537821370000000,1,3],[43537821370000000,1,4],[43537821370000000,1,5],[43537821370000000,1,6],[43537821370000000,1,7],[43537821370000000,1,8]]⟩
def wire : List Int := (([9,1,-48593269468257,25,0,0,0,6023128010374,0,0,1,1,1,6018774228237,0,1,0,4353782137,2,1,1,6018774228237,0,1,0,4353782137,3,2,1,6014420446100,0,2,2,8707564274,1,8707564274,5,2,1,6014420446100,0,1,1,8707564274,7,3,1,6010066663963] ++ [0,2,5,13061346411,3,13061346411,11,3,1,6010066663963,0,1,3,13061346411,15,4,1,7003903607799,0,2,11,-3975347775344,7,-3975347775344,21,3,1,6010066663963,0,1,5,13061346411,23,4,1,6005712881826,0,2,21,17415128548,7,17415128548,31,5,1,6999549825662,0,2]) ++ ([23,-4969184719180,15,21768910685,47,5,1,6999549825662,0,1,15,21768910685,63,6,1,6995196043525,0,2,47,26122692822,31,26122692822,95,6,1,5207601408404,0,1,31,10751690503548,127,7,1,5203247626267,0,2,95,30476474959,63,12543638920806,191,7,1,1976595506558,0,1,63,35130203758769] ++ ([255,8,1,184647089300,0,2,191,14335587338064,127,40148804295736,271,5,1,6819256518499,0,1,15,923235446500,287,6,1,6814902736362,0,2,271,26122692822,31,1107882535800,303,6,1,6814902736362,0,2,271,26122692822,47,1107882535800,319,7,1,6810548954225,0,3,303,30476474959,287,30476474959] ++ [63,1292529625100,351,7,1,5022954319104,0,2,287,12543638920806,95,1292529625100,383,8,1,5018600536967,0,3,351,34830257096,319,14335587338064,127,1477176714400,447,8,1,1791948417258,0,2,319,40148804295736,191,1477176714400,511,9,1,0,0,3,447,16127535755322,383,45167404832703,255,1661823803700])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511],25,511,-48593269468257,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,6023128010374,0,46228090695545,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] [⟨1,6018774228237,0,46223736913408,[(0, 4353782137)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,6018774228237,0,46223736913408,[(0, 4353782137)],[2,3,7,11,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,6014420446100,0,46215029349134,[(2, 8707564274),(1, 8707564274)],[3,7,11,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6014420446100,0,46215029349134,[(1, 8707564274)],[5,7,15,21,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6010066663963,0,46201968002723,[(5, 13061346411),(3, 13061346411)],[7,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,6010066663963,0,47200158728696,[(3, 13061346411)],[11,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,7003903607799,0,51175506504040,[(11, -3975347775344),(7, -3975347775344)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6010066663963,0,46201968002723,[(5, 13061346411)],[21,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6005712881826,0,46184552874175,[(21, 17415128548),(7, 17415128548)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,6999549825662,0,51153737593355,[(23, -4969184719180),(15, 21768910685)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6999549825662,0,51153737593355,[(15, 21768910685)],[47,63,127,191,255,303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,6995196043525,0,51127614900533,[(47, 26122692822),(31, 26122692822)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,5207601408404,0,41841104574395,[(31, 10751690503548)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,5203247626267,0,41810628099436,[(95, 30476474959),(63, 12543638920806)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,1976595506558,0,15997411141764,[(63, 35130203758769)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,184647089300,0,1661823803700,[(191, 14335587338064),(127, 40148804295736)],[255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,6819256518499,0,56332939218839,[(15, 923235446500)],[271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,6814902736362,0,56306816526017,[(271, 26122692822),(31, 1107882535800)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,6814902736362,0,56306816526017,[(271, 26122692822),(47, 1107882535800)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,6810548954225,0,56276340051058,[(303, 30476474959),(287, 30476474959),(63, 1292529625100)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,5022954319104,0,45202235089799,[(287, 12543638920806),(95, 1292529625100)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,5018600536967,0,45167404832703,[(351, 34830257096),(319, 14335587338064),(127, 1477176714400)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,1791948417258,0,16127535755322,[(319, 40148804295736),(191, 1477176714400)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 16127535755322),(383, 45167404832703),(255, 1661823803700)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(24, 173, 727151811071709),(23, 52, -660553598797228),(22, 84, -3240556255951058),(21, 23, -917344400515445),(20, 38, -1959794284493862),(19, 10, -515029897578755),(18, 14, -724674032899823),(17, 5, -258096295521395),(16, 37, -65919680140701),(15, 14, -247094351542934),(14, 23, -942946050132591),(13, 9, -379914079132806),(12, 14, -738917204165700),(11, 5, -262603628200470),(10, 9, -476679293664738),(9, 4, -194198926587548),(8, 1, -48567146775435),(7, 5, -262712472753895),(6, 2, -97134293550870),(5, 3, -145701440326305),(4, 1, -48580208121846),(3, 2, -97160416243692),(2, 1, -48588915686120),(1, 1, -48588915686120),(0, 1, -48593269468257)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07270

namespace NOTTKernel.R07270
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07270

namespace NOTTKernel.R07270
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07270

namespace NOTTKernel.R07270
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07270

namespace NOTTKernel.R07270
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07270

namespace NOTTKernel.R07270
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07270

namespace NOTTKernel.R07270
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07270
