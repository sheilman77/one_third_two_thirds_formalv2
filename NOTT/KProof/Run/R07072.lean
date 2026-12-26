import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,63,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002377909916,[],[[962976389042100000,0,0,1],[14978341238300000,26,7,20000,163707],[3533464240600000000,26,8,20,177],[2642122130000000,1,0],[2642122130000000,1,1],[2642122130000000,1,2],[2642122130000000,1,3],[2642122130000000,1,4],[2642122130000000,1,5],[2642122130000000,1,6],[2642122130000000,1,7],[2642122130000000,1,8]]⟩
def wire : List Int := (([9,1,-6306058206993,20,0,0,0,372614019495,0,0,1,1,1,372349807282,0,1,0,264212213,2,1,1,372349807282,0,1,0,9630028102634,3,2,1,372085595069,0,2,2,528424426,1,528424426,5,2,1,372085595069,0,1,1,528424426,7,3,1,371821382856] ++ [0,2,5,792636639,3,792636639,11,3,1,371821382856,0,1,3,792636639,15,4,1,371557170643,0,2,11,1056848852,7,1056848852,21,3,1,371821382856,0,1,5,792636639,23,4,1,371557170643,0,2,21,1056848852,7,1056848852,31,5,1,371292958430,0,2]) ++ ([23,1321061065,15,1321061065,43,4,1,371557170643,0,1,11,1056848852,47,5,1,371292958430,0,2,43,1321061065,15,1321061065,63,6,1,371028746217,0,2,47,1585273278,31,1585273278,95,6,1,371028746217,0,1,31,1585273278,127,7,1,370764534004,0,2,95,1849485491] ++ [63,1849485491,191,7,1,71197709238,0,1,63,2098817258853,255,8,1,70933497025,0,2,191,2113697704,127,2398648295832,383,8,1,299831036979,0,1,127,567467976200,511,9,1,0,0,2,383,2698479332811,255,638401473225]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,383,511],20,511,-6306058206993,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,372614019495,0,2744880886255,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,383,511]⟩] [⟨1,372349807282,0,2744616674042,[(0, 264212213)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend [⟨2,372349807282,0,2744616674042,[(0, 9630028102634)],[2,3,7,11,15,23,31,43,47,63,95,127,191,255,383,511]⟩] [⟨3,372085595069,0,2744088249616,[(2, 528424426),(1, 528424426)],[3,7,11,15,23,31,43,47,63,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,372085595069,0,2744088249616,[(1, 528424426)],[5,7,15,21,23,31,47,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,371821382856,0,2743295612977,[(5, 792636639),(3, 792636639)],[7,15,23,31,47,63,95,127,191,255,383,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,371821382856,0,2743295612977,[(3, 792636639)],[11,15,31,43,47,63,95,127,191,255,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,371557170643,0,2742238764125,[(11, 1056848852),(7, 1056848852)],[15,31,47,63,95,127,191,255,383,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,371821382856,0,2743295612977,[(5, 792636639)],[21,23,31,63,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,371557170643,0,2742238764125,[(21, 1056848852),(7, 1056848852)],[23,31,63,95,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,371292958430,0,2740917703060,[(23, 1321061065),(15, 1321061065)],[31,63,95,127,191,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,371557170643,0,2742238764125,[(11, 1056848852)],[43,47,63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,371292958430,0,2740917703060,[(43, 1321061065),(15, 1321061065)],[47,63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,371028746217,0,2739332429782,[(47, 1585273278),(31, 1585273278)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,371028746217,0,3038899254548,[(31, 1585273278)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,370764534004,0,3037049769057,[(95, 1849485491),(63, 1849485491)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,71197709238,0,640515170929,[(63, 2098817258853)],[191,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,70933497025,0,638401473225,[(191, 2113697704),(127, 2398648295832)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨18,299831036979,0,2698479332811,[(127, 567467976200)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨19,0,0,0,[(383, 2698479332811),(255, 638401473225)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,383]⟩
def initial : Sparse.Cells := [(19, 66, 16777409938546),(18, 25, -56611932206936),(17, 41, -20247101577018),(16, 16, -9448496524146),(15, 25, -70798631611936),(14, 9, -27815296083417),(13, 16, -43029572665794),(12, 7, -15225373495323),(11, 2, -2977068279305),(10, 9, -27829563542919),(9, 4, -15583900449031),(8, 1, -6304472933715),(7, 5, -12257552643473),(6, 2, -2979181977009),(5, 3, -9283654910724),(4, 1, -6305265570354),(3, 2, -2980767250287),(2, 1, 3323969895641),(1, 1, -6305793994780),(0, 1, -6306058206993)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,43,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,16,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,6,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07072

namespace NOTTKernel.R07072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07072

namespace NOTTKernel.R07072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07072

namespace NOTTKernel.R07072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07072

namespace NOTTKernel.R07072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07072

namespace NOTTKernel.R07072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07072

namespace NOTTKernel.R07072
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,63,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07072
