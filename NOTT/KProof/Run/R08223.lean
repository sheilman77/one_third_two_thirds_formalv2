import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08223
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,15,143],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039503167480,[],[[17088625980660000,7,4,5],[193682074331100000,4,5,6],[31771583293120000,7,6,7],[19412099841420000000,1,8],[1240337586001000000000,5,7,8],[43892408310000000,1,0],[43892408310000000,1,1],[43892408310000000,1,2],[43892408310000000,1,3],[43892408310000000,1,4],[43892408310000000,1,5],[43892408310000000,1,6],[43892408310000000,1,7]]⟩
def wire : List Int := ((([9,7,-17935695596879,37,0,0,0,1976323910787,0,0,1,1,0,1971934669956,0,1,0,4389240831,2,1,0,1971934669956,0,1,0,4389240831,3,2,1,1967545429125,0,2,2,8778481662,1,8778481662,5,2,1,2533283777988,0,1,1,-1122698216064,7,3,1,2528894537157] ++ [0,2,5,13167722493,3,-1684047324096,11,3,1,1963156188294,0,1,3,13167722493,15,4,1,4695526135192,0,2,11,-10929479787592,7,-8666526392140,21,3,1,395294140342,0,1,5,6413968912938,23,4,1,390904899511,0,2,21,17556963324,7,8551958550584,31,5,1,2557536497546,0,2]) ++ ([23,-10833157990175,15,10689948188230,37,3,1,2159935841799,0,1,5,1120043808567,39,4,1,2155546600968,0,2,37,17556963324,7,1493391744756,47,5,1,4322178199003,0,2,39,-10833157990175,15,1866739680945,53,4,1,21946204153,0,2,37,8551958550584,21,1493391744756,55,5,1,17556963322,0,3] ++ [53,21946204155,39,10689948188230,23,1866739680945,63,6,1,2184188561357,0,3,55,-12999789588210,47,12827937825876,31,2240087617134,79,5,1,2520116055497,0,1,15,10877050398475,95,6,1,382126417851,0,2,79,12827937825876,31,13052460478170,111,6,1,2146768119308,0,2,79,2240087617134,47,13052460478170,127,7])) ++ (([1,8778481662,0,3,111,14965927463522,95,2613435553323,63,15227870557865,143,5,1,5387620051671,0,1,15,-3460469582395,159,6,1,3249630414025,0,2,143,12827937825876,31,-4152563498874,175,6,1,5014272115482,0,2,143,2240087617134,47,-4152563498874,191,7,1,2876282477836,0,3,175,14965927463522,159,2613435553323] ++ [63,-4844657415353,207,6,1,3212209971976,0,2,143,13052460478170,79,-4152563498874,223,7,1,1074220334330,0,3,207,14965927463522,159,15227870557865,95,-4844657415353,239,7,1,2838862035787,0,3,207,2613435553323,175,15227870557865,111,-4844657415353,255,8,1,700872398141,0,4,239,17103917101168,223,2986783489512,191,17403280637560]) ++ ([127,-5536751331832,399,6,1,4686747653530,0,1,143,4205234388846,415,7,1,2548758015884,0,2,399,14965927463522,159,4906106786987,431,7,1,4313399717341,0,2,399,2613435553323,175,4906106786987,447,8,1,2175410079695,0,3,431,17103917101168,415,2986783489512,191,5606979185128,463,7,1,2511337573835,0,2] ++ [399,15227870557865,207,4906106786987,479,8,1,373347936189,0,3,463,17103917101168,415,17403280637560,223,5606979185128,495,8,1,2137989637646,0,3,463,2986783489512,431,17403280637560,239,5606979185128,511,9,1,0,0,4,495,19241906738814,479,3360131425701,447,19578690717255,255,6307851583269])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511],37,511,-17935695596879,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1976323910787,0,9810179107708,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩] [⟨1,1971934669956,0,9805789866877,[(0, 4389240831)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩]) (HAppend.hAppend [⟨2,1971934669956,0,11742610610187,[(0, 4389240831)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩] [⟨3,1967545429125,0,11733832128525,[(2, 8778481662),(1, 8778481662)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2533283777988,0,10928488082941,[(1, -1122698216064)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2528894537157,0,13417879452621,[(5, 13167722493),(3, -1684047324096)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1963156188294,0,16160044241519,[(3, 13167722493)],[11,15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4695526135192,0,27089524029111,[(11, -10929479787592),(7, -8666526392140)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,395294140342,0,4514519170003,[(5, 6413968912938)],[21,23,31,53,55,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,390904899511,0,4865920902037,[(21, 17556963324),(7, 8551958550584)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2557536497546,0,16436996282930,[(23, -10833157990175),(15, 10689948188230)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨11,2159935841799,0,11573085975831,[(5, 1120043808567)],[37,39,47,53,55,63,111,127,175,191,239,255,431,447,495,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2155546600968,0,13689129409322,[(37, 17556963324),(7, 1493391744756)],[39,47,55,63,111,127,175,191,239,255,431,447,495,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4322178199003,0,28789488193129,[(39, -10833157990175),(15, 1866739680945)],[47,63,111,127,175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,21946204153,0,3021127425247,[(37, 8551958550584),(21, 1493391744756)],[53,55,63,127,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,17556963322,0,2999181221092,[(53, 21946204155),(39, 10689948188230),(23, 1866739680945)],[55,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2184188561357,0,15998970809302,[(55, -12999789588210),(47, 12827937825876),(31, 2240087617134)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,2520116055497,0,16212473630636,[(15, 10877050398475)],[79,95,111,127,207,223,239,255,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,382126417851,0,3384535804760,[(79, 12827937825876),(31, 13052460478170)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,2146768119308,0,15737027714959,[(79, 2240087617134),(47, 13052460478170)],[111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,8778481662,0,771100251437,[(111, 14965927463522),(95, 2613435553323),(63, 15227870557865)],[127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,5387620051671,0,36985498552521,[(15, -3460469582395)],[143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,3249630414025,0,24194981168694,[(143, 12827937825876),(31, -4152563498874)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,5014272115482,0,38639639242302,[(143, 2240087617134),(47, -4152563498874)],[175,191,239,255,431,447,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,2876282477836,0,23711132220829,[(175, 14965927463522),(159, 2613435553323),(63, -4844657415353)],[191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨25,3212209971976,0,23933038074351,[(143, 13052460478170),(79, -4152563498874)],[207,223,239,255,463,479,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨26,1074220334330,0,8967110610829,[(207, 14965927463522),(159, 15227870557865),(95, -4844657415353)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,2838862035787,0,23411768684437,[(207, 2613435553323),(175, 15227870557865),(111, -4844657415353)],[239,255,495,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,700872398141,0,6307851583269,[(239, 17103917101168),(223, 2986783489512),(191, 17403280637560),(127, -5536751331832)],[255,511]⟩]) (HAppend.hAppend (List.replicate 143 (default : Site)) [⟨29,4686747653530,0,35691919084734,[(143, 4205234388846)],[399,415,431,447,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,2548758015884,0,20763412063261,[(399, 14965927463522),(159, 4906106786987)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨31,4313399717341,0,36645187376374,[(399, 2613435553323),(175, 4906106786987)],[431,447,495,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,2175410079695,0,19578690717255,[(431, 17103917101168),(415, 2986783489512),(191, 5606979185128)],[447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨33,2511337573835,0,20464048526869,[(399, 15227870557865),(207, 4906106786987)],[463,479,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨34,373347936189,0,3360131425701,[(463, 17103917101168),(415, 17403280637560),(223, 5606979185128)],[479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨35,2137989637646,0,19241906738814,[(463, 2986783489512),(431, 17403280637560),(239, 5606979185128)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨36,0,0,0,[(495, 19241906738814),(479, 3360131425701),(447, 19578690717255),(255, 6307851583269)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495]⟩
def initial : Sparse.Cells := [(36, 426, 1808406224137678),(35, 72, -786540379498496),(34, 72, -18921239364701),(33, 15, -215287105237589),(32, 94, -1236238472697357),(31, 19, -489481372773913),(30, 19, -304193994120928),(29, 5, -138207422269718),(28, 188, -803513457223390),(27, 38, -670301194978178),(26, 38, -299726437672208),(25, 10, -202280103627066),(24, 56, -1138277251392604),(23, 14, -433026623288628),(22, 14, -309501704186638),(21, 5, -159233594213948),(20, 56, -123180836747008),(19, 14, -206493807590882),(18, 14, -82968888488892),(17, 5, -87545994309598),(16, 28, -506209598523284),(15, 10, -87168808345586),(14, 2, -20528646127379),(13, 9, -247620395670484),(12, 4, -71690215812536),(11, 1, -17933960763545),(10, 9, -177034727612204),(9, 4, -45220590290681),(8, 1, -12640035659174),(7, 5, -141931246301973),(6, 2, -35818720303786),(5, 3, -58253987246583),(4, 1, -19054004572112),(3, 2, -35845055748772),(2, 1, -17931306356048),(1, 1, -17931306356048),(0, 1, -17935695596879)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,25,[]⟩,⟨5,60,[]⟩]
def batchB002 : List Choice := [⟨7,14,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,49,[]⟩,⟨23,17,[]⟩,⟨31,6,[]⟩]
def batchB008 : List Choice := [⟨37,14,[]⟩,⟨39,4,[]⟩,⟨47,0,[]⟩,⟨53,11,[]⟩,⟨55,6,[]⟩,⟨63,2,[]⟩,⟨79,6,[]⟩,⟨95,4,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨463,0,[]⟩,⟨479,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R08223

namespace NOTTKernel.R08223
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08223

namespace NOTTKernel.R08223
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08223

namespace NOTTKernel.R08223
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08223

namespace NOTTKernel.R08223
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08223

namespace NOTTKernel.R08223
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08223

namespace NOTTKernel.R08223
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08223

namespace NOTTKernel.R08223
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB008))
end NOTTKernel.R08223

namespace NOTTKernel.R08223
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,15,143],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08223
