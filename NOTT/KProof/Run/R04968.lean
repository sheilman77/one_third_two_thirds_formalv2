import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,15,11],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002577306176,[],[[679689329800500000,0,2,3],[93152184852900000,0,4,5],[111399901681900000,0,5,6],[142775735200000,3,5,6,5],[3457846528690000,7,6,7],[3638397675670000,7,7,8],[44653365885800000,6,8],[2863673530000000,1,0],[2863673530000000,1,1],[2863673530000000,1,2],[2863673530000000,1,3],[2863673530000000,1,4],[2863673530000000,1,5],[2863673530000000,1,6],[2863673530000000,1,7],[2863673530000000,1,8]]⟩
def wire : List Int := ((([9,2,-7605496511160,40,0,0,0,449110965031,0,0,1,1,0,448824597678,0,1,0,286367353,2,1,1,448824597678,0,1,0,286367353,3,2,1,448671011759,0,2,2,307171838,1,307171838,5,2,1,448538230325,0,1,1,572734706,7,3,1,448384644406] ++ [0,2,5,460757757,3,859102059,9,2,1,448538230325,0,1,1,6797466032711,11,3,1,580344648909,0,2,9,-395419255752,3,6401872386555,13,3,1,448251862972,0,2,9,859102059,5,859102059,15,4,1,666003057027,0,3,13,-871004776220,11,-342633632472,7,-870473650484,23,4]) ++ ([1,448098277053,0,1,7,1145469412,31,5,1,665716689674,0,2,23,-1088092063105,15,1431836765,35,3,1,446824105621,0,1,3,937062566943,39,4,1,446537738268,0,2,35,1145469412,7,938909473081,43,4,1,578497742771,0,2,35,6270198749405,11,938909473081,47,5,1,664156150889] ++ [0,3,43,-428292040590,39,-1088092063105,15,940756379219,55,5,1,446251370915,0,2,39,1431836765,23,9234530690,63,6,1,663869783536,0,3,55,-1305710475726,47,1718204118,31,11081436828,95,6,1,235128651334,0,1,31,3697527246859,127,7,1,233281745196,0,2,95,12928342966,63,3014116268380])) ++ (([143,5,1,557229200748,0,1,15,543869281395,159,6,1,556942833395,0,2,143,1718204118,31,652643137674,175,6,1,555382294610,0,2,143,942603285357,47,652643137674,191,7,1,555095927257,0,3,175,2004571471,159,12928342966,63,761416993953,223,7,1,126354795055,0,2,159,4128115285199] ++ [95,761416993953,255,8,1,124507888917,0,3,223,14775249104,191,3444704306720,127,870190850232,267,4,1,455836759992,0,1,11,498031555668,271,5,1,541495168110,0,2,267,-428292040590,15,622539444585,287,6,1,541208800757,0,2,271,1718204118,31,747047333502,299,5,1,453989853854,0,2]) ++ ([267,940756379219,43,622539444585,303,6,1,539648261972,0,3,299,-513950448708,271,942603285357,47,747047333502,319,7,1,539361894619,0,3,303,2004571471,287,12928342966,63,871555222419,351,7,1,110620762417,0,2,287,4128115285199,95,871555222419,383,8,1,108773856279,0,3,351,14775249104,319,3444704306720] ++ ([127,996063111336,399,6,1,432721311831,0,2,271,652643137674,143,747047333502,415,7,1,432434944478,0,3,399,2004571471,287,761416993953,159,871555222419,431,7,1,430874405693,0,3,399,944450191495,303,761416993953,175,871555222419,447,8,1,430588038340,0,4,431,2290938824,415,14775249104,319,870190850232] ++ [191,996063111336,479,8,1,1846906138,0,3,415,4558703323539,351,870190850232,223,996063111336,511,9,1,0,0,4,479,16622155242,447,3875292345060,383,978964706511,255,1120571000253]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,267,271,287,299,303,319,351,383,399,415,431,447,479,511],40,511,-7605496511160,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,449110965031,0,3695133470419,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,267,271,287,299,303,319,351,383,399,415,431,447,479,511]⟩] [⟨1,448824597678,0,3694847103066,[(0, 286367353)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,267,271,287,299,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend [⟨2,448824597678,0,3694979884500,[(0, 286367353)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,267,271,287,299,303,319,351,383,399,415,431,447,479,511]⟩] [⟨3,448671011759,0,3694672712662,[(2, 307171838),(1, 307171838)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,267,271,287,299,303,319,351,383,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,448538230325,0,3694274368360,[(1, 572734706)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,448384644406,0,3693813610603,[(5, 460757757),(3, 859102059)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,448538230325,0,4112635819641,[(1, 6797466032711)],[9,11,13,15,31,43,47,63,95,127,143,159,175,191,223,255,267,271,287,299,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,580344648909,0,4508055075393,[(9, -395419255752),(3, 6401872386555)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,267,271,287,299,303,319,351,383,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,448251862972,0,4130652583600,[(9, 859102059),(5, 859102059)],[13,15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,666003057027,0,5001657359820,[(13, -871004776220),(11, -342633632472),(7, -870473650484)],[15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,448098277053,0,3692668141191,[(7, 1145469412)],[23,31,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,665716689674,0,5000225523055,[(23, -1088092063105),(15, 1431836765)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,446824105621,0,3686010916678,[(3, 937062566943)],[35,39,43,47,55,63,127,175,191,255,299,303,319,383,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,446537738268,0,3684865447266,[(35, 1145469412),(7, 938909473081)],[39,47,55,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,578497742771,0,4534262580579,[(35, 6270198749405),(11, 938909473081)],[43,47,63,127,175,191,255,299,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,664156150889,0,4990862290345,[(43, -428292040590),(39, -1088092063105),(15, 940756379219)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,446251370915,0,3683433610501,[(39, 1431836765),(23, 9234530690)],[55,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,663869783536,0,4989144086227,[(55, -1305710475726),(47, 1718204118),(31, 11081436828)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,235128651334,0,1758368227893,[(31, 3697527246859)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,233281745196,0,1975027817847,[(95, 12928342966),(63, 3014116268380)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,557229200748,0,4579921854057,[(15, 543869281395)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,556942833395,0,4578203649939,[(143, 1718204118),(31, 652643137674)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,555382294610,0,4567279878444,[(143, 942603285357),(47, 652643137674)],[175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,555095927257,0,4565275306973,[(175, 2004571471),(159, 12928342966),(63, 761416993953)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨24,126354795055,0,1012685266578,[(159, 4128115285199),(95, 761416993953)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,124507888917,0,1120571000253,[(223, 14775249104),(191, 3444704306720),(127, 870190850232)],[255,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨26,455836759992,0,4010023519725,[(11, 498031555668)],[267,271,287,299,303,319,351,383,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,541495168110,0,4438315560315,[(267, -428292040590),(15, 622539444585)],[271,287,303,319,351,383,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,541208800757,0,4436597356197,[(271, 1718204118),(31, 747047333502)],[287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨29,453989853854,0,3911723135994,[(267, 940756379219),(43, 622539444585)],[299,303,319,383,431,447,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,539648261972,0,4425673584702,[(299, -513950448708),(271, 942603285357),(47, 747047333502)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨31,539361894619,0,4423669013231,[(303, 2004571471),(287, 12928342966),(63, 871555222419)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,110620762417,0,886813005474,[(287, 4128115285199),(95, 871555222419)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,108773856279,0,978964706511,[(351, 14775249104),(319, 3444704306720),(127, 996063111336)],[383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨34,432721311831,0,3892072165635,[(271, 652643137674),(143, 747047333502)],[399,415,431,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨35,432434944478,0,3890067594164,[(399, 2004571471),(287, 761416993953),(159, 871555222419)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨36,430874405693,0,3877583283884,[(399, 944450191495),(303, 761416993953),(175, 871555222419)],[431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨37,430588038340,0,3875292345060,[(431, 2290938824),(415, 14775249104),(319, 870190850232),(191, 996063111336)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨38,1846906138,0,16622155242,[(415, 4558703323539),(351, 870190850232),(223, 996063111336)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨39,0,0,0,[(479, 16622155242),(447, 3875292345060),(383, 978964706511),(255, 1120571000253)],[511]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,267,271,287,299,303,319,351,383,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(39, 780, 366765188847559),(38, 123, 56906247392619),(37, 320, -959422376650225),(36, 82, -176206308008148),(35, 60, -219608169008328),(34, 19, -61340250294626),(33, 177, -128479096733298),(32, 33, -21868575980433),(31, 96, -363805984151448),(30, 37, -91883290873229),(29, 8, 2232057060235),(28, 22, -96671886292519),(27, 11, -38633174081989),(26, 3, -2115129870672),(25, 160, -196945773768430),(24, 30, -33737398428696),(23, 82, -366091784163933),(22, 26, -91760185037853),(21, 19, -94944842372059),(20, 8, -35862529395067),(19, 48, -121794762611097),(18, 11, -25602333408901),(17, 37, -207856942904882),(16, 8, -56102891050182),(15, 18, -75186058403774),(14, 5, -1587779429675),(13, 5, -33328925843149),(12, 2, -13335680810052),(11, 11, -66275133124350),(10, 3, -22808827982928),(9, 8, -40213483646227),(8, 2, -8410663316079),(7, 3, -3609224537676),(6, 1, -807744111096),(5, 3, -22812264391164),(4, 1, -7604637409101),(3, 2, -15209805943938),(2, 1, -7605210143807),(1, 1, -7605210143807),(0, 1, -7605496511160)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,76,[]⟩]
def batchB001 : List Choice := [⟨3,45,[]⟩]
def batchB002 : List Choice := [⟨5,68,[]⟩]
def batchB003 : List Choice := [⟨7,30,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,19,[]⟩,⟨31,4,[]⟩,⟨35,12,[]⟩,⟨39,7,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩]
def batchB017 : List Choice := [⟨127,2,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨299,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB017)))⟩
end NOTTKernel.R04968

namespace NOTTKernel.R04968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04968

namespace NOTTKernel.R04968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04968

namespace NOTTKernel.R04968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04968

namespace NOTTKernel.R04968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04968

namespace NOTTKernel.R04968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04968

namespace NOTTKernel.R04968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04968

namespace NOTTKernel.R04968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04968

namespace NOTTKernel.R04968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04968

namespace NOTTKernel.R04968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB017)))
end NOTTKernel.R04968

namespace NOTTKernel.R04968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,15,11],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04968
