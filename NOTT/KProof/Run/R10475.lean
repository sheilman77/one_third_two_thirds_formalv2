import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,47,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018762410575,[],[[128008974297350000,2,4,5],[23194615421600000,7,6,7],[25601794859470000,7,7,8],[12800897429735000000,32,8,200,1849,9245,3],[20847122860000000,1,0],[20847122860000000,1,1],[20847122860000000,1,2],[20847122860000000,1,3],[20847122860000000,1,4],[20847122860000000,1,5],[20847122860000000,1,6],[20847122860000000,1,7],[20847122860000000,1,8]]⟩
def wire : List Int := (([9,7,-20460912585001,21,0,0,0,2578941896519,0,0,1,1,0,2576857184233,0,1,0,2084712286,2,1,0,2576857184233,0,1,0,2084712286,3,2,1,2574772471947,0,2,2,4169424572,1,4169424572,5,2,1,2574772471947,0,1,1,4169424572,7,3,1,2572687759661] ++ [0,2,5,6254136858,3,6254136858,15,4,1,2570603047375,0,1,7,8338849144,23,4,1,10423561428,0,1,7,10249056792932,31,5,1,8338849142,0,2,23,10423561430,15,12811320991165,47,5,1,6341532598573,0,1,15,-18854647755990,63,6,1,3779268400340,0,2,47,15373585189398]) ++ ([31,-22625577307188,127,7,1,881219979591,0,1,63,20286338945243,175,6,1,5462397331268,0,1,47,5274811603830,191,7,1,2900133133035,0,2,175,17935849387631,63,6153946871135,255,8,1,2084712286,0,2,191,23184387365992,127,7033082138440,303,6,1,6339447886287,0,1,47,12508273716,319,7] ++ ([1,3777183688054,0,2,303,17935849387631,63,14592986002,383,8,1,879135267305,0,2,319,23184387365992,127,16677698288,431,7,1,5460312618982,0,2,303,6153946871135,175,14592986002,447,8,1,2898048420749,0,3,431,20498113585864,319,7033082138440,191,16677698288,511,9,1,0,0,3,447,26082435786741] ++ [383,7912217405745,255,18762410574])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,175,191,255,303,319,383,431,447,511],21,511,-20460912585001,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2578941896519,0,14984594815147,[],[0,1,2,3,5,7,15,23,31,47,63,127,175,191,255,303,319,383,431,447,511]⟩] [⟨1,2576857184233,0,14982510102861,[(0, 2084712286)],[1,3,5,7,15,23,31,47,63,127,175,191,255,303,319,383,431,447,511]⟩]) (HAppend.hAppend [⟨2,2576857184233,0,14982510102861,[(0, 2084712286)],[2,3,7,15,23,31,47,63,127,175,191,255,303,319,383,431,447,511]⟩] [⟨3,2574772471947,0,14978340678289,[(2, 4169424572),(1, 4169424572)],[3,7,15,23,31,47,63,127,175,191,255,303,319,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2574772471947,0,14978340678289,[(1, 4169424572)],[5,7,15,23,31,47,63,127,175,191,255,303,319,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2572687759661,0,14972086541431,[(5, 6254136858),(3, 6254136858)],[7,15,23,31,47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2570603047375,0,17523927178234,[(7, 8338849144)],[15,31,47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,10423561428,0,4723029748499,[(7, 10249056792932)],[23,31,63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,8338849142,0,4712606187069,[(23, 10423561430),(15, 12811320991165)],[31,63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,6341532598573,0,42711768683655,[(15, -18854647755990)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,3779268400340,0,27338183494257,[(47, 15373585189398),(31, -22625577307188)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,881219979591,0,7051844549014,[(63, 20286338945243)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨12,5462397331268,0,41138999164197,[(47, 5274811603830)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2900133133035,0,23203149776566,[(175, 17935849387631),(63, 6153946871135)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨14,2084712286,0,18762410574,[(191, 23184387365992),(127, 7033082138440)],[255,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,6339447886287,0,49032454159368,[(47, 12508273716)],[303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,3777183688054,0,31096604771737,[(303, 17935849387631),(63, 14592986002)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,879135267305,0,7912217405745,[(319, 23184387365992),(127, 16677698288)],[383,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5460312618982,0,46580549372605,[(303, 6153946871135),(175, 14592986002)],[431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,2898048420749,0,26082435786741,[(431, 20498113585864),(319, 7033082138440),(191, 16677698288)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 26082435786741),(383, 7912217405745),(255, 18762410574)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,175,191,255,303,319,383,431,447]⟩
def initial : Sparse.Cells := [(20, 72, 260868136974444),(19, 30, -572528971610994),(18, 6, -201400700104737),(17, 21, -124907638038699),(16, 12, -324877583009358),(15, 3, -117846614833245),(14, 21, 9281096879208),(13, 12, -253836488052819),(12, 3, -102059704842903),(11, 9, -78392802705837),(10, 9, -260969853213024),(9, 3, -117884139654393),(8, 6, -53453005283697),(7, 3, -30598042555059),(6, 3, -61320196386423),(5, 3, -61345212933855),(4, 1, -20454658448143),(3, 2, -40909316896286),(2, 1, -20458827872715),(1, 1, -20458827872715),(0, 1, -20460912585001)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,18,[]⟩,⟨5,20,[]⟩,⟨7,12,[]⟩,⟨15,2,[]⟩,⟨23,7,[6]⟩,⟨31,3,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10475

namespace NOTTKernel.R10475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10475

namespace NOTTKernel.R10475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10475

namespace NOTTKernel.R10475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10475

namespace NOTTKernel.R10475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10475

namespace NOTTKernel.R10475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10475

namespace NOTTKernel.R10475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,47,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10475
