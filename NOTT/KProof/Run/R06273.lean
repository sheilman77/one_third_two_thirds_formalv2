import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,127,31],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012247085394,[],[[45201605593480000,7,7,8],[5479839440652000000,27,9418],[13607872660000000,1,0],[13607872660000000,1,1],[13607872660000000,1,2],[13607872660000000,1,3],[13607872660000000,1,4],[13607872660000000,1,5],[13607872660000000,1,6],[13607872660000000,1,7],[13607872660000000,1,8]]⟩
def wire : List Int := (([9,6,-49239578390320,24,0,0,0,5492086526045,-32879036643912,0,1,1,0,5490725738779,-32879036643912,1,0,1360787266,2,1,1,5490725738779,0,1,0,1360787266,3,2,1,5489364951513,0,2,2,2721574532,1,2721574532,5,2,1,5489364951513,-32879036643912,1,1,2721574532,7,3,1,5488004164247] ++ [0,2,5,4082361798,3,4082361798,9,2,1,5489364951513,-32879036643912,1,1,2721574532,11,3,1,5488004164247,0,2,9,4082361798,3,4082361798,13,3,1,5488004164247,-32879036643912,2,9,4082361798,5,4082361798,15,4,1,5486643376981,0,3,13,5443149064,11,5443149064,7,5443149064,23,4]) ++ ([1,5486643376981,0,1,7,5443149064,31,5,1,6608768496741,0,2,23,-5610625598800,15,-5610625598800,39,4,1,5486643376981,0,1,7,5443149064,47,5,1,5485282589715,0,2,39,6803936330,15,6803936330,55,5,1,5485282589715,0,2,39,6803936330,23,6803936330,63,6,1,6607407709475] ++ ([0,3,55,-6732750718560,47,-6732750718560,31,8164723596,95,6,1,6607407709475,0,1,31,8164723596,127,7,1,6606046922209,0,2,95,9525510862,63,9525510862,255,8,1,961039668570,0,1,127,45160058029112,287,6,1,5647728828171,0,1,31,5766238011420,319,7,1,5646368040905,0,2] ++ [287,9525510862,63,6727277679990,351,7,1,5646368040905,0,2,287,9525510862,95,6727277679990,383,8,1,5645007253639,0,3,351,10886298128,319,10886298128,127,7688317348560,511,9,1,0,0,2,383,50805065282751,255,8649357017130])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,287,319,351,383,511],24,511,-49239578390320,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5492086526045,-32879036643912,47106601647534,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,287,319,351,383,511]⟩] [⟨1,5490725738779,-32879036643912,47105240860268,[(0, 1360787266)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend [⟨2,5490725738779,0,47105240860268,[(0, 1360787266)],[2,3,7,11,15,23,31,39,47,55,63,95,127,255,287,319,351,383,511]⟩] (HAppend.hAppend [⟨3,5489364951513,0,47102519285736,[(2, 2721574532),(1, 2721574532)],[3,7,11,15,23,31,39,47,55,63,95,127,255,287,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5489364951513,-32879036643912,47102519285736,[(1, 2721574532)],[5,7,13,15,23,31,39,47,55,63,95,127,255,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5488004164247,0,47098436923938,[(5, 4082361798),(3, 4082361798)],[7,15,23,31,39,47,55,63,95,127,255,287,319,351,383,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,5489364951513,-32879036643912,47102519285736,[(1, 2721574532)],[9,11,13,15,31,47,63,95,127,255,287,319,351,383,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5488004164247,0,47098436923938,[(9, 4082361798),(3, 4082361798)],[11,15,31,47,63,95,127,255,287,319,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,5488004164247,-32879036643912,47098436923938,[(9, 4082361798),(5, 4082361798)],[13,15,31,47,63,95,127,255,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5486643376981,0,47092993774874,[(13, 5443149064),(11, 5443149064),(7, 5443149064)],[15,31,47,63,95,127,255,287,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5486643376981,0,47092993774874,[(7, 5443149064)],[23,31,55,63,95,127,255,287,319,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,6608768496741,0,53827105280700,[(23, -5610625598800),(15, -5610625598800)],[31,63,95,127,255,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,5486643376981,0,47092993774874,[(7, 5443149064)],[39,47,55,63,127,255,319,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5485282589715,0,47086189838544,[(39, 6803936330),(15, 6803936330)],[47,63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,5485282589715,0,47086189838544,[(39, 6803936330),(23, 6803936330)],[55,63,127,255,319,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,6607407709475,0,53818940557104,[(55, -6732750718560),(47, -6732750718560),(31, 8164723596)],[63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,6607407709475,0,53818940557104,[(31, 8164723596)],[95,127,255,351,383,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,6606046922209,0,53809415046242,[(95, 9525510862),(63, 9525510862)],[127,255,383,511]⟩] (List.replicate 127 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,961039668570,0,8649357017130,[(127, 45160058029112)],[255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,5647728828171,0,50825477091741,[(31, 5766238011420)],[287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,5646368040905,0,50815951580879,[(287, 9525510862),(63, 6727277679990)],[319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,5646368040905,0,50815951580879,[(287, 9525510862),(95, 6727277679990)],[351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,5645007253639,0,50805065282751,[(351, 10886298128),(319, 10886298128),(127, 7688317348560)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨23,0,0,0,[(383, 50805065282751),(255, 8649357017130)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,287,319,351,383]⟩
def initial : Sparse.Cells := [(23, 139, 191126403929702),(22, 100, -4830910721331316),(21, 22, -1068781849377572),(20, 39, -1905600722915872),(19, 11, -539773939155440),(18, 39, -395794326682152),(17, 39, -2157036589817520),(16, 11, -603112745321504),(15, 28, -1554295339419634),(14, 6, -295314999487980),(13, 11, -541410832394630),(12, 3, -147677911552980),(11, 11, -603202557281060),(10, 3, -147677911552980),(9, 8, -393807764141280),(8, 2, -164220900621272),(7, 3, -147694241000172),(6, 1, -82114532672434),(5, 3, -147694241000172),(4, 1, -82114532672434),(3, 2, -98470992057044),(2, 1, -49238217603054),(1, 1, -82117254246966),(0, 1, -82118615034232)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,12,[]⟩,⟨7,0,[]⟩,⟨9,10,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06273

namespace NOTTKernel.R06273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06273

namespace NOTTKernel.R06273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06273

namespace NOTTKernel.R06273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06273

namespace NOTTKernel.R06273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06273

namespace NOTTKernel.R06273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06273

namespace NOTTKernel.R06273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,127,31],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06273
