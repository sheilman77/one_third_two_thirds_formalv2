import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3780000000000,37807315459276860,[1,1,1,2,1,3,2,5,1,4,9,5,14,1,5,14,28,14,42],[[2012233600885536000000,0,3,4],[99391087738656000000,0,5,6],[520786050373638000000,15],[10610860349552400000000,1,7],[9144324100800000000,1,0],[9144324100800000000,1,1],[9144324100800000000,1,2],[9144324100800000000,1,3],[9144324100800000000,1,4],[9144324100800000000,1,5],[9144324100800000000,1,6],[1,33,5,0,15623581511209140000000000],[1,34,5,1,15623581511209140000000000],[1,33,7,0,15623581511209140000000000],[1,34,7,1,5207860503736380000000000],[1,33,15,0,15623581511209140000000000],[1,34,15,1,3124716302241828000000000],[1,33,21,0,15623581511209140000000000],[1,34,21,1,15623581511209140000000000],[1,33,23,0,31247163022418280000000000],[1,34,23,1,7811790755604570000000000],[1,33,31,0,46870744533627420000000000],[1,34,31,1,5207860503736380000000000],[1,33,47,0,15623581511209140000000000],[1,34,47,1,3124716302241828000000000],[1,33,63,0,62494326044836560000000000],[1,34,63,1,4463880431774040000000000],[1,33,85,0,15623581511209140000000000],[1,34,85,1,15623581511209140000000000],[1,33,87,0,46870744533627420000000000],[1,34,87,1,9374148906725484000000000],[1,33,95,0,93741489067254840000000000],[1,34,95,1,6695820647661060000000000],[1,33,127,0,156235815112091400000000000],[1,34,127,1,5579850539717550000000000],[1,33,223,0,93741489067254840000000000],[1,34,223,1,6695820647661060000000000],[1,33,255,0,249977304179346240000000000],[1,34,255,1,5951840575698720000000000]]⟩
def wire : List Int := (([8,7,-3125969101674,19,0,0,0,282403984610,0,0,1,1,0,282162071274,0,1,0,241913336,2,1,0,282162071274,0,1,0,241913336,3,2,1,281920157938,0,2,2,483826672,1,483826672,5,2,1,281920157938,-4133222622013,1,1,483826672,7,3,1,281678244602] ++ [-1377740874005,2,5,725740008,3,725740008,11,3,1,281678244602,0,1,3,725740008,15,4,1,281436331266,-826644524403,2,11,967653344,7,967653344,21,3,1,281678244602,-4133222622013,1,5,5324095054520,23,4,1,281436331266,-2066611311007,2,21,967653344,7,5324336967856,31,5,1,281194417930,-1377740874005,2]) ++ ([23,1209566680,15,1209566680,47,5,1,281194417930,-826644524403,1,15,1209566680,63,6,1,280952504594,-1180920749147,2,47,1451480016,31,1451480016,85,4,1,281436331266,-4133222622013,1,21,263907038896,87,5,1,281194417930,-2479933573208,2,85,1209566680,23,264148952232,95,6,1,280952504594,-1771381123720,2,87,1451480016] ++ [31,264390865568,127,7,1,280710591258,-1476150936434,2,95,1693393352,63,1693393352,223,7,1,241913336,-1771381123720,1,95,1964974138806,255,8,1,0,-1574560998863,2,223,1935306688,127,2245684730064]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,223,255],19,255,-3125969101674,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,282403984610,0,2234929011102,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,223,255]⟩] [⟨1,282162071274,0,2234687097766,[(0, 241913336)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,282162071274,0,2234687097766,[(0, 241913336)],[2,3,7,11,15,23,31,47,63,87,95,127,223,255]⟩] [⟨3,281920157938,0,2234203271094,[(2, 483826672),(1, 483826672)],[3,7,11,15,23,31,47,63,87,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,281920157938,-4133222622013,2234203271094,[(1, 483826672)],[5,7,15,21,23,31,47,63,85,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,281678244602,-1377740874005,2233477531086,[(5, 725740008),(3, 725740008)],[7,15,23,31,47,63,87,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,281678244602,0,2233477531086,[(3, 725740008)],[11,15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,281436331266,-826644524403,2232509877742,[(11, 967653344),(7, 967653344)],[15,31,47,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,281678244602,-4133222622013,2233477531086,[(5, 5324095054520)],[21,23,31,63,85,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,281436331266,-2066611311007,2232509877742,[(21, 967653344),(7, 5324336967856)],[23,31,63,87,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,281194417930,-1377740874005,2231300311062,[(23, 1209566680),(15, 1209566680)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,281194417930,-826644524403,2248829603432,[(15, 1209566680)],[47,63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,280952504594,-1180920749147,2247378123416,[(47, 1451480016),(31, 1451480016)],[63,127,255]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨13,281436331266,-4133222622013,1969570492190,[(21, 263907038896)],[85,87,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,281194417930,-2479933573208,1968360925510,[(85, 1209566680),(23, 264148952232)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,280952504594,-1771381123720,1966909445494,[(87, 1451480016),(31, 264390865568)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,280710591258,-1476150936434,2245684730064,[(95, 1693393352),(63, 1693393352)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨17,241913336,-1771381123720,1935306688,[(95, 1964974138806)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,-1574560998863,0,[(223, 1935306688),(127, 2245684730064)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,85,87,95,127,223]⟩
def initial : Sparse.Cells := [(18, 42, 17730850747082),(17, 14, 10609332536888),(16, 28, -55784748525216),(15, 14, -16900305406396),(14, 5, -79826373890),(13, 1, -1670463890263),(12, 14, -38931858132662),(11, 5, -19744924630185),(10, 9, -19207254222703),(9, 4, 532832140764),(8, 1, -1934370929159),(7, 5, -19750972463585),(6, 2, -6249035243316),(5, 3, -13506775486989),(4, 1, -7258465983679),(3, 2, -6250486723332),(2, 1, -3125727188338),(1, 1, -3125727188338),(0, 1, -3125969101674)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,26,[]⟩,⟨5,43,[]⟩,⟨7,15,[]⟩]
def batchB003 : List Choice := [⟨11,16,[]⟩,⟨15,10,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R09401

namespace NOTTKernel.R09401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09401

namespace NOTTKernel.R09401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09401

namespace NOTTKernel.R09401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09401

namespace NOTTKernel.R09401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09401

namespace NOTTKernel.R09401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09401

namespace NOTTKernel.R09401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R09401

namespace NOTTKernel.R09401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09401
