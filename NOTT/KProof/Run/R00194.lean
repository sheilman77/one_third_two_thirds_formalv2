import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1220135559524191317151155,[],[[7256843052383006247002200000,4,3,4],[4398036419550683306952390000,7,4,5],[247712671563331123219251000,13,2,4,5],[374267407846300000,24,5,1214711769170000,7714446721778647],[9039650590521313880120000000,1,0],[9039650590521313880120000000,1,1],[9039650590521313880120000000,1,2],[9039650590521313880120000000,1,3],[9039650590521313880120000000,1,4],[9039650590521313880120000000,1,5]]⟩
def wire : List Int := (([6,0,-18256448166169,28,0,0,1,4687235483679,0,0,1,1,1,4723285325249,0,1,0,-36049841570,2,1,1,4679793676643,0,1,0,7441807036,3,2,1,4759335166819,0,2,2,-159082980352,1,-72099683140,5,2,1,2676572327710,0,1,1,4093425995078,7,3,1,2712622169280] ++ ([0,2,5,-108149524710,3,6140138992617,9,2,1,4074939114042,0,1,1,1296692422414,11,3,1,4110988955612,0,2,9,-108149524710,3,1945038633621,13,3,1,2028226116503,0,2,9,6140138992617,5,1945038633621,15,4,1,2064275958073,0,3,13,-144199366280,11,8186851990156,7,2593384844828,19,3] ++ [1,2824533118778,0,1,3,5804406144123,23,4,1,777820121239,0,2,19,8186851990156,7,7739208192164,27,4,1,2176186907571,0,2,19,2593384844828,11,7739208192164,31,5,1,129473910032,0,3,27,10233564987695,23,3241731056035,15,9674010240205,32,1,1,4557761573647,0,1,0,129473910032,33,2])) ++ (([1,4593811415217,0,2,32,-72099683140,1,258947820064,34,2,1,4550319766611,0,2,32,14883614072,2,258947820064,35,3,1,4629861256787,0,3,34,-238624470528,33,-108149524710,3,388421730096,37,3,1,2547098417678,0,2,33,6140138992617,5,388421730096,39,4,1,2583148259248,0,3,37,-144199366280] ++ [35,8186851990156,7,517895640128,41,3,1,3945465204010,0,2,33,1945038633621,9,388421730096,43,4,1,3981515045580,0,3,41,-144199366280,35,2593384844828,11,517895640128,45,4,1,1898752206471,0,3,41,8186851990156,37,2593384844828,13,517895640128,47,5,1,1934802048041,0,4,45,-180249207850,43,10233564987695]) ++ ([39,3241731056035,15,647369550160,51,4,1,2695059208746,0,2,35,7739208192164,19,517895640128,55,5,1,648346211207,0,3,51,10233564987695,39,9674010240205,23,647369550160,59,5,1,2046712997539,0,3,51,3241731056035,43,9674010240205,27,647369550160,63,6,1,0,0,4,59,12280277985234,55,3890077267242] ++ [47,11608812288246,31,776843460192])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,32,33,34,35,37,39,41,43,45,47,51,55,59,63],28,63,-18256448166169,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4687235483679,0,15707009337189,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,32,33,34,35,37,39,41,43,45,47,51,55,59,63]⟩] (HAppend.hAppend [⟨1,4723285325249,0,15743059178759,[(0, -36049841570)],[1,3,5,7,9,11,13,15,19,23,27,31,33,35,37,39,41,43,45,47,51,55,59,63]⟩] [⟨2,4679793676643,0,17738838720656,[(0, 7441807036)],[2,3,7,11,15,19,23,27,31,34,35,39,43,47,51,55,59,63]⟩])) (HAppend.hAppend [⟨3,4759335166819,0,17897921701008,[(2, -159082980352),(1, -72099683140)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2676572327710,0,11649633183681,[(1, 4093425995078)],[5,7,13,15,23,31,37,39,45,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2712622169280,0,11757782708391,[(5, -108149524710),(3, 6140138992617)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4074939114042,0,16446793326734,[(1, 1296692422414)],[9,11,13,15,27,31,41,43,45,47,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4110988955612,0,18637705690553,[(9, -108149524710),(3, 1945038633621)],[11,15,27,31,43,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2028226116503,0,10306654334117,[(9, 6140138992617),(5, 1945038633621)],[13,15,31,45,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2064275958073,0,10450853700397,[(13, -144199366280),(11, 8186851990156),(7, 2593384844828)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,2824533118778,0,12205426506383,[(3, 5804406144123)],[19,23,27,31,51,55,59,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,777820121239,0,4018574516227,[(19, 8186851990156),(7, 7739208192164)],[23,31,55,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,2176186907571,0,11010408447887,[(19, 2593384844828),(11, 7739208192164)],[27,31,59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,129473910032,0,776843460192,[(27, 10233564987695),(23, 3241731056035),(15, 9674010240205)],[31,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4557761573647,0,19487927450644,[(0, 129473910032)],[32,33,34,35,37,39,41,43,45,47,51,55,59,63]⟩] (HAppend.hAppend [⟨15,4593811415217,0,19560027133784,[(32, -72099683140),(1, 258947820064)],[33,35,37,39,41,43,45,47,51,55,59,63]⟩] [⟨16,4550319766611,0,21512315027075,[(32, 14883614072),(2, 258947820064)],[34,35,39,43,47,51,55,59,63]⟩])) (HAppend.hAppend [⟨17,4629861256787,0,21750939497603,[(34, -238624470528),(33, -108149524710),(3, 388421730096)],[35,39,43,47,51,55,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,2547098417678,0,13419888141167,[(33, 6140138992617),(5, 388421730096)],[37,39,45,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,2583148259248,0,13564087507447,[(37, -144199366280),(35, 8186851990156),(7, 517895640128)],[39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨20,3945465204010,0,19615415070552,[(33, 1945038633621),(9, 388421730096)],[41,43,45,47,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,3981515045580,0,21842377275941,[(41, -144199366280),(35, 2593384844828),(11, 517895640128)],[43,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,1898752206471,0,11428563080396,[(41, 8186851990156),(37, 2593384844828),(13, 517895640128)],[45,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨23,1934802048041,0,11608812288246,[(45, -180249207850),(43, 10233564987695),(39, 3241731056035),(15, 647369550160)],[47,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,2695059208746,0,14123642254937,[(35, 7739208192164),(19, 517895640128)],[51,55,59,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨25,648346211207,0,3890077267242,[(51, 10233564987695),(39, 9674010240205),(23, 647369550160)],[55,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨26,2046712997539,0,12280277985234,[(51, 3241731056035),(43, 9674010240205),(27, 647369550160)],[59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,0,0,0,[(59, 12280277985234),(55, 3890077267242),(47, 11608812288246),(31, 776843460192)],[63]⟩]))))))).toArray,[0,1,2,3,5,7,9,11,13,15,19,23,27,31,32,33,34,35,37,39,41,43,45,47,51,55,59]⟩
def initial : Sparse.Cells := [(27, 108, 334204499561476),(26, 25, -179483488011517),(25, 25, -45240276523645),(24, 8, -86716999177612),(23, 40, -317473047396892),(22, 8, -76446125325762),(21, 12, -191279262566318),(20, 3, -48949930714939),(19, 12, -135344591113038),(18, 3, -37762996424283),(17, 6, -109024164868734),(16, 2, -36102149181134),(15, 2, -36232624126952),(14, 1, -18126974256137),(13, 18, -6193243631666),(12, 5, -46746045349127),(11, 5, -24372176767815),(10, 2, -25163874742118),(9, 8, -79843583655014),(8, 2, -23109699971748),(7, 3, -49986564873157),(6, 1, -16995805585325),(5, 3, -38799630582501),(4, 1, -14199072012661),(3, 2, -36772687030364),(2, 1, -18249006359133),(1, 1, -18292498007739),(0, 1, -18256448166169)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨32,0,[]⟩,⟨33,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00194

namespace NOTTKernel.R00194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00194

namespace NOTTKernel.R00194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00194

namespace NOTTKernel.R00194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00194

namespace NOTTKernel.R00194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00194

namespace NOTTKernel.R00194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00194

namespace NOTTKernel.R00194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00194
