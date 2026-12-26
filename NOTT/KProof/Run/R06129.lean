import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,15,223],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10061448819625,[],[[47423885334790000,7,6,7],[2500000000000000000000,5,7,8],[257611466521000,12,5,7],[2500000000000000000,27,9418],[68276466250000000,1,0],[68276466250000000,1,1],[68276466250000000,1,2],[68276466250000000,1,3],[68276466250000000,1,4],[68276466250000000,1,5],[68276466250000000,1,6],[68276466250000000,1,7],[68276466250000000,1,8]]⟩
def wire : List Int := (([9,6,-22004351155734,26,0,0,0,2561448819624,-15000000000000,0,1,1,0,2554621172999,-15000000000000,1,0,6827646625,2,1,1,2554621172999,0,1,0,6827646625,3,2,1,2547793526374,0,2,2,13655293250,1,13655293250,5,2,1,2547793526374,-15000000000000,1,1,13655293250,7,3,1,2540965879749] ++ ([0,2,5,20482939875,3,20482939875,9,2,1,2547793526374,-15000000000000,1,1,13655293250,11,3,1,2540965879749,0,2,9,20482939875,3,20482939875,13,3,1,2540965879749,-15000000000000,2,9,20482939875,5,20482939875,15,4,1,6212858903121,0,3,13,-14687572093488,11,-14687572093488,7,-14687572093488,23,4] ++ [1,2534138233124,0,1,7,27310586500,31,5,1,6206031256496,0,2,23,-18359465116860,15,34138233125,39,4,1,2276526766603,0,1,7,1057756452584,47,5,1,5948419789975,0,2,39,-18359465116860,15,1322195565730,55,5,1,2269699119978,0,2,39,34138233125,23,1322195565730,63,6,1,5941592143350])) ++ ([0,3,55,-22031358140232,47,40965879750,31,1586634678876,95,6,1,278094406396,0,1,31,35567621100600,127,7,1,13655293250,0,2,95,1851073792022,63,41495557950700,143,5,1,6206031256496,0,1,15,34138233125,159,6,1,6199203609871,0,2,143,40965879750,31,40965879750,175,6,1,5941592143350] ++ ([0,2,143,1586634678876,47,40965879750,191,7,1,5934764496725,0,3,175,47793526375,159,1851073792022,63,47793526375,223,7,1,271266759771,0,2,159,41495557950700,95,47793526375,255,8,1,6827646625,0,3,223,2115512905168,191,47423494800800,127,54621173000,479,8,1,264439113146,0,1,223,54621173000] ++ [511,9,1,0,0,2,479,2379952018314,255,61448819625])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511],26,511,-22004351155734,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2561448819624,-15000000000000,19243576234637,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,2554621172999,-15000000000000,19236748588012,[(0, 6827646625)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] [⟨2,2554621172999,0,19236748588012,[(0, 6827646625)],[2,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,2547793526374,0,19223093294762,[(2, 13655293250),(1, 13655293250)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2547793526374,-15000000000000,19223093294762,[(1, 13655293250)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2540965879749,0,19202610354887,[(5, 20482939875),(3, 20482939875)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2547793526374,-15000000000000,22901813964759,[(1, 13655293250)],[9,11,13,15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2540965879749,0,22881331024884,[(9, 20482939875),(3, 20482939875)],[11,15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2540965879749,-15000000000000,22881331024884,[(9, 20482939875),(5, 20482939875)],[13,15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6212858903121,0,37568903118372,[(13, -14687572093488),(11, -14687572093488),(7, -14687572093488)],[15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2534138233124,0,19175299768387,[(7, 27310586500)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6206031256496,0,37534764885247,[(23, -18359465116860),(15, 34138233125)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,2276526766603,0,19614408036218,[(7, 1057756452584)],[39,47,55,63,127,175,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5948419789975,0,41652593823075,[(39, -18359465116860),(15, 1322195565730)],[47,63,127,175,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,2269699119978,0,19580269803093,[(39, 34138233125),(23, 1322195565730)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,5941592143350,0,41611627943325,[(55, -22031358140232),(47, 40965879750),(31, 1586634678876)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,278094406396,0,1967143784647,[(31, 35567621100600)],[95,127,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,13655293250,0,116069992625,[(95, 1851073792022),(63, 41495557950700)],[127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,6206031256496,0,43713485555243,[(15, 34138233125)],[143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,6199203609871,0,43672519675493,[(143, 40965879750),(31, 40965879750)],[159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,5941592143350,0,47532737146800,[(143, 1586634678876),(47, 40965879750)],[175,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,5934764496725,0,47484943620425,[(175, 47793526375),(159, 1851073792022),(63, 47793526375)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,271266759771,0,2176961724793,[(159, 41495557950700),(95, 47793526375)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,6827646625,0,61448819625,[(223, 2115512905168),(191, 47423494800800),(127, 54621173000)],[255,511]⟩] (List.replicate 223 (default : Site)))) (HAppend.hAppend [⟨24,264439113146,0,2379952018314,[(223, 54621173000)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 2379952018314),(255, 61448819625)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479]⟩
def initial : Sparse.Cells := [(25, 165, 1102561076673276),(24, 30, 62025250754883),(23, 135, 960841674719598),(22, 30, 60386615564883),(21, 66, -2401764103929642),(20, 19, -680216227233234),(19, 19, -705977373885334),(18, 8, -292934553090776),(17, 39, 106672893329517),(16, 11, -22577340403208),(15, 28, -1052987200599117),(14, 6, -124456109142087),(13, 11, -400425376250716),(12, 3, -62716886470200),(11, 11, -413821172509808),(10, 3, -65808224068452),(9, 8, -293207658955776),(8, 2, -73926770551968),(7, 3, -65890155827952),(6, 1, -36983868215859),(5, 3, -65890155827952),(4, 1, -36983868215859),(3, 2, -43967736431718),(2, 1, -21997523509109),(1, 1, -36997523509109),(0, 1, -37004351155734)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,10,[]⟩,⟨7,2,[]⟩,⟨9,5,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06129

namespace NOTTKernel.R06129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06129

namespace NOTTKernel.R06129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06129

namespace NOTTKernel.R06129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06129

namespace NOTTKernel.R06129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06129

namespace NOTTKernel.R06129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06129

namespace NOTTKernel.R06129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,15,223],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06129
