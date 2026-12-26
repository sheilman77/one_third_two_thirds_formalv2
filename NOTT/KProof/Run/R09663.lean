import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,63,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019939415895,[],[[33510589647820000,7,6,7],[32880417684020000,7,7,8],[336089926681600000,6,8],[22154906550000000,1,0],[22154906550000000,1,1],[22154906550000000,1,2],[22154906550000000,1,3],[22154906550000000,1,4],[22154906550000000,1,5],[22154906550000000,1,6],[22154906550000000,1,7],[22154906550000000,1,8]]⟩
def wire : List Int := (([9,7,-33240842639940,27,0,0,0,3380838682708,0,0,1,1,0,3378623192053,0,1,0,2215490655,2,1,0,3378623192053,0,1,0,2215490655,3,2,1,4506214114749,0,2,2,-2255181845392,1,-2255181845392,5,2,1,3376407701398,0,1,1,4430981310,7,3,1,4503998624094] ++ ([0,2,5,-3382772768088,3,6646471965,11,3,1,4503998624094,0,1,3,6646471965,15,4,1,4501783133439,0,2,11,8861962620,7,8861962620,21,3,1,3374192210743,0,1,5,6646471965,23,4,1,4501783133439,0,2,21,-4510363690784,7,8861962620,31,5,1,4499567642784,0,2] ++ [23,11077453275,15,11077453275,47,5,1,4499567642784,0,1,15,11077453275,63,6,1,5330257857826,0,2,47,-4984141290252,31,-4984141290252,127,7,1,1144077696693,0,1,63,29303261127931,191,7,1,4573816782015,0,1,63,5295087530677,255,8,1,387636620882,0,2,191,33489441289064,127,6051528606488])) ++ ([259,3,1,4118577493867,0,1,3,1162909862646,263,4,1,4116362003212,0,2,259,8861962620,7,1550546483528,267,4,1,4116362003212,0,2,259,8861962620,11,1550546483528,271,5,1,4114146512557,0,3,267,11077453275,263,11077453275,15,1938183104410,279,5,1,4114146512557,0,2,263,11077453275] ++ ([23,1938183104410,287,6,1,4111931021902,0,3,279,13292943930,271,13292943930,31,2325819725292,303,6,1,4111931021902,0,2,271,13292943930,47,2325819725292,319,7,1,4942621236944,0,3,303,-5814831505294,287,-5814831505294,63,2713456346174,383,8,1,756441075811,0,2,319,33489441289064,127,3101092967056,447,8] ++ [1,4186180161133,0,2,319,6051528606488,191,3101092967056,511,9,1,0,0,3,447,37675621450197,383,6807969682299,255,3488729587938])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,191,255,259,263,267,271,279,287,303,319,383,447,511],27,511,-33240842639940,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3380838682708,0,29373384738526,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,191,255,259,263,267,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend [⟨1,3378623192053,0,29371169247871,[(0, 2215490655)],[1,3,5,7,11,15,21,23,31,47,63,127,191,255,259,263,267,271,279,287,303,319,383,447,511]⟩] [⟨2,3378623192053,0,31630782074573,[(0, 2215490655)],[2,3,7,11,15,23,31,47,63,127,191,255,259,263,267,271,279,287,303,319,383,447,511]⟩])) (HAppend.hAppend [⟨3,4506214114749,0,33885963919965,[(2, -2255181845392),(1, -2255181845392)],[3,7,11,15,23,31,47,63,127,191,255,259,263,267,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3376407701398,0,29366738266561,[(1, 4430981310)],[5,7,15,21,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4503998624094,0,33879317448000,[(5, -3382772768088),(3, 6646471965)],[7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,4503998624094,0,33879317448000,[(3, 6646471965)],[11,15,31,47,63,127,191,255,267,271,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4501783133439,0,33870455485380,[(11, 8861962620),(7, 8861962620)],[15,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3374192210743,0,29360091794596,[(5, 6646471965)],[21,23,31,63,127,191,255,279,287,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4501783133439,0,33870455485380,[(21, -4510363690784),(7, 8861962620)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4499567642784,0,33859378032105,[(23, 11077453275),(15, 11077453275)],[31,63,127,191,255,287,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,4499567642784,0,33859378032105,[(15, 11077453275)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5330257857826,0,38843519322357,[(47, -4984141290252),(31, -4984141290252)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,1144077696693,0,9540258194426,[(63, 29303261127931)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4573816782015,0,36978170877002,[(63, 5295087530677)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,387636620882,0,3488729587938,[(191, 33489441289064),(127, 6051528606488)],[255,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,4118577493867,0,34515811825894,[(3, 1162909862646)],[259,263,267,271,279,287,303,319,383,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4116362003212,0,34506949863274,[(259, 8861962620),(7, 1550546483528)],[263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,4116362003212,0,34506949863274,[(259, 8861962620),(11, 1550546483528)],[267,271,287,303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,4114146512557,0,34495872409999,[(267, 11077453275),(263, 11077453275),(15, 1938183104410)],[271,287,303,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4114146512557,0,34495872409999,[(263, 11077453275),(23, 1938183104410)],[279,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4111931021902,0,34482579466069,[(279, 13292943930),(271, 13292943930),(31, 2325819725292)],[287,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,4111931021902,0,34482579466069,[(271, 13292943930),(47, 2325819725292)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4942621236944,0,40297410971363,[(303, -5814831505294),(287, -5814831505294),(63, 2713456346174)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,756441075811,0,6807969682299,[(319, 33489441289064),(127, 3101092967056)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,4186180161133,0,37675621450197,[(319, 6051528606488),(191, 3101092967056)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 37675621450197),(383, 6807969682299),(255, 3488729587938)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,191,255,259,263,267,271,279,287,303,319,383,447]⟩
def initial : Sparse.Cells := [(26, 186, 378507207700750),(25, 79, -2623486933732246),(24, 79, -503908179003250),(23, 65, -2562414686496507),(22, 19, -643482454005157),(21, 32, -1088396080942071),(20, 9, -309078230666131),(19, 14, -476831731899201),(18, 4, -136517306417190),(17, 5, -171583728869725),(16, 2, -68661798264062),(15, 28, -105985807493202),(14, 14, -497836908196243),(13, 14, -161722477834687),(12, 14, -571968133625721),(11, 5, -178465921947436),(10, 9, -323724233614757),(9, 4, -145302621480421),(8, 1, -33227549696010),(7, 5, -178521309213811),(6, 2, -70974325045424),(5, 3, -107591293981487),(4, 1, -33234196167975),(3, 2, -70987617989354),(2, 1, -33238627149285),(1, 1, -33238627149285),(0, 1, -33240842639940)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,2,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09663

namespace NOTTKernel.R09663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09663

namespace NOTTKernel.R09663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09663

namespace NOTTKernel.R09663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09663

namespace NOTTKernel.R09663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09663

namespace NOTTKernel.R09663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09663

namespace NOTTKernel.R09663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,63,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09663
