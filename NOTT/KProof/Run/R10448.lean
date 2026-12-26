import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,15,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033781575744,[],[[43817079159240000,7,6,7],[251777225401400000,32,7,20000,171607,9245,3],[2913737880240000000,32,8,200,1849,9245,3],[37535084160000000,1,0],[37535084160000000,1,1],[37535084160000000,1,2],[37535084160000000,1,3],[37535084160000000,1,4],[37535084160000000,1,5],[37535084160000000,1,6],[37535084160000000,1,7],[37535084160000000,1,8]]⟩
def wire : List Int := (([9,7,-46436610740711,23,0,0,0,5652073659819,0,0,1,1,0,5648320151403,0,1,0,3753508416,2,1,0,5648320151403,0,1,0,3753508416,3,2,1,5644566642987,0,2,2,7507016832,1,7507016832,5,2,1,5644566642987,0,1,1,7507016832,7,3,1,5640813134571] ++ [0,2,5,11260525248,3,11260525248,15,4,1,6726133128658,0,1,7,-4341279976348,23,4,1,5637059626155,0,1,7,15014033664,31,5,1,6722379620242,0,2,23,-5426599970435,15,18767542080,47,5,1,6722379620242,0,1,15,18767542080,63,6,1,6718626111826,0,2,47,22521050496]) ++ ([31,22521050496,127,7,1,1244091184984,0,1,63,38321744487894,143,5,1,6068543028138,0,1,15,3287950502600,159,6,1,6064789519722,0,2,143,22521050496,31,3945540603120,175,6,1,6064789519722,0,2,143,22521050496,47,3945540603120,191,7,1,6061036011306,0,3,175,26274558912,159,26274558912] ++ ([63,4603130703640,255,8,1,586501084464,0,2,191,43796279414736,127,5260720804160,303,6,1,6135878535778,0,1,47,3519006506784,319,7,1,6132125027362,0,2,303,26274558912,63,4105507591248,383,8,1,657590100520,0,2,319,43796279414736,127,4692008675712,431,7,1,5478288435258,0,2,303,4603130703640] ++ [175,4105507591248,447,8,1,5474534926842,0,3,431,30028067328,319,5260720804160,191,4692008675712,511,9,1,0,0,3,447,49270814341578,383,5918310904680,255,5278509760176])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,303,319,383,431,447,511],23,511,-46436610740711,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5652073659819,0,43494431216451,[],[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,303,319,383,431,447,511]⟩] [⟨1,5648320151403,0,43490677708035,[(0, 3753508416)],[1,3,5,7,15,23,31,47,63,127,143,159,175,191,255,303,319,383,431,447,511]⟩]) (HAppend.hAppend [⟨2,5648320151403,0,43490677708035,[(0, 3753508416)],[2,3,7,15,23,31,47,63,127,143,159,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend [⟨3,5644566642987,0,43483170691203,[(2, 7507016832),(1, 7507016832)],[3,7,15,23,31,47,63,127,143,159,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5644566642987,0,43483170691203,[(1, 7507016832)],[5,7,15,23,31,47,63,127,143,159,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5640813134571,0,43471910165955,[(5, 11260525248),(3, 11260525248)],[7,15,23,31,47,63,127,143,159,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6726133128658,0,48902263644806,[(7, -4341279976348)],[15,31,47,63,127,143,159,175,191,255,303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5637059626155,0,43456896132291,[(7, 15014033664)],[23,31,63,127,159,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6722379620242,0,48883496102726,[(23, -5426599970435),(15, 18767542080)],[31,63,127,159,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6722379620242,0,48883496102726,[(15, 18767542080)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6718626111826,0,48860975052230,[(47, 22521050496),(31, 22521050496)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨11,1244091184984,0,10539230564336,[(63, 38321744487894)],[127,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6068543028138,0,49123584784320,[(15, 3287950502600)],[143,159,175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,6064789519722,0,49101063733824,[(143, 22521050496),(31, 3945540603120)],[159,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,6064789519722,0,49101063733824,[(143, 22521050496),(47, 3945540603120)],[175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,6061036011306,0,49074789174912,[(175, 26274558912),(159, 26274558912),(63, 4603130703640)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,586501084464,0,5278509760176,[(191, 43796279414736),(127, 5260720804160)],[255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,6135878535778,0,49740864878328,[(47, 3519006506784)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,6132125027362,0,49714590319416,[(303, 26274558912),(63, 4105507591248)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,657590100520,0,5918310904680,[(319, 43796279414736),(127, 4692008675712)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨20,5478288435258,0,49300842408906,[(303, 4603130703640),(175, 4105507591248)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,5474534926842,0,49270814341578,[(431, 30028067328),(319, 5260720804160),(191, 4692008675712)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 49270814341578),(383, 5918310904680),(255, 5278509760176)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,143,159,175,191,255,303,319,383,431,447]⟩
def initial : Sparse.Cells := [(22, 99, 359902676781429),(21, 45, -1901157280992270),(20, 9, -385918228099179),(19, 21, -111333163752627),(18, 12, -564318345028521),(17, 3, -141652786853097),(16, 33, -143268874928772),(15, 24, -1126927818337530),(14, 6, -282707878904490),(13, 9, -426348283976088),(12, 3, -142402257491889),(11, 9, -114798249782346),(10, 9, -459693950173392),(9, 3, -152209806373449),(8, 6, -307686833254407),(7, 3, -139197226969653),(6, 3, -152266108999689),(5, 3, -139242269070645),(4, 1, -46425350215463),(3, 2, -92850700430926),(2, 1, -46432857232295),(1, 1, -46432857232295),(0, 1, -46436610740711)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10448

namespace NOTTKernel.R10448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10448

namespace NOTTKernel.R10448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10448

namespace NOTTKernel.R10448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10448

namespace NOTTKernel.R10448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10448

namespace NOTTKernel.R10448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10448

namespace NOTTKernel.R10448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,15,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10448
