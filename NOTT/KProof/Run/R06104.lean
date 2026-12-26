import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,13,159],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090908,[],[[106507751631200000,3,1,2,1],[7285308137700000,7,2,3],[2327022494100000,3,5,6,5],[40915607224880000,7,6,7],[2045780361244000000000,5,7,8],[2045780361244000000,27,9418],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,6,-17758913412627,29,0,0,0,2235741661167,-12274682167464,0,1,1,0,2406716984829,-12274682167464,1,0,-170975323662,2,1,1,1061510925737,0,1,0,1174230735430,3,2,1,1232486249399,0,2,2,-341950647324,1,2348461470860,5,2,1,2552086343508,-12274682167464,1,1,-290738717358,7,3,1,1380019738998] ++ ([0,2,5,3516199813530,3,-442600468797,9,2,1,3125146788498,-12274682167464,1,1,-1436859607338,11,3,1,1950916053068,0,2,9,3522692206290,3,-2155289411007,13,3,1,6333253925996,-12274682167464,2,9,-9624321412494,5,-11343502747464,15,4,1,5161187321486,0,3,13,4688266418040,11,-12841085073672,7,-15124670329952,23,4] ++ [1,1369918728897,0,1,7,40404040404,31,5,1,5151086311385,0,2,23,-18905837912440,15,50505050505,39,4,1,1344484373037,0,1,7,142141463844,47,5,1,5125651955525,0,2,39,-18905837912440,15,177676829805,55,5,1,1334383362936,0,2,39,50505050505,23,177676829805,63,6,1,5115550945424])) ++ ([0,3,55,-22687005494928,47,60606060606,31,213212195766,95,6,1,55737386163,0,1,31,30572093551332,127,7,1,20202020202,0,2,95,248747561727,63,35667442476554,141,4,1,6323152915895,-12274682167464,1,13,40404040404,143,5,1,5151086311385,0,2,141,5860333022550,15,50505050505,159,6,1,5140985301284] ++ ([0,2,143,60606060606,31,60606060606,175,6,1,5115550945424,0,2,143,213212195766,47,60606060606,191,7,1,5105449935323,0,3,175,70707070707,159,248747561727,63,70707070707,223,7,1,45636376062,0,2,159,35667442476554,95,70707070707,255,8,1,10101010101,0,3,223,284282927688,191,40762791401776] ++ [127,80808080808,415,7,1,5130884291183,0,1,159,70707070707,447,8,1,5095348925222,0,2,415,284282927688,191,80808080808,479,8,1,35535365961,0,2,415,40762791401776,223,80808080808,511,9,1,0,0,3,479,319818293649,447,45858140326998,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,415,447,479,511],29,511,-17758913412627,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2235741661167,-12274682167464,12516804032049,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2406716984829,-12274682167464,14032985414803,[(0, -170975323662)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,415,447,479,511]⟩] [⟨2,1061510925737,0,11342573296619,[(0, 1174230735430)],[2,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,1232486249399,0,11684523943943,[(2, -341950647324),(1, 2348461470860)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2552086343508,-12274682167464,15643324226270,[(1, -290738717358)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1380019738998,0,12127124412740,[(5, 3516199813530),(3, -442600468797)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3125146788498,-12274682167464,21724670467899,[(1, -1436859607338)],[9,11,13,15,31,47,63,95,127,141,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1950916053068,0,18201978261609,[(9, 3522692206290),(3, -2155289411007)],[11,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6333253925996,-12274682167464,35731329753321,[(9, -9624321412494),(5, -11343502747464)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5161187321486,0,31043063335281,[(13, 4688266418040),(11, -12841085073672),(7, -15124670329952)],[15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1369918728897,0,12086720372336,[(7, 40404040404)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5151086311385,0,30992558284776,[(23, -18905837912440),(15, 50505050505)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,1344484373037,0,13202659203848,[(7, 142141463844)],[39,47,55,63,127,175,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,5125651955525,0,35899765708877,[(39, -18905837912440),(15, 177676829805)],[47,63,127,175,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,1334383362936,0,13152154153343,[(39, 50505050505),(23, 177676829805)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5115550945424,0,35839159648271,[(55, -22687005494928),(47, 60606060606),(31, 213212195766)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,55737386163,0,420464733444,[(31, 30572093551332)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,20202020202,0,171717171717,[(95, 248747561727),(63, 35667442476554)],[127,255,511]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,6323152915895,-12274682167464,41963573578307,[(13, 40404040404)],[141,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,5151086311385,0,36103240555757,[(141, 5860333022550),(15, 50505050505)],[143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,5140985301284,0,36042634495151,[(143, 60606060606),(31, 60606060606)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5115550945424,0,40924407563392,[(143, 213212195766),(47, 60606060606)],[175,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,5105449935323,0,40853700492685,[(175, 70707070707),(159, 248747561727),(63, 70707070707)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,45636376062,0,375192018597,[(159, 35667442476554),(95, 70707070707)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,10101010101,0,90909090909,[(223, 284282927688),(191, 40762791401776),(127, 80808080808)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,5130884291183,0,41082609695425,[(159, 70707070707)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,5095348925222,0,45858140326998,[(415, 284282927688),(191, 80808080808)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,35535365961,0,319818293649,[(415, 40762791401776),(223, 80808080808)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(479, 319818293649),(447, 45858140326998),(255, 90909090909)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(28, 285, 2814965097357114),(27, 53, 373971067664829),(26, 91, -2729473463840526),(25, 21, -615554696147412),(24, 141, 967608172394427),(23, 32, 130921285789089),(22, 70, -2125545274831122),(21, 21, -614190896775939),(20, 21, -617039544632259),(19, 10, -280186003476270),(18, 2, -83023756211352),(17, 39, 96588194474612),(16, 11, -1833239364063),(15, 28, -903003178683834),(14, 6, -94963196181648),(13, 11, -336803681923995),(12, 3, -47671264776129),(11, 11, -338126268428715),(10, 3, -47976477046449),(9, 8, -233836318048986),(8, 2, -83104564292160),(7, 3, -52662695549301),(6, 1, -31641430511091),(5, 3, -48097689167661),(4, 1, -30495309621111),(3, 2, -32508060589950),(2, 1, -16584682677197),(1, 1, -30204570903753),(0, 1, -30033595580091)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,13,[]⟩,⟨3,8,[]⟩,⟨5,15,[]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06104

namespace NOTTKernel.R06104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06104

namespace NOTTKernel.R06104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06104

namespace NOTTKernel.R06104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06104

namespace NOTTKernel.R06104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06104

namespace NOTTKernel.R06104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06104

namespace NOTTKernel.R06104
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,13,159],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06104
