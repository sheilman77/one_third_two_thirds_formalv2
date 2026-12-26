import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,13,191],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090910,[],[[51120651020900000,3,1,2,1],[46373904186090000,7,6,7],[2372198372448000000000,5,7,8],[107006326287000,12,5,7],[2372198372448000000,27,9418],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,6,-21002829854269,24,0,0,0,2510649668805,-14233190234688,0,1,1,0,2500548658704,-14233190234688,1,0,10101010101,2,1,1,1941799943046,0,1,0,568849725759,3,2,1,1931698932945,0,2,2,20202020202,1,1137699451518,5,2,1,3001654158812,-14233190234688,1,1,-1002211000216,7,3,1,2432804433053] ++ [0,2,5,1706549177277,3,-1503316500324,9,2,1,2490447648603,-14233190234688,1,1,20202020202,11,3,1,1921597922844,0,2,9,1706549177277,3,30303030303,13,3,1,6516374909705,-14233190234688,2,9,-12077781783306,5,-10544162252679,15,4,1,5947525183946,0,3,13,2275398903036,11,-16103709044408,7,-14058883003572,23,4]) ++ ([1,2422703422952,0,1,7,40404040404,31,5,1,5937424173845,0,2,23,-17573603754465,15,50505050505,55,5,1,2305596086564,0,1,23,585536681940,63,6,1,5820316837457,0,2,55,-21088324505358,31,702644018328,95,6,1,137309356590,0,1,31,34800688903530,127,7,1,20202020202,0,2] ++ ([95,819751354716,63,40600803720785,141,4,1,6506273899604,-14233190234688,1,13,40404040404,143,5,1,5937424173845,0,2,141,2844248628795,15,50505050505,159,6,1,5927323163744,0,2,143,60606060606,31,60606060606,191,7,1,5810215827356,0,2,159,819751354716,63,70707070707,223,7,1,127208346489,0,2] ++ [159,40600803720785,95,70707070707,255,8,1,10101010101,0,3,223,936858691104,191,46400918538040,127,80808080808,447,8,1,5800114817255,0,1,191,80808080808,511,9,1,0,0,2,447,52201033355295,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,447,511],24,511,-21002829854269,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2510649668805,-14233190234688,17344692961539,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,447,511]⟩] [⟨1,2500548658704,-14233190234688,17893340667096,[(0, 10101010101)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,1941799943046,0,16775843235780,[(0, 568849725759)],[2,3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,447,511]⟩] (HAppend.hAppend [⟨3,1931698932945,0,16755641215578,[(2, 20202020202),(1, 1137699451518)],[3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3001654158812,-14233190234688,19965506893179,[(1, -1002211000216)],[5,7,13,15,23,31,55,63,95,127,141,143,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2432804433053,0,18258957715902,[(5, 1706549177277),(3, -1503316500324)],[7,15,23,31,55,63,95,127,143,159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2490447648603,-14233190234688,21445502613337,[(1, 20202020202)],[9,11,13,15,31,63,95,127,141,143,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1921597922844,0,19738953436060,[(9, 1706549177277),(3, 30303030303)],[11,15,31,63,95,127,143,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,6516374909705,-14233190234688,38118061383504,[(9, -12077781783306),(5, -10544162252679)],[13,15,31,63,95,127,141,143,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5947525183946,0,35842662480468,[(13, 2275398903036),(11, -16103709044408),(7, -14058883003572)],[15,31,63,95,127,143,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2422703422952,0,18218553675498,[(7, 40404040404)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,5937424173845,0,35792157429963,[(23, -17573603754465),(15, 50505050505)],[31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,2305596086564,0,19684196387144,[(23, 585536681940)],[55,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5820316837457,0,40772520892502,[(55, -21088324505358),(31, 702644018328)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,137309356590,0,991468526433,[(31, 34800688903530)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,20202020202,0,171717171717,[(95, 819751354716),(63, 40600803720785)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨16,6506273899604,-14233190234688,44533426192199,[(13, 40404040404)],[141,143,159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,5937424173845,0,41689177563404,[(141, 2844248628795),(15, 50505050505)],[143,159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,5927323163744,0,41628571502798,[(143, 60606060606),(31, 60606060606)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,5810215827356,0,46491827628949,[(159, 819751354716),(63, 70707070707)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,127208346489,0,1027767782013,[(159, 40600803720785),(95, 70707070707)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,10101010101,0,90909090909,[(223, 936858691104),(191, 46400918538040),(127, 80808080808)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨22,5800114817255,0,52201033355295,[(191, 80808080808)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 52201033355295),(255, 90909090909)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(23, 127, 1254728379708488),(22, 35, -1209544253445687),(21, 92, 628872829355222),(20, 32, 122846918456338),(19, 35, -1212372536273967),(18, 21, -723031526191941),(17, 10, -333980464259854),(16, 2, -93974983092903),(15, 25, 62366618205923),(14, 11, -7516211265983),(13, 14, -507545687520960),(12, 3, -61686009001681),(11, 11, -390323789204813),(10, 3, -63442619047501),(9, 8, -274564399297957),(8, 2, -94055791173711),(7, 3, -59474179087041),(6, 1, -35205717058654),(5, 3, -63563831168713),(4, 1, -36228130079072),(3, 2, -40268807500958),(2, 1, -20433980128510),(1, 1, -35225919078856),(0, 1, -35236020088957)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,6,[]⟩,⟨7,2,[]⟩,⟨9,5,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06462

namespace NOTTKernel.R06462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06462

namespace NOTTKernel.R06462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06462

namespace NOTTKernel.R06462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06462

namespace NOTTKernel.R06462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06462

namespace NOTTKernel.R06462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06462

namespace NOTTKernel.R06462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,13,191],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06462
