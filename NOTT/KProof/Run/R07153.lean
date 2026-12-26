import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,63,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10058589451828,[],[[47450318273040000,7,7,8],[50514265340400000,26,6,5000,37427],[250119842299700000000,26,8,20,177],[65099390920000000,1,0],[65099390920000000,1,1],[65099390920000000,1,2],[65099390920000000,1,3],[65099390920000000,1,4],[65099390920000000,1,5],[65099390920000000,1,6],[65099390920000000,1,7],[65099390920000000,1,8]]⟩
def wire : List Int := (([9,1,-43965240936733,31,0,0,0,5313557624523,0,0,1,1,1,5307047685431,0,1,0,6509939092,2,1,1,5307047685431,0,1,0,6509939092,3,2,1,5300537746339,0,2,2,13019878184,1,13019878184,5,2,1,5300537746339,0,1,1,13019878184,7,3,1,6473405467924] ++ ([0,2,5,-3518603164755,3,-3518603164755,11,3,1,5294027807247,0,1,3,19529817276,15,4,1,6466895528832,0,2,11,-4691470886340,7,26039756368,21,3,1,5294027807247,0,1,5,19529817276,23,4,1,6466895528832,0,2,21,-4691470886340,7,26039756368,31,5,1,6460385589740,0,2] ++ [23,32549695460,15,32549695460,47,5,1,6460385589740,0,1,15,32549695460,63,6,1,6453875650648,0,2,47,39059634552,31,39059634552,79,5,1,6207814263038,0,1,15,1295406328970,95,6,1,6201304323946,0,2,79,39059634552,31,1554487594764,111,6,1,6201304323946,0,2,79,39059634552])) ++ (([47,1554487594764,127,7,1,6194794384854,0,3,111,45569573644,95,45569573644,63,1813568860558,191,7,1,522956223576,0,1,63,41516435989504,255,8,1,263874957782,0,2,191,2072650126352,127,47447355416576,263,4,1,6209530510142,0,1,7,1055499831128,271,5,1,6203020571050,0,2,263,32549695460] ++ [15,1319374788910,279,5,1,6203020571050,0,2,263,32549695460,23,1319374788910,287,6,1,6196510631958,0,3,279,39059634552,271,39059634552,31,1583249746692,303,6,1,6196510631958,0,2,271,39059634552,47,1583249746692,319,7,1,6190000692866,0,3,303,45569573644,287,45569573644,63,1847124704474,335,6]) ++ ([1,5943939305256,0,2,271,1554487594764,79,1583249746692,351,7,1,5937429366164,0,3,335,45569573644,287,1813568860558,95,1847124704474,367,7,1,5937429366164,0,3,335,45569573644,303,1813568860558,111,1847124704474,383,8,1,5930919427072,0,4,367,52079512736,351,52079512736,319,2072650126352,127,2110999662256,447,8] ++ [1,259081265794,0,2,319,47447355416576,191,2110999662256,511,9,1,0,0,3,447,2331731392146,383,53378274843648,255,2374874620038])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511],31,511,-43965240936733,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5313557624523,0,41378365122130,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,5307047685431,0,41371855183038,[(0, 6509939092)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] [⟨2,5307047685431,0,41371855183038,[(0, 6509939092)],[2,3,7,11,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5300537746339,0,41358835304854,[(2, 13019878184),(1, 13019878184)],[3,7,11,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5300537746339,0,41358835304854,[(1, 13019878184)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6473405467924,0,46056816130286,[(5, -3518603164755),(3, -3518603164755)],[7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5294027807247,0,41339305487578,[(3, 19529817276)],[11,15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6466895528832,0,46030776373918,[(11, -4691470886340),(7, 26039756368)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5294027807247,0,41339305487578,[(5, 19529817276)],[21,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6466895528832,0,46030776373918,[(21, -4691470886340),(7, 26039756368)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6460385589740,0,45998226678458,[(23, 32549695460),(15, 32549695460)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,6460385589740,0,45998226678458,[(15, 32549695460)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6453875650648,0,45959167043906,[(47, 39059634552),(31, 39059634552)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,6207814263038,0,49906859244810,[(15, 1295406328970)],[79,95,111,127,255,335,351,367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,6201304323946,0,49867799610258,[(79, 39059634552),(31, 1554487594764)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,6201304323946,0,49867799610258,[(79, 39059634552),(47, 1554487594764)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,6194794384854,0,49822230036614,[(111, 45569573644),(95, 45569573644),(63, 1813568860558)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,522956223576,0,4442731054402,[(63, 41516435989504)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,263874957782,0,2374874620038,[(191, 2072650126352),(127, 47447355416576)],[255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,6209530510142,0,49896265712378,[(7, 1055499831128)],[263,271,279,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,6203020571050,0,49863716016918,[(263, 32549695460),(15, 1319374788910)],[271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,6203020571050,0,49863716016918,[(263, 32549695460),(23, 1319374788910)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,6196510631958,0,49824656382366,[(279, 39059634552),(271, 39059634552),(31, 1583249746692)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,6196510631958,0,49824656382366,[(271, 39059634552),(47, 1583249746692)],[303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,6190000692866,0,49779086808722,[(303, 45569573644),(287, 45569573644),(63, 1847124704474)],[319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,5943939305256,0,53475923930028,[(271, 1554487594764),(79, 1583249746692)],[335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,5937429366164,0,53430354356384,[(335, 45569573644),(287, 1813568860558),(95, 1847124704474)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,5937429366164,0,53430354356384,[(335, 45569573644),(303, 1813568860558),(111, 1847124704474)],[367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,5930919427072,0,53378274843648,[(367, 52079512736),(351, 52079512736),(319, 2072650126352),(127, 2110999662256)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,259081265794,0,2331731392146,[(319, 47447355416576),(191, 2110999662256)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,0,0,0,[(447, 2331731392146),(383, 53378274843648),(255, 2374874620038)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(30, 293, 1853729428182709),(29, 65, 4623607935960),(28, 176, -7808626710171846),(27, 36, -1609896390038394),(26, 51, -2276122591816383),(25, 13, -584802995113048),(24, 51, -2356945416361023),(23, 13, -603240701962294),(22, 24, -1112220333413160),(21, 7, -324783770889285),(20, 8, -372082048288896),(19, 3, -139226443359252),(18, 52, -11899862794919),(17, 14, -87800097219977),(16, 38, -1756116373173758),(15, 10, -464492739652418),(14, 14, -649077066263575),(13, 5, -233073096315724),(12, 14, -669030201073033),(11, 5, -239387379483274),(10, 9, -430189656473487),(9, 4, -190932475772053),(8, 1, -43926181302181),(7, 5, -239550127960574),(6, 2, -87852362604362),(5, 3, -142392942852636),(4, 1, -43945711119457),(3, 2, -87891422238914),(2, 1, -43958730997641),(1, 1, -43958730997641),(0, 1, -43965240936733)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07153

namespace NOTTKernel.R07153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07153

namespace NOTTKernel.R07153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07153

namespace NOTTKernel.R07153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07153

namespace NOTTKernel.R07153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07153

namespace NOTTKernel.R07153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07153

namespace NOTTKernel.R07153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,63,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07153
