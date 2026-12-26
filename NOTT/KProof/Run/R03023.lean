import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,15,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005159693833,[],[[759109601539400000,0,2,3],[83039588463900000,0,4,5],[39961037409500000,4,1,2],[5894488629360000,7,2,3],[5901859620550000000,1,6],[7370991190000000,1,0],[7370991190000000,1,1],[7370991190000000,1,2],[7370991190000000,1,3],[7370991190000000,1,4],[7370991190000000,1,5]]⟩
def wire : List Int := (([7,2,-7413916946964,18,0,0,0,623700192001,0,0,1,1,0,798562243000,0,1,0,-174862050999,2,1,1,194261083553,0,1,0,429439108448,3,2,1,369123134552,0,2,2,-349724101998,1,858878216896,5,2,1,432387504924,0,1,1,732349476152,7,3,1,2948396476] ++ [0,2,5,1288317325344,3,1098524214228,9,2,1,1387274006817,0,1,1,6413672487760,11,3,1,957834898369,0,2,9,1288317325344,3,5824960723943,13,3,1,1021099268741,0,2,9,1098524214228,5,-1766135291451,15,4,1,591660160293,0,3,13,1717756433792,11,1464698952304,7,-2354847055268,19,3]) ++ ([1,368386035433,0,1,3,2211297357,23,4,1,2211297357,0,2,19,1464698952304,7,2948396476,27,4,1,957097799250,0,2,19,5236248960126,11,2948396476,31,5,1,590923061174,0,3,27,1830873690380,23,-2943558819085,15,3685495595,47,5,1,590923061174,0,1,15,834081380234,63,6] ++ [1,590185962055,0,2,47,4422594714,31,4422594714,111,6,1,737099119,0,1,47,3541115772330,127,7,1,0,0,2,111,5159693833,63,4131301734385]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,111,127],18,127,-7413916946964,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,623700192001,0,2373353127168,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,111,127]⟩] [⟨1,798562243000,0,3152516337614,[(0, -174862050999)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,111,127]⟩]) (HAppend.hAppend [⟨2,194261083553,0,1943914018720,[(0, 429439108448)],[2,3,7,11,15,19,23,27,31,47,63,111,127]⟩] [⟨3,369123134552,0,2293638120718,[(2, -349724101998),(1, 858878216896)],[3,7,11,15,19,23,27,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,432387504924,0,2483431231834,[(1, 732349476152)],[5,7,13,15,23,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2948396476,0,1195113906490,[(5, 1288317325344),(3, 1098524214228)],[7,15,23,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1387274006817,0,6892426102342,[(1, 6413672487760)],[9,11,13,15,27,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,957834898369,0,5604108776998,[(9, 1288317325344),(3, 5824960723943)],[11,15,27,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1021099268741,0,5857166258486,[(9, 1098524214228),(5, -1766135291451)],[13,15,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,591660160293,0,4139409824694,[(13, 1717756433792),(11, 1464698952304),(7, -2354847055268)],[15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,368386035433,0,2656864462318,[(3, 2211297357)],[19,23,27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,2211297357,0,1192165510014,[(19, 1464698952304),(7, 2948396476)],[23,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,957097799250,0,5966598019479,[(19, 5236248960126),(11, 2948396476)],[27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,590923061174,0,4135724329099,[(27, 1830873690380),(23, -2943558819085),(15, 3685495595)],[31,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,590923061174,0,3546275466163,[(15, 834081380234)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,590185962055,0,4131301734385,[(47, 4422594714),(31, 4422594714)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨16,737099119,0,5159693833,[(47, 3541115772330)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,0,0,0,[(111, 5159693833),(63, 4131301734385)],[127]⟩])))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,47,63,111]⟩
def initial : Sparse.Cells := [(17, 34, 26263839196620),(16, 8, 7331361721821),(15, 26, -88522645169875),(14, 8, -20997564456819),(13, 18, -67640068175620),(12, 5, -5879307475741),(11, 5, -28556603522423),(10, 2, -14059680126867),(9, 8, -27670215498691),(8, 2, -8699147109237),(7, 3, -2300970458554),(6, 1, -1175106510203),(5, 3, -17435166489592),(4, 1, -6856429521811),(3, 2, -14064102721581),(2, 1, -6984477838516),(1, 1, -7588778997963),(0, 1, -7413916946964)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,75,[]⟩]
def batchB001 : List Choice := [⟨3,30,[]⟩,⟨5,32,[]⟩,⟨7,14,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩]
def batchB011 : List Choice := [⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB011))⟩
end NOTTKernel.R03023

namespace NOTTKernel.R03023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03023

namespace NOTTKernel.R03023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03023

namespace NOTTKernel.R03023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03023

namespace NOTTKernel.R03023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03023

namespace NOTTKernel.R03023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03023

namespace NOTTKernel.R03023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03023

namespace NOTTKernel.R03023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB011))
end NOTTKernel.R03023

namespace NOTTKernel.R03023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,15,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03023
