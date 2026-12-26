import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,63,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003735373239,[],[[500050516537200000,0,4,5],[379776165075800000,0,6,7],[5762458738490000,7,7,8],[6254873100210000000,32,8,100,997,9970,5],[4150414710000000,1,0],[4150414710000000,1,1],[4150414710000000,1,2],[4150414710000000,1,3],[4150414710000000,1,4],[4150414710000000,1,5],[4150414710000000,1,6],[4150414710000000,1,7],[4150414710000000,1,8]]⟩
def wire : List Int := (([9,7,-9003870788383,23,0,0,0,629222683259,0,0,1,1,0,628807641788,0,1,0,415041471,2,1,0,628807641788,0,1,0,415041471,3,2,1,628392600317,0,2,2,830082942,1,830082942,5,2,1,628392600317,0,1,1,830082942,7,3,1,627977558846] ++ [0,2,5,1245124413,3,1245124413,11,3,1,627977558846,0,1,3,1245124413,15,4,1,627562517375,0,2,11,1660165884,7,1660165884,21,3,1,627977558846,0,1,5,1245124413,23,4,1,627562517375,0,2,21,1660165884,7,1660165884,31,5,1,627147475904,0,2]) ++ ([23,2075207355,15,2075207355,47,5,1,770373387850,0,1,15,4286450812997,63,6,1,769958346379,0,2,47,2490248826,31,-856865222850,111,6,1,769958346379,0,1,47,2490248826,127,7,1,769543304908,0,2,111,2905290297,63,2905290297,191,7,1,50071519114,0,1,63,8836969441613] ++ ([255,8,1,49656477643,0,2,191,3320331768,127,5759094618120,303,6,1,720716910207,0,1,47,297938865858,319,7,1,720301868736,0,2,303,2905290297,63,347595343501,367,7,1,720301868736,0,2,303,2905290297,111,347595343501,383,8,1,719886827265,0,3,367,3320331768,319,3320331768] ++ [127,397251821144,447,8,1,415041471,0,2,319,9556856268878,191,397251821144,511,9,1,0,0,3,447,3735373239,383,6478981445385,255,446908298787])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,191,255,303,319,367,383,447,511],23,511,-9003870788383,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,629222683259,0,5358268606419,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,191,255,303,319,367,383,447,511]⟩] [⟨1,628807641788,0,5357853564948,[(0, 415041471)],[1,3,5,7,11,15,21,23,31,47,63,111,127,191,255,303,319,367,383,447,511]⟩]) (HAppend.hAppend [⟨2,628807641788,0,5357853564948,[(0, 415041471)],[2,3,7,11,15,23,31,47,63,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend [⟨3,628392600317,0,5357023482006,[(2, 830082942),(1, 830082942)],[3,7,11,15,23,31,47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,628392600317,0,5357023482006,[(1, 830082942)],[5,7,15,21,23,31,47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,627977558846,0,5355778357593,[(5, 1245124413),(3, 1245124413)],[7,15,23,31,47,63,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,627977558846,0,5355778357593,[(3, 1245124413)],[11,15,31,47,63,111,127,191,255,303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,627562517375,0,5354118191709,[(11, 1660165884),(7, 1660165884)],[15,31,47,63,111,127,191,255,303,319,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,627977558846,0,5355778357593,[(5, 1245124413)],[21,23,31,63,127,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,627562517375,0,5354118191709,[(21, 1660165884),(7, 1660165884)],[23,31,63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,627147475904,0,5352042984354,[(23, 2075207355),(15, 2075207355)],[31,63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,770373387850,0,6211398456030,[(15, 4286450812997)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,769958346379,0,6208908207204,[(47, 2490248826),(31, -856865222850)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨13,769958346379,0,6208908207204,[(47, 2490248826)],[111,127,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,769543304908,0,6206002916907,[(111, 2905290297),(63, 2905290297)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,50071519114,0,400987194383,[(63, 8836969441613)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,49656477643,0,446908298787,[(191, 3320331768),(127, 5759094618120)],[255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,720716910207,0,6485207067450,[(47, 297938865858)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,720301868736,0,6482301777153,[(303, 2905290297),(63, 347595343501)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨19,720301868736,0,6482301777153,[(303, 2905290297),(111, 347595343501)],[367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,719886827265,0,6478981445385,[(367, 3320331768),(319, 3320331768),(127, 397251821144)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,415041471,0,3735373239,[(319, 9556856268878),(191, 397251821144)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 3735373239),(383, 6478981445385),(255, 446908298787)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,111,127,191,255,303,319,367,383,447]⟩
def initial : Sparse.Cells := [(22, 114, 78818682387922),(21, 33, 69174594450165),(20, 48, -301417441022064),(19, 10, -43878046864350),(18, 19, -129440282275353),(17, 5, -22076653474090),(16, 33, -14800821595517),(15, 14, 11473082120820),(14, 19, -135743186105369),(13, 5, -23553896559250),(12, 14, -112244490061762),(11, 5, -23566347803380),(10, 9, -80978806496862),(9, 4, -35998881494692),(8, 1, -9001380539557),(7, 5, -44998601868365),(6, 2, -18002761079114),(5, 3, -27004141618671),(4, 1, -9002625663970),(3, 2, -18005251327940),(2, 1, -9003455746912),(1, 1, -9003455746912),(0, 1, -9003870788383)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,32,[]⟩,⟨5,38,[]⟩,⟨7,21,[]⟩]
def batchB003 : List Choice := [⟨11,14,[]⟩,⟨15,10,[]⟩,⟨21,32,[22,24,25,26,29]⟩,⟨23,22,[13,15,16,19]⟩,⟨31,9,[6]⟩,⟨47,2,[]⟩]
def batchB009 : List Choice := [⟨63,2,[]⟩,⟨111,0,[]⟩,⟨127,2,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB009))⟩
end NOTTKernel.R09620

namespace NOTTKernel.R09620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09620

namespace NOTTKernel.R09620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09620

namespace NOTTKernel.R09620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09620

namespace NOTTKernel.R09620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09620

namespace NOTTKernel.R09620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09620

namespace NOTTKernel.R09620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09620

namespace NOTTKernel.R09620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB009))
end NOTTKernel.R09620

namespace NOTTKernel.R09620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,63,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09620
