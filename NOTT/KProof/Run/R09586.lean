import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,127,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004782440393,[],[[248208649962700000,0,5,6],[137599783277800000,2,5,6],[20139221692600000,7,7,8],[27519956655560000000,32,8,100,953,9530,5],[5313822660000000,1,0],[5313822660000000,1,1],[5313822660000000,1,2],[5313822660000000,1,3],[5313822660000000,1,4],[5313822660000000,1,5],[5313822660000000,1,6],[5313822660000000,1,7],[5313822660000000,1,8]]⟩
def wire : List Int := (([9,7,-24585155198785,19,0,0,0,2756778105949,0,0,1,1,0,2756246723683,0,1,0,531382266,2,1,0,2756246723683,0,1,0,531382266,3,2,1,2755715341417,0,2,2,1062764532,1,1062764532,5,2,1,2755715341417,0,1,1,1062764532,7,3,1,2755183959151] ++ [0,2,5,1594146798,3,1594146798,11,3,1,2755183959151,0,1,3,1594146798,15,4,1,2754652576885,0,2,11,2125529064,7,2125529064,21,3,1,2755183959151,0,1,5,1594146798,23,4,1,2754652576885,0,2,21,2125529064,7,2125529064,31,5,1,2754121194619,0,2]) ++ ([23,2656911330,15,2656911330,47,5,1,2125529063,0,1,15,13762635239110,63,6,1,1594146797,0,2,47,3188293596,31,16515162286932,95,6,1,6006145833079,0,1,31,-17030061331133,127,7,1,3253618785257,0,2,95,19267689334754,63,-22764172469220,255,8,1,738604878562,0,1,127,20120111253560] ++ [351,7,1,5267540954517,0,1,95,5170234149934,383,8,1,2515013906695,0,2,351,22020216382576,127,5908839028496,511,9,1,0,0,2,383,22635125160255,255,6647443907058]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,255,351,383,511],19,511,-24585155198785,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2756778105949,0,17774520046764,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,255,351,383,511]⟩] [⟨1,2756246723683,0,17773988664498,[(0, 531382266)],[1,3,5,7,11,15,21,23,31,47,63,95,127,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,2756246723683,0,17773988664498,[(0, 531382266)],[2,3,7,11,15,23,31,47,63,95,127,255,351,383,511]⟩] [⟨3,2755715341417,0,17772925899966,[(2, 1062764532),(1, 1062764532)],[3,7,11,15,23,31,47,63,95,127,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2755715341417,0,17772925899966,[(1, 1062764532)],[5,7,15,21,23,31,47,63,95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2755183959151,0,17771331753168,[(5, 1594146798),(3, 1594146798)],[7,15,23,31,47,63,95,127,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2755183959151,0,17771331753168,[(3, 1594146798)],[11,15,31,47,63,95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2754652576885,0,17769206224104,[(11, 2125529064),(7, 2125529064)],[15,31,47,63,95,127,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2755183959151,0,20523327418724,[(5, 1594146798)],[21,23,31,63,95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2754652576885,0,20521201889660,[(21, 2125529064),(7, 2125529064)],[23,31,63,95,127,255,351,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2754121194619,0,20518544978330,[(23, 2656911330),(15, 2656911330)],[31,63,95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,2125529063,0,4006570984994,[(15, 13762635239110)],[47,63,127,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1594146797,0,4003382691398,[(47, 3188293596),(31, 16515162286932)],[63,127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,6006145833079,0,46035244495372,[(31, -17030061331133)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3253618785257,0,26767555160618,[(95, 19267689334754),(63, -22764172469220)],[127,255,383,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨15,738604878562,0,6647443907058,[(127, 20120111253560)],[255,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,5267540954517,0,44655341542831,[(95, 5170234149934)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,2515013906695,0,22635125160255,[(351, 22020216382576),(127, 5908839028496)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(383, 22635125160255),(255, 6647443907058)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,255,351,383]⟩
def initial : Sparse.Cells := [(18, 55, 53364491032004),(17, 32, -640230571252862),(16, 9, -327933104813946),(15, 23, -183620152705628),(14, 23, -646382711537508),(13, 9, -374465212163352),(12, 14, -126628288817862),(11, 5, -54086030685075),(10, 9, -221194660183155),(9, 4, -98319365504500),(8, 1, -24581966905189),(7, 5, -122899206880625),(6, 2, -49163933810378),(5, 3, -73745900715567),(4, 1, -24583561051987),(3, 2, -49167122103974),(2, 1, -24584623816519),(1, 1, -24584623816519),(0, 1, -24585155198785)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,41,[]⟩,⟨5,34,[]⟩]
def batchB002 : List Choice := [⟨7,22,[]⟩,⟨11,20,[]⟩,⟨15,12,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,9,[8]⟩,⟨63,3,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,1,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R09586

namespace NOTTKernel.R09586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09586

namespace NOTTKernel.R09586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09586

namespace NOTTKernel.R09586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09586

namespace NOTTKernel.R09586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09586

namespace NOTTKernel.R09586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09586

namespace NOTTKernel.R09586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R09586

namespace NOTTKernel.R09586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,127,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09586
