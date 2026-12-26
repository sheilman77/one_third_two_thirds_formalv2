import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,47,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037409201595,[],[[37821835217330000,7,6,7],[31608081735900000,7,7,8],[305700830467700000,6,8],[41565779550000000,1,0],[41565779550000000,1,1],[41565779550000000,1,2],[41565779550000000,1,3],[41565779550000000,1,4],[41565779550000000,1,5],[41565779550000000,1,6],[41565779550000000,1,7],[41565779550000000,1,8]]⟩
def wire : List Int := (([9,7,-29985711637553,26,0,0,0,3094417506269,0,0,1,1,0,3090260928314,0,1,0,4156577955,2,1,0,3090260928314,0,1,0,4156577955,3,2,1,4156024994240,0,2,2,-2131528131852,1,-2131528131852,5,2,1,3086104350359,0,1,1,8313155910,7,3,1,4151868416285] ++ ([0,2,5,-3197292197778,3,12469733865,15,4,1,4147711838330,0,1,7,16626311820,23,4,1,4147711838330,0,1,7,16626311820,31,5,1,4143555260375,0,2,23,20782889775,15,20782889775,47,5,1,5083616974702,0,1,15,-4679525681860,63,6,1,5079460396747,0,2,47,24939467730] ++ [31,-5615430818232,127,7,1,353058582733,0,1,63,33084812698098,175,6,1,4915216873345,0,1,47,1010400608142,191,7,1,4911060295390,0,2,175,29096045685,63,1178800709499,255,8,1,184658481376,0,2,191,37811214512112,127,1347200810856,259,3,1,3971366512864,0,1,3,553975444128,263,4])) ++ ([1,3967209934909,0,2,259,16626311820,7,738633925504,271,5,1,3963053356954,0,2,263,20782889775,15,923292406880,279,5,1,3963053356954,0,2,263,20782889775,23,923292406880,287,6,1,3958896778999,0,3,279,24939467730,271,24939467730,31,1107950888256,303,6,1,4898958493326,0,2,271,-5615430818232] ++ ([47,1107950888256,319,7,1,4894801915371,0,3,303,29096045685,287,-6551335954604,63,1292609369632,383,8,1,168400101357,0,2,319,37811214512112,127,1477267851008,431,7,1,4730558391969,0,2,303,1178800709499,175,1292609369632,447,8,1,4726401814014,0,3,431,33252623640,319,1347200810856,191,1477267851008,511,9] ++ [1,0,0,3,447,42537616326126,383,1515600912213,255,1661926332384])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,175,191,255,259,263,271,279,287,303,319,383,431,447,511],26,511,-29985711637553,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3094417506269,0,27314837380769,[],[0,1,2,3,5,7,15,23,31,47,63,127,175,191,255,259,263,271,279,287,303,319,383,431,447,511]⟩] (HAppend.hAppend [⟨1,3090260928314,0,27310680802814,[(0, 4156577955)],[1,3,5,7,15,23,31,47,63,127,175,191,255,259,263,271,279,287,303,319,383,431,447,511]⟩] [⟨2,3090260928314,0,28380601446695,[(0, 4156577955)],[2,3,7,15,23,31,47,63,127,175,191,255,259,263,271,279,287,303,319,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,4156024994240,0,30512129578547,[(2, -2131528131852),(1, -2131528131852)],[3,7,15,23,31,47,63,127,175,191,255,259,263,271,279,287,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3086104350359,0,27302367646904,[(1, 8313155910)],[5,7,15,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4151868416285,0,30499659844682,[(5, -3197292197778),(3, 12469733865)],[7,15,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,4147711838330,0,30483033532862,[(7, 16626311820)],[15,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4147711838330,0,30483033532862,[(7, 16626311820)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4143555260375,0,30462250643087,[(23, 20782889775),(15, 20782889775)],[31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,5083616974702,0,36102620929049,[(15, -4679525681860)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5079460396747,0,36077681461319,[(47, 24939467730),(31, -5615430818232)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨11,353058582733,0,2992868763221,[(63, 33084812698098)],[127,255,383,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨12,4915216873345,0,39502236890181,[(47, 1010400608142)],[175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4911060295390,0,39473140844496,[(175, 29096045685),(63, 1178800709499)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨14,184658481376,0,1661926332384,[(191, 37811214512112),(127, 1347200810856)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,3971366512864,0,32837828139046,[(3, 553975444128)],[259,263,271,279,287,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,3967209934909,0,32821201827226,[(259, 16626311820),(7, 738633925504)],[263,271,279,287,303,319,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3963053356954,0,32800418937451,[(263, 20782889775),(15, 923292406880)],[271,287,303,319,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,3963053356954,0,32800418937451,[(263, 20782889775),(23, 923292406880)],[279,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,3958896778999,0,32775479469721,[(279, 24939467730),(271, 24939467730),(31, 1107950888256)],[287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,4898958493326,0,39355911470010,[(271, -5615430818232),(47, 1107950888256)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,4894801915371,0,39326815424325,[(303, 29096045685),(287, -6551335954604),(63, 1292609369632)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,168400101357,0,1515600912213,[(319, 37811214512112),(127, 1477267851008)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨23,4730558391969,0,42570868949766,[(303, 1178800709499),(175, 1292609369632)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,4726401814014,0,42537616326126,[(431, 33252623640),(319, 1347200810856),(191, 1477267851008)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 42537616326126),(383, 1515600912213),(255, 1661926332384)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,175,191,255,259,263,271,279,287,303,319,383,431,447]⟩
def initial : Sparse.Cells := [(25, 140, 551548816118461),(24, 68, -2429660720372436),(23, 14, -497133586919578),(22, 51, -10539821221424),(21, 42, -1570172263215422),(20, 11, -405648965530633),(19, 22, -692850155056064),(18, 8, -252688912522789),(17, 8, -252688912522789),(16, 5, -158240822111128),(15, 2, -63118215494644),(14, 21, -13004651967174),(13, 12, -437130055236444),(12, 3, -108329257302330),(11, 9, -41733978173778),(10, 9, -339497292456660),(9, 3, -111360459126756),(8, 6, -194519066823702),(7, 3, -97321882081176),(6, 3, -97321882081176),(5, 3, -97371761016636),(4, 1, -29973241903688),(3, 2, -64226166382900),(2, 1, -29981555059598),(1, 1, -29981555059598),(0, 1, -29985711637553)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,2,[1]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10469

namespace NOTTKernel.R10469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10469

namespace NOTTKernel.R10469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10469

namespace NOTTKernel.R10469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10469

namespace NOTTKernel.R10469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10469

namespace NOTTKernel.R10469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10469

namespace NOTTKernel.R10469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,47,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10469
